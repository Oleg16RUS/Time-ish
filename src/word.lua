local min,max,floor=math.min,math.max,math.floor
local function round(x) return floor(x+.5) end
local function bbox(s)
  local w,y0,y1=0,120,0
  for _,u in utf8.codes(s) do
    if u==32 then w=w+24
    else
      local glyph=alphabet[utf8.char(u)]
      local a,b,c=glyph:byte(1,3)
      w=w+a-28
      if u>12000 then y0=10;y1=87
      else y0=min(y0,c-33);y1=max(y1,b+c-66) end
    end
  end
  return w-5,y0,y1
end
local dark,light={fill=true,color=15},{fill=true,color=0}
local function word(g,s,y,W,H,rotation,white,center,mark)
  local w,a,b=bbox(s)
  local sy=H/(b-a)
  local sx=min((W-(mark and 6 or 0))/w,sy*1.22)
  sy=min(sy,sx*1.57)
  local x=-w*.5
  local yy=y-(a+b)*.5*sy
  local cx=center or 240
  local left,right
  if mark then cx=cx-3 end
  for pos,u in utf8.codes(s) do
    if mark and pos==mark[1] then left=round(cx+x*sx) end
    if mark and pos==mark[2] then
      right=round(cx+(x-5)*sx)
      cx=cx+6
    end
    if u==32 then x=x+24
    else
      local p=alphabet[utf8.char(u)]
      local ox=x+p:byte(4)-45
      local oy=yy+(p:byte(3)-33)*sy
      local i=5
      while i<#p do
        local sign,n=p:byte(i,i+1)
        local pts={}
        for j=1,2*(n-33),2 do
          local dx,dy=p:byte(i+j+1,i+j+2)
          local X=(ox+dx-33)*sx
          local Y=oy+(dy-33)*sy
          if rotation and rotation~=0 then
            pts[j],pts[j+1]=rotation(X,Y-693)
          else
            pts[j]=round(cx+X)
            pts[j+1]=round(Y)
          end
        end
        g:polygon(pts,((sign==43)~=(white==true)) and dark or light)
        i=i+2+2*(n-33)
      end
      x=x+p:byte()-28
    end
  end
  return left,right
end
