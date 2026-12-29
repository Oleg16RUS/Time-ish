from pathlib import Path
import base64,json,os
from pack import pack
os.chdir(Path(__file__).parent)
def read(n):return Path('src/'+n+'.lua').read_text()+'\n'
def dump(x):return json.dumps(x,ensure_ascii=False,separators=(',',':'))
def lua(a):return dump(a) if type(a)==str else '{'+','.join(lua(i) for i in a)+'}'
d=json.loads(Path('art/letters.json').read_text())
def font(d): return 'local alphabet={'+','.join('['+dump(k)+']='+dump(v) for k,v in d.items())+'}\n'
menu=read('menu')
face=read('clock')+read('labels')+Path('src/lines.txt').read_text()
alphabet=font({k:v for k,v in d.items() if ord(k)<12000 or k in face})
menu_font=font({k:v for k,v in d.items() if ord(k)>12000 and k in menu})
lines=[]
for s in Path('src/lines.txt').read_text().splitlines():
 if s.startswith('#'):lines.append([])
 elif s:
  a=s.split('|');assert len(a)==8 and all(a)
  lines[-1].append(a)
assert len(lines)==8 and min(map(len,lines))>=6
pics=[base64.b64encode(Path(f'art/s{i}.png').read_bytes()).decode() for i in range(8)]
data='local pictures='+lua(pics)+'\nlocal say='+lua(lines)+'\n'
license_note='--[[\nTime-ish Display. Derived outlines, SIL OFL 1.1.\nNoto Sans CJK. © 2014-2021 Adobe (http://www.adobe.com/).\nCopyright 2010-2012 Google Corporation.\n'+Path('art/OFL.txt').read_text()+'\n]]\n'
code={'index.lua':(license_note+read('settings')+menu_font+read('word')+menu).encode(),'lockscreen.lua':(read('settings')+read('clock')+read('labels')+alphabet+data+read('word')+read('face')+read('lock')).encode()}
for name,b in code.items():
 Path('app',name).write_bytes(b)
 print(name,len(b))
m=json.loads(Path('app/manifest.json').read_text())
out=Path('Time-ish-'+m['version']+'.xtapp')
pack(code,m,'app/icon.png',out)
print(out,out.stat().st_size)
