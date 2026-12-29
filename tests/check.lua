-- Run appended to app/lockscreen.lua by tests/check.py.
local examples={
 {1,16,4,'ЧЕТЫРЕ МИНУТЫ ПЯТОГО'},{1,23,55,'БЕЗ ПЯТИ ДВЕНАДЦАТЬ'},
 {1,11,28,'ДВАДЦАТЬ ВОСЕМЬ МИНУТ ДВЕНАДЦАТОГО'},{1,13,45,'БЕЗ ЧЕТВЕРТИ ДВА'},
 {1,16,30,'ПОЛОВИНА ПЯТОГО'},{2,2,1,'ONE MINUTE PAST TWO'},
 {3,16,30,'HALB FÜNF'},{4,11,45,'LAS DOCE MENOS CUARTO'},
 {5,7,55,'CINCO PARA AS OITO'},{6,2,4,'两点零四分'},
 {7,23,45,'MINUIT MOINS LE QUART'},{8,4,30,'LE QUATTRO E MEZZA'}
}
for _,t in ipairs(examples) do assert(phrase(t[1],t[2],t[3])==t[4],t[4]) end
local g={};local count=0;local maxCount=0;local seen=0;local n=0
local function check(x,y)
  assert(x>=0 and x<480 and y>=0 and y<800, x..','..y)
end
function g:polygon(pts,o)
  assert(#pts%2==0 and #pts>=6)
  count=count+1
  for i=1,#pts,2 do check(pts[i],pts[i+1]) end
end
function g:line(x,y,X,Y,o) check(x,y);check(X,Y) end
function g:polyline(pts,o)
  assert(#pts>=4 and #pts%2==0)
  for i=1,#pts,2 do check(pts[i],pts[i+1]) end
end
function g:clear() end
function g:rect(x,y,w,h,o) check(x,y);check(x+w,y+h) end
local loads,releases,draws=0,0,0
local c={base64={decode=function(_,x) return x end},image={}}
function c.image:decode(b)
  loads=loads+1
  assert(loads==releases+1)
  return {bytes=b,release=function(self)
    assert(not self.released)
    self.released=true
    releases=releases+1
  end}
end
local pictureSeen
function g:image(img,x,y,o)
  assert(not img.released and x==28 and y==352 and o.w==424 and o.h==260)
  draws=draws+1;pictureSeen=img
end
for l=1,8 do
  for j,group in ipairs(say) do
    local used={}
    for d=0,#group-1 do
      local distinct={}
      for slot=0,5 do
        local h=(j-1)*3+slot//2
        local m=slot%2*30
        local text=caption(l,h,m,d)
        assert(text==caption(l,h,m+29,d))
        assert(not distinct[text],'repeated '..text)
        distinct[text]=true
        if not used[text] then label(g,c,l,h,m,d);seen=seen+1 end
        used[text]=true
      end
    end
    for _,v in ipairs(group) do assert(used[v[l]]) end
  end
  for h=0,23 do
    for m=0,59 do
      pictureSeen=false;count=0
      local s=phrase(l,h,m)
      assert(#s>0 and not s:find('  '))
      local rows=layout(s,229,411,4)
      assert(#rows>=1 and #rows<=4)
      assert(table.concat(rows,l==6 and '' or ' ')==s,s)
      face(c,g,l,h,m,20816)
      assert(pictureSeen and not pictureSeen.released and pictureSeen.bytes==pictures[h//3+1] and count>5,s)
      n=n+1;maxCount=math.max(maxCount,count)
    end
  end
end
assert(n==11520 and seen==488)
print(n,'clock frames',seen,'captions',maxCount,'max polygon count')

assert(loads==8*8 and draws==11520 and releases==loads-1)
on_leave()
assert(releases==loads)
print('Image lifecycle OK',loads,releases,draws)
local stamp={}
function stamp:polygon(p,col)
  if not self.outer then self.outer=p end
  if self.idx==5 then self.letter=p end
  self.idx=self.idx+1
end
for l=1,8 do
 for h=6,23 do
  for d=0,9 do
   local prior
   for _,m in ipairs({0,30}) do
    stamp.idx=1;stamp.outer=nil;stamp.letter=nil
    label(stamp,c,l,h,m,d)
    local p=stamp.outer
    local x,y,u,v=p[3]-p[1],p[4]-p[2],p[5]-p[3],p[6]-p[4]
    assert(math.abs((x*u+y*v)/math.sqrt((x*x+y*y)*(u*u+v*v)))<0.009)
    assert(not prior or y==-prior)
    assert(p[1]+p[5]==480 and p[2]+p[6]==1386)
    prior=y
    assert(stamp.letter)
   end
  end
 end
end
print('Stamp geometry OK')
local rates={10,10,10,10,50,25,25,25,25,100,50,50,50,50,100,65,65,65,65,100,80,80,80,80,100,95,95,95,95}
local examples36={}
for h=0,23 do
 for m=31,59 do
  local neg=0
  for d=20800,20819 do
    local text=phrase(1,h,m,d)
    assert(text==phrase(1,h,m,d))
    if text:find('^БЕЗ ') then neg=neg+1 end
    if h==16 and m==36 then examples36[text]=true end
    for _,r in ipairs(layout(text,229,411,4)) do assert(bbox(r)>0) end
  end
  assert(neg*5==rates[m-30],h..' '..m)
 end
end
assert(examples36['ТРИДЦАТЬ ШЕСТЬ МИНУТ ПЯТОГО'] and examples36['БЕЗ ДВАДЦАТИ ЧЕТЫРЁХ МИНУТ ПЯТЬ'])
print('Russian distribution OK over 13920 cases')
