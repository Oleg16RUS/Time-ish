local names={'Русский','English','Deutsch','Español','Português','简体中文','Français','Italiano'}
local ui={
 {'Обновление часов','Экран блокировки','Язык','Назначить заставкой','Отключить заставку','Выход','Назад','Каждую минуту','Каждые 5 минут','Каждые 10 минут','Не удалось сохранить','Заставка недоступна','Настройки сохраняются сразу.'},
 {'Clock updates','Lock screen','Language','Set as lock screen','Disable lock screen','Exit','Back','Every minute','Every 5 minutes','Every 10 minutes','Save failed','Lock screen unavailable','Changes are saved automatically.'},
 {'Uhraktualisierung','Sperrbildschirm','Sprache','Als Sperrbild festlegen','Sperrbild deaktivieren','Beenden','Zurück','Jede Minute','Alle 5 Minuten','Alle 10 Minuten','Speichern fehlgeschlagen','Sperrbild nicht verfügbar','Änderungen werden sofort gespeichert.'},
 {'Actualización del reloj','Pantalla de bloqueo','Idioma','Usar como pantalla de bloqueo','Desactivar pantalla de bloqueo','Salir','Volver','Cada minuto','Cada 5 minutos','Cada 10 minutos','Error al guardar','Bloqueo no disponible','Los cambios se guardan al instante.'},
 {'Atualização do relógio','Tela de bloqueio','Idioma','Usar como tela de bloqueio','Desativar tela de bloqueio','Sair','Voltar','A cada minuto','A cada 5 minutos','A cada 10 minutos','Erro ao salvar','Bloqueio indisponível','As alterações são salvas na hora.'},
 {'时钟更新','锁屏','语言','设为锁屏','取消锁屏','退出','返回','每分钟','每五分钟','每十分钟','保存失败','锁屏不可用','设置自动保存'},
 {'Mise à jour de l’heure','Écran de verrouillage','Langue','Utiliser comme écran de verrouillage','Désactiver l’écran de verrouillage','Quitter','Retour','Chaque minute','Toutes les 5 minutes','Toutes les 10 minutes','Échec de la sauvegarde','Verrouillage indisponible','Enregistrement automatique.'},
 {'Aggiornamento orologio','Schermata di blocco','Lingua','Usa come schermata di blocco','Disattiva schermata di blocco','Esci','Indietro','Ogni minuto','Ogni 5 minuti','Ogni 10 minuti','Errore di salvataggio','Blocco non disponibile','Salvataggio automatico delle modifiche.'}
}
local steps={1,5,10}
local page,buttons,focus,notice,downX,downY,lastKey,lastMS,running
local function active(c)
  local ok,v=pcall(function() return c.lockscreen:is_default() end)
  return ok and v==true
end
local function save(c,l,v)
  if l==lang and v==step then return end
  local s=l..','..v
  local ok,written=pcall(function()
    return c.storage:write('time.cfg',s)~=false and c.storage:read('time.cfg')==s
  end)
  if ok and written then lang,step=l,v else notice=11 end
end
local function go(c,dest)
  page,buttons,focus,notice=dest,{},0,nil
  c:invalidate()
end
local function back(c)
  if page==0 then c:quit() else go(c,0) end
end
local function activate(c,i)
  if i==#buttons then back(c);return end
  if page==0 then
    if i~=2 then go(c,i);return end
    notice=nil
    local ok,result,why=pcall(function()
      if active(c) then return c.lockscreen:clear_default() end
      return c.lockscreen:set_default()
    end)
    if not ok or result==false or why then notice=12 end
    pcall(function() c:after(1200,function() if running then c:invalidate() end end) end)
  else
    local which=page
    page,buttons,focus,notice=0,{},0,nil
    if which==3 then save(c,i,step) else save(c,lang,steps[i]) end
  end
  c:invalidate()
end
-- Small sloth with glasses and a clock, drawn independently of the scenes.
local function logo(g)
  local function disk(x,y,r,col) g:circle(x,y,r,{color=col,fill=true}) end
  local function path(t,w) g:polyline(t,{color=15,line_width=w}) end
  disk(46,43,24,15);disk(46,45,21,0)
  g:polygon({24,37,29,25,39,20,36,17,47,19,45,15,54,20,57,18,64,26,69,39,60,30,54,29,46,32,38,29,32,30},dark)
  for _,x in ipairs({36,55}) do
    g:rect(x-9,34,18,13,{color=15,radius=5,fill=false,line_width=2})
    path({x-4,39,x-2,41,x+2,41,x+4,39},2)
  end
  path({44,39,47,39},2)
  disk(45,50,3,15)
  path({39,54,42,56,47,56,50,54},2)
  disk(64,59,14,0);disk(64,59,12,15);disk(64,59,10,0)
  path({64,52,64,59,69,62},2)
