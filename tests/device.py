from pathlib import Path
import os,json,struct,base64
from PIL import Image
from inkemu import Emu
os.chdir(Path(__file__).resolve().parents[1])
def start(h,m):
 return Emu('app',fresh=True,start_time=f'2026-12-29T{h:02d}:{m:02d}:00+03:00')
def frame(e,y,h):
 return e.shot().tobytes()[y*60:(y+h)*60]
def verify(e):
 assert not e.errors,e.errors
 for t in e.texts():
  assert t['x']>=0 and t['x']+t['w']<=480,(t,e.status())
def art(e,i):
 src=Image.open('art/s%d.png'%i)
 assert src.mode=='1'
 screen=e.shot()
 assert screen.mode=='1'
 ref=src.tobytes()
 raw=screen.tobytes()
 for y in range(260):
  offset=(352+y)*60+3
  bits=int.from_bytes(raw[offset:offset+54],'big')>>4
  assert (bits&((1<<424)-1))==int.from_bytes(ref[y*53:(y+1)*53],'big'),(i,y)
def main():
 b=Path('Time-ish-1.0.3.xtapp').read_bytes()
 start_m,sz=struct.unpack_from('<II',b,16)
 manifest=json.loads(b[start_m:start_m+sz])
 assert manifest['author']=='Oleg16RUS' and manifest['version']=='1.0.3' and not manifest['permissions']
 assert manifest['app_id']=='timeish' and not manifest['lockscreen']['net']
 code=Path('app/lockscreen.lua').read_bytes()
 assert all(base64.b64encode(Path('art/s%d.png'%i).read_bytes()) in code for i in range(8))
 assert b'preview' not in (code+Path('app/index.lua').read_bytes()).lower()
 for i,step in enumerate([1,5,10]):
  e=start(5,50)
  e.tap(203,128);e.tap(120,115+82*i)
  e.tap(200,218)
  if e.pending:e.answer(True)
  e.wait(1300)
  assert e.has_text('Отключить заставку')
  e.restart();e.lock()
  art(e,1)
  e.wait(10*60*1000)
  assert e.lock_wakes==10//step
  art(e,2)
  e.unlock()
  e.tap(202,213)
  if e.pending:e.answer(True)
  e.wait(1300)
  assert e.has_text('Назначить заставкой')
  verify(e)
  print('refresh',step,'minutes OK')
 for i in range(8):
  e=start(11,28)
  e.tap(138,294);e.tap(160,113+i*78)
  verify(e)
  before=frame(e,89,246)
  e.restart();verify(e)
  assert before==frame(e,89,246)
  e.tap(125,130);verify(e)
  e.tap(80,752);e.tap(142,289);verify(e);e.tap(80,752)
  assert e.has_text('Time-ish')
  e.lock();art(e,3)
  sign=frame(e,615,155)
  e.wait(60000)
  assert frame(e,615,155)==sign
  e.wait(60000)
  art(e,3)
  assert frame(e,615,155)!=sign
  sign=frame(e,615,155)
  e.unlock();e.lock();art(e,3)
  assert frame(e,615,155)==sign
  verify(e)
  print('language',i+1,'OK')
 for i in range(8):
  e=start(3*i+2,59)
  e.lock();art(e,i);e.wait(60000);art(e,(i+1)%8)
  verify(e)
 print('8 scene transitions OK')
 e=start(13,16)
 e.key('down');e.wait(400);e.key('ok')
 assert e.has_text('Каждые 10 минут')
 e.key('back')
 assert e.has_text('Time-ish')
 e.tap(80,750);assert not e.running
 print('buttons OK')
if __name__=='__main__':main()
