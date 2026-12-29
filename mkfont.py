import freetype as ft,math,ctypes,re,json
from pathlib import Path
latin=ft.Face('/usr/share/fonts/truetype/artifacts/merriweather/Merriweather_700Bold.ttf')
zh=ft.Face('/usr/share/fonts/opentype/noto/NotoSansCJK-Bold.ttc',index=2)
def simplify(p,t=.53):
 if len(p)<3:return p
 (x,y),(a,b)=p[0],p[-1];dx=a-x;dy=b-y
 def dist(u,v):
  k=max(0,min(1,((u-x)*dx+(v-y)*dy)/(dx*dx+dy*dy or 1)))
  return math.hypot(u-x-k*dx,v-y-k*dy)
 d,i=max((dist(*p[i]),i) for i in range(1,len(p)-1))
 if d<t:return [p[0],p[-1]]
 return simplify(p[:i+1],t)[:-1]+simplify(p[i:],t)
def glyph(ch):
 cn=ord(ch)>0x3000
 f=zh if cn else latin
 f.set_pixel_sizes(0,100)
 assert f.get_char_index(ord(ch)),ch
 f.load_char(ch,ft.FT_LOAD_NO_HINTING|ft.FT_LOAD_NO_BITMAP)
 o=f.glyph.outline
 if not cn: ft.FT_Outline_Embolden(ctypes.byref(o._FT_Outline),int(64*3.1))
 box=o.get_cbox()
 paths=[]
 def xy(p):return complex(p.x,p.y)/64
 def begin(p,_):paths.append([xy(p)])
 def line(p,_):paths[-1].append(xy(p))
 def curve(*args):
  path=paths[-1];a=[path[-1]]+list(map(xy,args[:-1]))
  for k in range(1,11):
   t=k/10;b=a[:]
   while len(b)>1:b=[p*(1-t)+q*t for p,q in zip(b,b[1:])]
   path.append(b[0])
 o.decompose(None,begin,line,curve,curve)
 result=[]
 for path in paths:
  pts=[((p.real-box.xMin/64)*(.66 if not cn else .88),(box.yMax/64-p.imag)*.80) for p in path]
  pts=simplify(pts)
  if pts[0]==pts[-1]:pts.pop()
  if len(pts)<3:continue
  area=sum((x*b-y*a) for (x,y),(a,b) in zip(pts,pts[1:]+pts[:1]))
  result.append((area,pts))
 # The emboldened Cyrillic U has overlapping diagonals, which
 # produce a hole when filled with the firmware's even-odd rule.
 if ch=='У':
  result=[(1,[(15,63),(8,61),(8,48),(12,51),(18,51),(20,49),(21,47),(4,8),(0,7),(0,0),(22,0),(22,7),(17,8),(26,35),(35,8),(30,7),(30,0),(47,0),(47,7),(43,8),(27,54),(21,61),(18,63)])]
 result.sort(key=lambda u:-abs(u[0]))
 def char(n):return chr(round(n)+33)
 w=(box.xMax-box.xMin)/64*(.66 if not cn else .88)
 size=(box.yMax-box.yMin)/64*.80
 out=char(88 if cn else w)+char(size)+char(max(0,0.8*(92-box.yMax/64)+9))+char(box.xMin/64*.88+12 if cn else 12)
 for area,pts in result:
  assert len(pts)<94,(ch,len(pts))
  out+=('+' if area*result[0][0]>0 else '-')+char(len(pts))
  out+=''.join(char(x)+char(y) for x,y in pts)
 assert all(32<=ord(c)<=126 for c in out),ch
 return out
base=''.join(Path('src/'+s+'.lua').read_text() for s in ['clock','labels'])
chars=set(''.join(re.findall(r"['\"]([^'\"]*)['\"]",base))+Path('src/lines.txt').read_text())
chars={c for c in chars if (c.isalpha() and c.isupper()) or c in ".,-!'"}
chars.update(c for c in base+Path('src/menu.lua').read_text()+Path('src/lines.txt').read_text() if ord(c)>0x3000)
chars.update("ABCDEFGHIJKLMNOPQRSTUVWXYZ")
d={c:glyph(c) for c in sorted(chars)}
Path('art/letters.json').write_text(json.dumps(d,ensure_ascii=False,separators=(',',':')))
print(len(chars),len(str(d)),''.join(sorted(chars)))
