-- Pick line breaks by legibility, phrase length and available height.
local function layout(s,h,w,limit)
  local tokens=split(s)
  local n=#tokens
  if n==1 then
    if utf8.len(s)>4 and s:find('点') and not s:find('差') then
      local a,b=s:match('^(.-点)(.+)$')
      if a then return {a,b} end
    end
    return {s}
  end
  local widths={}
  for i,t in ipairs(tokens) do widths[i]=bbox(t) end
  local best,cost,lines={},-1e9,{}
  local function go(at,count,low,high,total,penalty)
    if at>n then
      local height=min((h+12)/count-12,w*84/high)
      local score=height-(limit==4 and .019 or .055)*(high-low)-penalty-2.5*count
      if score>cost then
        cost=score;best={}
        local first=1
        for j=1,count do best[j]=table.concat(tokens,' ',first,lines[j]);first=lines[j]+1 end
      end
      return
    end
    if count==limit then return end
    local width=-29
    for i=at,n do
      width=width+widths[i]+29
      lines[count+1]=i
      local p=0
      if i<n and (tokens[i]=='БЕЗ' or widths[i]<80 or tokens[i]=='ET' or tokens[i]=='VOR' or tokens[i]=='PARA') then p=18 end
      if width<108 and count>0 then p=p+14 end
      go(i+1,count+1,min(low,width),max(high,width),total+width,penalty+p)
    end
  end
  go(1,0,5000,0,0,0)
  return best
end
local function block(g,rows,y,w,h,rotation,gap)
  local n=#rows
  local size=(h-(n-1)*gap)/n
  for i,s in ipairs(rows) do word(g,s,y+(i-(n+1)*.5)*(size+gap),w,size,rotation) end
end
local function rect(g,x,y,w,h,r,l,col,fill)
  g:rect(x,y,w,h,{color=col or 15,fill=fill or false,radius=r,line_width=l})
end
local function line(g,x,y,X,Y,w)
  g:line(x,y,X,Y,{color=15,line_width=w})