end
function on_load(c)
  read(c)
  running=true;page=0;buttons={};focus=0;notice=nil;lastKey=nil;lastMS=0
end
function on_resume(c) c:invalidate() end
function on_draw(c,g)
  local u=ui[lang]
  buttons={}
  local function txt(x,y,s,i,w,bold,center)
    local f=i==1 and c.fonts.small or i==3 and c.fonts.large or c.fonts.medium
    if utf8.codepoint(s)>12000 then
      local h=i==1 and 17 or i==3 and 26 or 21
      local width=min(w,utf8.len(s)*(h+3))
      word(g,s,y,width,h,0,false,center and x or x+width//2)
      return
    end
    if f:measure(s)>w then f=i==3 and c.fonts.medium or c.fonts.small end
    g:text(x,y,s,{font=f,align=center and 'center' or 'left',valign='middle',bold=bold or false,color=15})
  end
  local function box(x,y,w,h,r,l)
    g:rect(x,y,w,h,{fill=false,color=15,radius=r,line_width=l})
  end
  local function target(x,y,w,h)
    local i=#buttons+1
    buttons[i]={x=x,y=y,w=w,h=h}
    if focus==i then box(x+1,y+1,w-2,h-2,9,3) end
  end
  local function rule(y) g:line(20,y,460,y,{color=15,line_width=1}) end
  local function row(y,h,s,v,sel)
    local cy=y+h//2
    if sel~=nil then
      g:circle(42,cy,11,{color=15,fill=false,line_width=2})
      if sel then g:circle(42,cy,6,{color=15,fill=true}) end
      txt(71,cy,s,2,383,true)
    else
      g:polyline({439,cy-7,446,cy,439,cy+7},{line_width=3,color=15})
      txt(26,cy-13,s,2,397,true)
      txt(26,cy+15,v,1,397)
    end
    rule(y+h)
    target(14,y,452,h)
  end
  local function action(x,w,s)
    box(x,722,w,56,11,2)
    txt(x+w//2,750,s,1,w-8,true,true)
    target(x-5,717,w+10,66)
  end
  g:clear(0)
  if page==0 then
    logo(g)
    txt(90,44,'Time-ish',3,350,true)
    rule(89)
    row(89,82,u[1],u[step==1 and 8 or step==5 and 9 or 10])
    row(171,82,u[2],u[active(c) and 5 or 4])
    row(253,82,u[3],names[lang])
    txt(240,663,u[notice or 13],1,452,notice~=nil,true)
    txt(240,690,'Oleg16RUS   /   v1.0.3',1,450,false,true)
    action(11,146,u[6])
  else
    txt(22,38,u[page],3,436,true)
    rule(74)
    if page==3 then
      for i,s in ipairs(names) do row(74+(i-1)*78,78,s,nil,lang==i) end
    else
      for i,v in ipairs(steps) do row(74+(i-1)*82,82,u[i+7],nil,step==v) end
    end
    action(11,172,u[7])
  end
end
function on_input(c,e)
  if not running then return true end
  if e.type=='key' then
    local k=e.key or e.name
    local p=e.phase or e.action or e.state
    if p=='up' or p=='release' or p=='released' or e.pressed==false then return true end
    local now=e.time_ms or c.clock:millis()
    if k==lastKey and now>=lastMS and now-lastMS<230 then return true end
    lastKey=k;lastMS=now
    local d=(k=='up' or k=='left') and -1 or (k=='down' or k=='right') and 1 or 0
    if k=='back' then back(c)
    elseif #buttons>0 then
      if (k=='ok' or k=='confirm') and focus>0 then activate(c,focus)
      elseif d~=0 or k=='ok' or k=='confirm' then
        if focus==0 then
          focus=page==3 and lang or page==1 and (step==1 and 1 or step==5 and 2 or 3) or 1
        else focus=(focus-1+d)%#buttons+1 end
        c:invalidate()
      end
    end
  elseif e.type=='pointer' or e.type=='touch' then
    if e.phase=='down' then downX=e.x;downY=e.y;return true end
    if e.phase=='cancel' then downX=nil;downY=nil;return true end
    if e.phase and e.phase~='up' then return true end
    local x,y=e.x or -1,e.y or -1
    local dx,dy=downX and x-downX or 0,downY and y-downY or 0
    downX=nil;downY=nil;focus=0
    if e.gesture=='swipe_right' or (dx>60 and dx>math.abs(dy)) then back(c)
    elseif (not e.gesture or e.gesture=='tap') and math.abs(dx)<35 and math.abs(dy)<35 then
      for i,b in ipairs(buttons) do
        if x>=b.x and y>=b.y and x<b.x+b.w and y<b.y+b.h then activate(c,i);break end
      end
    end
  end
  return true
end
function on_leave() running=false;buttons={} end
