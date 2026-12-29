--[[
Time-ish Display. Derived outlines, SIL OFL 1.1.
Noto Sans CJK. © 2014-2021 Adobe (http://www.adobe.com/).
Copyright 2010-2012 Google Corporation.
Copyright 2020 The Merriweather Project Authors (https://github.com/EbenSorkin/Merriweather4) with Reserved Font Name "Merriweather".

This Font Software is licensed under the SIL Open Font License, Version 1.1.
This license is copied below, and is also available with a FAQ at:
https://openfontlicense.org


-----------------------------------------------------------
SIL OPEN FONT LICENSE Version 1.1 - 26 February 2007
-----------------------------------------------------------

PREAMBLE
The goals of the Open Font License (OFL) are to stimulate worldwide
development of collaborative font projects, to support the font creation
efforts of academic and linguistic communities, and to provide a free and
open framework in which fonts may be shared and improved in partnership
with others.

The OFL allows the licensed fonts to be used, studied, modified and
redistributed freely as long as they are not sold by themselves. The
fonts, including any derivative works, can be bundled, embedded, 
redistributed and/or sold with any software provided that any reserved
names are not used by derivative works. The fonts and derivatives,
however, cannot be released under any other type of license. The
requirement for fonts to remain under this license does not apply
to any document created using the fonts or their derivatives.

DEFINITIONS
"Font Software" refers to the set of files released by the Copyright
Holder(s) under this license and clearly marked as such. This may
include source files, build scripts and documentation.

"Reserved Font Name" refers to any names specified as such after the
copyright statement(s).

"Original Version" refers to the collection of Font Software components as
distributed by the Copyright Holder(s).

"Modified Version" refers to any derivative made by adding to, deleting,
or substituting -- in part or in whole -- any of the components of the
Original Version, by changing formats or by porting the Font Software to a
new environment.

"Author" refers to any designer, engineer, programmer, technical
writer or other person who contributed to the Font Software.

PERMISSION & CONDITIONS
Permission is hereby granted, free of charge, to any person obtaining
a copy of the Font Software, to use, study, copy, merge, embed, modify,
redistribute, and sell modified and unmodified copies of the Font
Software, subject to the following conditions:

1) Neither the Font Software nor any of its individual components,
in Original or Modified Versions, may be sold by itself.

2) Original or Modified Versions of the Font Software may be bundled,
redistributed and/or sold with any software, provided that each copy
contains the above copyright notice and this license. These can be
included either as stand-alone text files, human-readable headers or
in the appropriate machine-readable metadata fields within text or
binary files as long as those fields can be easily viewed by the user.

3) No Modified Version of the Font Software may use the Reserved Font
Name(s) unless explicit written permission is granted by the corresponding
Copyright Holder. This restriction only applies to the primary font name as
presented to the users.

4) The name(s) of the Copyright Holder(s) or the Author(s) of the Font
Software shall not be used to promote, endorse or advertise any
Modified Version, except to acknowledge the contribution(s) of the
Copyright Holder(s) and the Author(s) or with their explicit written
permission.

5) The Font Software, modified or unmodified, in part or in whole,
must be distributed entirely under this license, and must not be
distributed under any other license. The requirement for fonts to
remain under this license does not apply to any document created
using the Font Software.

TERMINATION
This license becomes null and void if any of the above conditions are
not met.

DISCLAIMER
THE FONT SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND,
EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO ANY WARRANTIES OF
MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT
OF COPYRIGHT, PATENT, TRADEMARK, OR OTHER RIGHT. IN NO EVENT SHALL THE
COPYRIGHT HOLDER BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY,
INCLUDING ANY GENERAL, SPECIAL, INDIRECT, INCIDENTAL, OR CONSEQUENTIAL
DAMAGES, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING
FROM, OUT OF THE USE OR INABILITY TO USE THE FONT SOFTWARE OR FROM
OTHER DEALINGS IN THE FONT SOFTWARE.

]]
local lang,step=1,1
local function read(c)
  local ok,s=pcall(function() return c.storage:read('time.cfg') end)
  local l,n
  if ok and type(s)=='string' then l,n=s:match('^([1-8]),(%d+)$') end
  lang=tonumber(l) or 1
  step=n=='10' and 10 or n=='5' and 5 or 1
end

