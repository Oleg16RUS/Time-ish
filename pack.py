"""Build the X4 Pro package. Uses the user's OPDS Suite XTAPP packer."""
from pathlib import Path
import json, struct, os, hmac
from PIL import Image
from cryptography.hazmat.primitives.asymmetric import ec
from cryptography.hazmat.primitives.serialization import Encoding, PublicFormat
from cryptography.hazmat.primitives.keywrap import aes_key_wrap
from cryptography.hazmat.primitives.ciphers import Cipher, algorithms, modes

PUBLIC_KEY=bytes.fromhex('04085a8cf979b14b0792abdb3fd97c6a347ff6cd968e33475b73d6daa4fceee7ef245b28a54ba0e310f04f227d380be89a38f54bf5516bcb518614291a569799ff')
KEY_ID='36036010c7bd05af'

def pack(code, manifest, icon, outfile):
    dek=os.urandom(16);iv=os.urandom(16)
    e=ec.generate_private_key(ec.SECP256R1())
    shared=e.exchange(ec.ECDH(),ec.EllipticCurvePublicKey.from_encoded_point(ec.SECP256R1(),PUBLIC_KEY))
    kek=hmac.digest(hmac.digest(('xteink.xtapp.wrap.'+KEY_ID).encode(),shared,'sha256'),b'xteink.xtapp.appdek.wrap.v2\x01','sha256')[:16]
    payload=bytearray()
    plain=b'XTCO'+struct.pack('<HHII',1,0,len(code),16+104*len(code))
    for name,data in code.items():
        plain+=name.encode().ljust(96,b'\0')+struct.pack('<II',len(payload),len(data))
        payload.extend(data)
    plain+=bytes(payload)
    for i,(name,data) in enumerate(code.items()):
        file,ofs,n=struct.unpack_from('<96sII',plain,16+104*i)
        start=16+104*len(code)+ofs
        assert file.rstrip(b'\0').decode()==name and plain[start:start+n]==data
    cipher=Cipher(algorithms.AES(dek),modes.CTR(iv)); enc=cipher.encryptor(); encrypted=enc.update(plain)+enc.finalize()
    m=dict(manifest)
    m.update(dek_wrap_alg='P256-ECDH-HKDF-SHA256-AESKW',dek_wrap_key_id=KEY_ID,
      dek_wrap_ephemeral_pub=e.public_key().public_bytes(Encoding.X962,PublicFormat.UncompressedPoint).hex(),
      wrapped_dek_pack=aes_key_wrap(kek,dek).hex(),iv_code=iv.hex(),hmac_code=hmac.digest(dek,encrypted,'sha256').hex())
    manifest_bytes=json.dumps(m,ensure_ascii=False,separators=(',',':')).encode()
    offset=(128+len(manifest_bytes)+15)//16*16
    img=Image.open(icon).convert('1');w,h=img.size
    stride=(w+7)//8; pixels=bytearray(stride*h)
    for y in range(h):
        for x in range(w):
            if img.getpixel((x,y))==0:pixels[y*stride+x//8] |= 128>>(x%8)
    xic=bytearray(24);xic[:4]=b'XIC\0';struct.pack_into('<HHBBB',xic,4,w,h,1,1,1)
    struct.pack_into('<I',xic,16,len(pixels));xic=bytes(xic)+pixels
    xtab=bytearray(64);xtab[:4]=b'XTAB';struct.pack_into('<HHIIII',xtab,4,1,0,1,64,104,104+len(xic))
    icons=bytes(xtab)+b'app_icon_s'.ljust(24,b'\0')+struct.pack('<IIHHB',0,len(xic),w,h,1)+bytes(3)+xic
    end_code=offset+len(encrypted);icon_off=(end_code+15)//16*16
    header=bytearray(128);header[:4]=b'XTAP'
    struct.pack_into('<HHIIIIII',header,4,1,128,icon_off+len(icons),2,128,len(manifest_bytes),offset,len(encrypted))
    struct.pack_into('<II',header,0x30,icon_off,len(icons))
    out=bytes(header)+manifest_bytes+bytes(offset-128-len(manifest_bytes))+encrypted+bytes(icon_off-end_code)+icons
    assert len(out)==struct.unpack_from('<I',out,8)[0]
    dec=cipher.decryptor();assert dec.update(out[offset:end_code])+dec.finalize()==plain
    assert hmac.digest(dek,out[offset:end_code],'sha256').hex()==m['hmac_code']
    outfile.write_bytes(out)

