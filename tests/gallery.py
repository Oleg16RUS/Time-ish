from device import start,verify,art,Path
out=Path('docs/screenshots')
out.mkdir(parents=True,exist_ok=True)
plan={'ru':['0000','0404','0755','1128','1345','1630','1815','2355'],
'en':['0105','0345','0830','1045','1315','1630','1910','2215'],
'de':['1630'],'es':['0945'],'pt-br':['0755'],'zh-cn':['1420'],'fr':['1645'],'it':['2230']}
def shot(e,key):
 verify(e)
 p=e.save_shot(out/(key+'.png'))
 assert p.stat().st_size>1000
for i,(lang,times) in enumerate(plan.items()):
 for tm in times:
  h,m=int(tm[:2]),int(tm[2:])
  e=start(h,m)
  e.tap(140,292);e.tap(150,113+78*i)
  if tm==times[0] and i<2:
   shot(e,lang+'-settings')
   e.tap(130,131);shot(e,lang+'-interval');e.tap(75,750)
   e.tap(130,293);shot(e,lang+'-languages');e.tap(75,750)
  e.lock();art(e,h//3);shot(e,lang+'-'+tm);e.unlock();e.leave()
from datetime import date,timedelta
from inkemu import Emu
# Two real dates for the two ways to say 16:36.
for suffix,offset in [('a',0),('b',2)]:
 d=date(2026,12,29)-timedelta(days=offset)
 e=Emu('app',fresh=True,start_time=f'{d}T16:36:00+03:00')
 e.lock();art(e,5);shot(e,'ru-1636-'+suffix);e.unlock();e.leave()