local alphabet={["不"]="yg50+8$!$+G+>67=*F!K(S7JD?DgPgP=_HkStKiCW6P;P2U+q+q!",["中"]="yl05+1?!?/!/!W,W,S?S?lKlKS_S_WjWj/K/K!-%_JKJK8_8-%,J,8?8?J",["为"]="yk01+@?!>4#4#===9I5Q+]!c)k4b=ZBPFGH=b=`V^_\\aZbMaOfPk\\kcjhej]lOm4I4I!+%GIQX[SPE+%)&13;/2#",["五"]="ya72+3+8+B:B6W!W!apapW_Wb8G8I*j*j!&!&*>*<8-%AWFBVBTW",["体"]="yl0.+<;/;8M8GCCJ<T7Y>`FWF^R^Rk\\k\\^h^hWo`wXrSkJa8t8t/\\/\\!R!R/+*3!+2!?'I,C,l6l63=$-%\\V\\AaLgV-%RVGVMLRB",["保"]="yl0/+;A$A@S@SG;G;PNPDZ8a@iJaSXSl]l]WfaoiwalZbPtPtG]G]@p@p$+*6!-2!?'I-B-l7l74@$-%K-e-e7K7",["出"]="yl04+;!I!h^h^ljljI^I^^K^KEfEf(Z(Z<K<K!?!?<1<1(&(&E?E?^-^-I",["分"]="yk00+J[!Q%Y1c>4>=2E$9!6(/2';!?*G/B/G>G;Q4Z-_#c*k6f>`A\\ETIG[GZYX_UaIaKeLj\\j_hbee\\fAkFt>f1",["动"]="yk11+O%b,`AZB^J\\DcLkRcYV[K]:f:eUc^`aU`XeYjdjihmdn\\q1]1^!S!S1I1I:S:QLNUK[CF:H>R/U7AHAH8!8!A,A&S$X!Y+%$&$.F.F&",["十"]="yl01+-C!C>!>!HCHClOlOHqHq>O>O!",["取"]="yi30+1!V#_;[;iEiEZLYLQEQE*J*J!\"!\"*'*'U+4K&K/N/RBYRQ[HbOiWc_[ebmhtal[eRjHm?q'k&-&f/c<_HZ<W/-%1:;:;C1C-%1K;K;S1T-%1*;*;212",["可"]="yg51+0!!!+[+[\\Y]I]Mg\\faedcf`f\\g+q+q!+')4)Y3Y3SOSO4-%3=D=DJ3J",["回"]="yi23+)!!!i,i,eaeaimim!-%,\\,+a+a\\+%444SYSY4-%>=N=NK>K",["失"]="yl00+KD!D.8.<$0\"+1&9\"=,B37D7DD#D#NAN<V6Z+`!d(l3h;dB_GYKSR]Ycdinlucla`[ZWSNrNrDODP7k7k.P.P!",["存"]="yl0/+3@!<+$+$585.B'I!M&V.P.l9l9EC5s5s+H+K#+7TITO>O>XTXTcHcKlWlZk]i_e_XtXtO_O_Lo?i:E;EC]C",["屏"]="yi3/+J>9A?7?7GBGBO5O5WAW<]4b;iAfGaI]LWZWZididWsWsOdOdGqGq?e?i9_7p7p!*!)N&Y!d*i/b2U4G47E7-%4)d)d.4.-&H7^7Z?E?L=-%ZOLOLGZG",["文"]="ym//+9C$H/#/#9199HCV4^!d'm;fK][fnlucc^SU^Hf9s9s/M/T-N!-&KOBE;9Z9TE",["新"]="yl//+C0#3)#)#1/1(3+;\";\"C3C3I#I#Q3Q3c+c.k7j;h<d<QKQKI<I<CLCL;C;G2@1K1K)=)9!+9>VEbL^HfPlTeV]XQYEaEallllEtEt<Y<Y/r)j\"^&O)OOL^ES+')S%Z!_(d-]1U-&01>1:;/;4:",["时"]="yj03+'!'!c+c+]?]?'+3]!]/C/C9]9]`[aLaOj^jchffh`h9q9q/h/h!+%DBPUYPL>-%6F6T+T+F-%6=+=+/6/",["更"]="yi30+>+.+O4O,R5[,^!`'i5e?aGdUfohqct^W]H[LUNOkOk.P.P*p*p!#!#*E*E.-%PHPB`B`H-%P6`6`;P;-%56E6E;5;-%5BEBEH5H-%COAS>V5O",["每"]="ym//+B\"H\"Q.Q+bZbYdXeMeOmYm^lchebpbpZfZgQtQtHgHg73781p1p)=)@$5!-0!;+A1:/H-&@TJZ7Z8QCQ-&\\ZQZTWJQ\\Q-&]@]IRIUFK@-&ACKI:I;@D@",["消"]="yl0/+1R!R7@7@lJlJ\\e\\dcYc\\ljkmiodo7]7]!+%#f-l:R3L+%i#a2j5s&+'!>*B1H7@0;'7+'%(.-52;+4&+\"+'='B/E6N2K+F#-%JNeNeTJT-%JFJ@e@eF",["用"]="yg5/+7+!+A+L(W!a)g-c1\\4OGOGfQfQOdOc]U]Yffflcnan]n!-%d<dFQFQ<-%d*d3Q3Q*-%6<G<GF6F-%6*G*G363",["简"]="ym/0+%:G:c[c[G+->9>BeBdccdYd\\lgkmingodo9+.S!N+H3P8W/[/a9j5f/r/r([(]#+./!)+!4*92/5/:9C6@/J/J(7(9#+%&B&m0m0B+%+;4E<@26-%RXR\\C\\CX-%CMRMRRCR",["置"]="yg21+9+@+`!`!gpgp`f`f@K@L=n=n6M6M3l3l!&!&3C3B6\"6\"=A=A@-%5U[U[X5X-%5`5][][`-%5M[M[Q5Q-%5I5F[F[I-%W'a'a,W,-%C'M'M,C,-%0':':,0,",["自"]="yl0:+-:!8+!+!l,l,hVhVlala+C+G\"-%,WVWV_,_-%,=,5V5V=-%,FVFVN,N",["言"]="ym/1+),S,m7m7j\\j\\lflfS+)@#E,!,!4q4q,R,J!+%-9-AeAe9+%-F-MeMeF-%7b7[\\[\\b",["设"]="yk10+4?C?LFLBMHUN\\D`9c>kKgVbahmktci`_\\hRoEhB+5G#G-F2B7;;BBH>M:P3Q+]+]8^;`>e?r?r7h7g7g#+,!9!B,B+[*_'b,jAY=Q6W69+%''54<--!-&aL]RWWQRLL",["语"]="yk10+5-j@]@kJkJhchcknknN@N@[>T5Y58!8!B+B+[*_'b+3@1@9J9H@:@:IsIs@j@k1V1X+p+p\"=\"=+M+L1-%J`JVcVc`+%%'34:-+!-%S@T9`9`@",["败"]="yk00+AU!O2H@H$%$%U.U.-?-?UHUHBMIOFSPYXR_IdOkWf^`efnktdk_dXjIn7r7r/[/^#+.212J0S+]%c!e'k,h3b7Z:R;J;1-'W7e7bE^PYGU<+%8[BiIe?W",["返"]="yk0/+AJDVNOSFVL^VZ^Ti^qWeMlCp5j3K4K.`,t)k!X$A&@>?H<R8WA]CZFTHMK<d<]GR?+47=#=#F-F-Z']!b(k.d1b?hIjXjriu_^aJaA_7[+%$'059/,\"",["退"]="yi2/+5A\\YVXNKPKAhA_GWAPF^Qi[qVfLrEk@k!A!AN?R<T+37;#;#D-D-Y!a'i/b3`@fJgXhrgu^__K_@]7Y+'$&+-139.3',!-%a4a9K9K4-%a-K-K)a)",["钟"]="yl0/+1W!W1F1FWOWORWRWlalaRiRiWsWs1a1a!+@$H$Q/Q/_-b*e/lEaDY9]9QDQDH9H9@B@B8+802D2D)5)7$.!(+!3&=):)@/@/H-%a:i:iIaI-%W:WIOIO:",["锁"]="ym//+@$H$Q/Q._-b(g/lD`BX8]8QCQCH8H8@B@B8+8/1D1D)4)7$.!(,!4&=(:(@/@/H+-W!W5G5G\\Q\\Q>g>g[q[q5a5a!+/VAVQTXP]M_Dd?fEmLjUe\\__Y`RaA+%[aomvfa\\+'E'J.M5U1R*M#+%j$c2j4t&"}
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

