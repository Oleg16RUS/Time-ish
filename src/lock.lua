function on_load(c)
  read(c)
  if c.lock then pcall(function() c.lock:set_interval(step*60) end) end
end
function on_draw(c,g)
  show(c,g,lang,c.clock:now())
end
function on_leave() releaseScene() end