end
local function caption(l,h,m,day)
  local slot=h//3+1
  local group=say[slot]
  local pick=((day*(#group==10 and 3 or 5))+(h%3)*2+m//30)%#group+1
  return group[pick][l]
end
local function label(g,c,l,h,m,day)
  local s=caption(l,h,m,day)
  if h<6 then
    rect(g,43,630,394,127,7,3)
    rect(g,49,636,382,69,3,1,15,true)
    word(g,closed[l],670,350,48,0,true)
    word(g,s,730,364,27)
  else
    -- Orthogonal basis (16, +/-1) and (-/+1,16). Glyphs and
    -- both rectangles use a common pivot, even for two lines.
    local dir=(day+m//30)%2==0 and 1 or -1
    local co=16/math.sqrt(257)
    local si=dir*co/16
    local function rotate(x,y)
      return round(240+x*co-y*si),round(693+x*si+y*co)
    end
    local function panel(w,h,color)
      local x1,y1=rotate(-w,-h)
      local x2,y2=rotate(w,-h)
      local x3,y3=rotate(w,h)
      local x4,y4=rotate(-w,h)
      g:polygon({x1,y1,x2,y2,x3,y3,x4,y4},color)
    end
    panel(195,51,dark)
    panel(191,47,light)
    panel(188,44,dark)
    panel(187,43,light)
    if l==6 then
      word(g,s,693,349,56,rotate)
    else
      local rows=layout(s,67,349,2)
      block(g,rows,693,349,67,rotate,7)
    end
  end
end
-- Keep the image handle alive for the queued draw commands. At most
-- one decoded scene is held in each lock screen session.
local scene,sceneSlot
local function releaseScene()
  if scene then pcall(function() scene:release() end) end
  scene,sceneSlot=nil,nil
end
local function picture(g,c,slot)
  if sceneSlot~=slot or not scene then
    releaseScene()
    local b=c.base64:decode(pictures[slot])
    if not b then return false end
    scene=c.image:decode(b,{max_w=424,max_h=260})
    if not scene then return false end
    sceneSlot=slot
  end
  local result,err=g:image(scene,28,352,{w=424,h=260})
  if result==false or err then releaseScene();return false end
  return true
end
local function face(c,g,l,h,m,day)
  g:clear(0)
  rect(g,7,12,466,781,20,3);rect(g,14,19,452,767,15,2)
  local function marker(cx,kind)
    local function point(x,y)
      x=x-21;y=y-14
      return round(cx+.74*(x+y*.16)),round(36+.74*(y-x*.16))
    end
    local function brush(p)
      local t={}
      for i=1,#p,2 do t[i],t[i+1]=point(p[i],p[i+1]) end
      g:polygon(t,dark)
    end
    if kind=='НЕ' then
      brush({4,0,10,-1,8,5,4,24,2,30,1,26,-1,30,-1,22,2,9})
      brush({19,2,25,0,22,7,17,28,15,30,14,26,13,28,15,13})
      brush({-2,14,7,12,24,11,22,13,24,14,2,18,-2,17})
      brush({29,2,36,1,45,2,40,4,44,5,33,6,27,24,43,23,38,25,41,26,23,29,21,26})
      brush({26,13,42,12,38,14,40,15,25,17})
      local function draw(p)
        local t={}
        for i=1,#p,2 do t[i],t[i+1]=point(p[i],p[i+1]) end
        g:polyline(t,{color=15,line_width=1})
      end
      draw({10,2,6,20,4,25});draw({26,29,36,28})
    elseif kind=='不' then
      brush({6,2,36,0,34,2,37,3,28,5,6,7,4,5})
      brush({21,4,27,4,20,13,13,18,3,22,9,17,14,13})
      brush({19,11,23,10,22,28,20,31,20,28,17,30})
      brush({25,12,32,15,38,21,36,21,36,24,29,18,24,15})
    else
      if kind=='IN' then
        brush({5,1,22,0,21,3,10,5,3,5})
        brush({11,2,17,1,12,24,7,27})
        brush({1,26,18,23,16,25,17,27,1,30})
      else
        brush({3,2,9,0,5,15,5,22,8,24,12,21,17,1,22,0,18,19,15,25,10,29,4,29,0,25,-1,18})
      end
      brush({19,28,24,2,29,0,35,20,39,0,44,-1,39,20,37,28,33,29,27,11,24,27,22,26,20,30})
    end
  end
  local a=headers[l][1]:gsub(' $','')
  local b=headers[l][3]
  local x
  if a=='' then
    local w=l==6 and 196 or 370
    local left=240-w/2+9
    word(g,b,63,w,24,0,false,left+w/2)
    x=left-11
  else
    local w=round(389*bbox(a)/(bbox(a)+bbox(b)))
    word(g,a,l==5 and 65 or 63,w,l==5 and 29 or 24,0,false,35+w/2)
    word(g,b,63,389-w,24,0,false,56+w+(389-w)/2)
    x=35+w+10.5
  end
  x=round(x)
  marker(x+1,headers[l][2])
  if l==2 or l==5 or l==6 then
    g:polyline({x-6,66,x,56,x+5,65},{color=15,line_width=2})
  else
    g:polyline({x-6,52,x-1,61,x+6,51},{color=15,line_width=2})
  end
  line(g,30,83,449,83,3);line(g,30,89,449,89,1)
  local s=phrase(l,h,m,day)
  local rows=layout(s,229,411,4)
  block(g,rows,225,411,min(229,115*#rows),0,13)
  local ok,shown=pcall(picture,g,c,h//3+1)
  if not ok or not shown then
    g:circle(240,478,91,{color=15,fill=false,line_width=5})
    for i=1,12 do
      local t=i*math.pi/6
      line(g,240+round(75*math.sin(t)),478-round(75*math.cos(t)),240+round(84*math.sin(t)),478-round(84*math.cos(t)),3)
    end
    for i,t in ipairs({(h%12+m/60)*math.pi/6,m*math.pi/30}) do
      local r=i==1 and 44 or 70
      line(g,240,478,240+round(r*math.sin(t)),478-round(r*math.cos(t)),6)
    end
  end
  label(g,c,l,h,m,day)
end
local function show(c,g,l,n)
  local h,m=n.hour,n.minute
  local day=floor(((n.epoch_sec or 0)+(n.offset_minutes or 0)*60)/86400)
  local ok,why=pcall(face,c,g,l,h,m,day)
  if not ok then
    g:clear(0)
    g:text(240,400,string.format('%02d:%02d',h,m),{align='center',valign='middle',font=c.fonts.large,color=15,bold=true})
  end
  return ok,why
end
