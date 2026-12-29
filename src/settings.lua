local lang,step=1,1
local function read(c)
  local ok,s=pcall(function() return c.storage:read('time.cfg') end)
  local l,n
  if ok and type(s)=='string' then l,n=s:match('^([1-8]),(%d+)$') end
  lang=tonumber(l) or 1
  step=n=='10' and 10 or n=='5' and 5 or 1
end
