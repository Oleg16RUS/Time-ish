local function split(s)
  local a={}
  for v in s:gmatch('[^ ]+') do a[#a+1]=v end
  return a
end
local function seq(s) local a=split(s);a[0]='';return a end
local function nameAt(s,n) return seq(s)[n] end
local function joined(t)
  local a={}
  for _,v in ipairs(t) do if v~='' then a[#a+1]=v end end
  return table.concat(a,' ')
end
-- Weights in twentieths, with a different phase for each minute.
local weights={2,2,2,2,10,5,5,5,5,20,10,10,10,10,20,13,13,13,13,20,16,16,16,16,20,19,19,19,19}
local order={7,19,1,13,4,11,17,2,9,15,0,6,14,18,3,12,8,5,16,10}
local function beforeHour(h,m,day)
  if m<=30 then return false end
  local t=h*60+m
  local phase=(t*37+(t*t)//7+(t*11)//13)%20
  return order[((day or 0)+phase)%20+1]<weights[m-30]
end
local function ru(h,m,a,b,day)
  local hour=seq('ЧАС ДВА ТРИ ЧЕТЫРЕ ПЯТЬ ШЕСТЬ СЕМЬ ВОСЕМЬ ДЕВЯТЬ ДЕСЯТЬ ОДИННАДЦАТЬ ДВЕНАДЦАТЬ')
  local gen=nameAt('ПЕРВОГО ВТОРОГО ТРЕТЬЕГО ЧЕТВЁРТОГО ПЯТОГО ШЕСТОГО СЕДЬМОГО ВОСЬМОГО ДЕВЯТОГО ДЕСЯТОГО ОДИННАДЦАТОГО ДВЕНАДЦАТОГО',b)
  if m==0 then return h==0 and 'ПОЛНОЧЬ' or h==12 and 'ПОЛДЕНЬ' or hour[a]..' РОВНО' end
  if m==15 then return 'ЧЕТВЕРТЬ '..gen end
  if m==30 then return 'ПОЛОВИНА '..gen end
  if m==45 then return 'БЕЗ ЧЕТВЕРТИ '..hour[b] end
  if beforeHour(h,m,day) then
    local n=60-m
    local t=seq('ОДНОЙ ДВУХ ТРЁХ ЧЕТЫРЁХ ПЯТИ ШЕСТИ СЕМИ ВОСЬМИ ДЕВЯТИ ДЕСЯТИ ОДИННАДЦАТИ ДВЕНАДЦАТИ ТРИНАДЦАТИ ЧЕТЫРНАДЦАТИ ПЯТНАДЦАТИ ШЕСТНАДЦАТИ СЕМНАДЦАТИ ВОСЕМНАДЦАТИ ДЕВЯТНАДЦАТИ ДВАДЦАТИ')
    local v=t[n] or (t[20]..' '..t[n%10])
    return joined({'БЕЗ',v,(n==1 or n==21) and 'МИНУТЫ' or n%5==0 and '' or 'МИНУТ',hour[b]})
  end
  local t=seq('ОДНА ДВЕ ТРИ ЧЕТЫРЕ ПЯТЬ ШЕСТЬ СЕМЬ ВОСЕМЬ ДЕВЯТЬ ДЕСЯТЬ ОДИННАДЦАТЬ ДВЕНАДЦАТЬ ТРИНАДЦАТЬ ЧЕТЫРНАДЦАТЬ ПЯТНАДЦАТЬ ШЕСТНАДЦАТЬ СЕМНАДЦАТЬ ВОСЕМНАДЦАТЬ ДЕВЯТНАДЦАТЬ ДВАДЦАТЬ')
  local digit=m%10
  local teen=m>=11 and m<=14
  local u=not teen and digit==1 and 'МИНУТА' or not teen and digit>=2 and digit<=4 and 'МИНУТЫ' or 'МИНУТ'
  local tens={[2]='ДВАДЦАТЬ',[3]='ТРИДЦАТЬ',[4]='СОРОК',[5]='ПЯТЬДЕСЯТ'}
  return joined({t[m] or (tens[m//10]..' '..t[digit]),u,gen})
end
local function en(h,m,a,b)
  local n=seq('ONE TWO THREE FOUR FIVE SIX SEVEN EIGHT NINE TEN ELEVEN TWELVE THIRTEEN FOURTEEN FIFTEEN SIXTEEN SEVENTEEN EIGHTEEN NINETEEN TWENTY')
  if m==0 then return h==0 and 'MIDNIGHT' or h==12 and 'NOON' or n[a].." O'CLOCK" end
  local i=math.min(m,60-m)
  local k=i==15 and 'QUARTER' or i==30 and 'HALF' or n[i] or ('TWENTY-'..n[i%10])
  return joined({k,i%5==0 and '' or i==1 and 'MINUTE' or 'MINUTES',m>30 and 'TO' or 'PAST',n[m>30 and b or a]})
end
local function de(h,m,a,b)
  local n=seq('EINS ZWEI DREI VIER FÜNF SECHS SIEBEN ACHT NEUN ZEHN ELF ZWÖLF DREIZEHN VIERZEHN FÜNFZEHN SECHZEHN SIEBZEHN ACHTZEHN NEUNZEHN ZWANZIG')
  local v=a==1 and 'EIN' or n[a]
  if m==0 then return h==0 and 'MITTERNACHT' or h==12 and 'MITTAG' or v..' UHR' end
  local p=({[5]='FÜNF NACH',[10]='ZEHN NACH',[15]='VIERTEL NACH',[20]='ZWANZIG NACH',[25]='FÜNF VOR HALB',[30]='HALB',[35]='FÜNF NACH HALB',[40]='ZWANZIG VOR',[45]='VIERTEL VOR',[50]='ZEHN VOR',[55]='FÜNF VOR'})[m]
  if p then return p..' '..n[m<25 and a or b] end
  return v..' UHR '..(n[m] or ((m%10==1 and 'EIN' or n[m%10])..'UND'..nameAt('ZEHN ZWANZIG DREISSIG VIERZIG FÜNFZIG',m//10)))
end
local function es(h,m,a,b)
  local n=seq('UNO DOS TRES CUATRO CINCO SEIS SIETE OCHO NUEVE DIEZ ONCE DOCE TRECE CATORCE QUINCE DIECISÉIS DIECISIETE DIECIOCHO DIECINUEVE VEINTE VEINTIUNO VEINTIDÓS VEINTITRÉS VEINTICUATRO VEINTICINCO VEINTISÉIS VEINTISIETE VEINTIOCHO VEINTINUEVE')
  if m==0 and h%12==0 then return h==0 and 'MEDIANOCHE' or 'MEDIODÍA' end
  local k=m>30 and b or a
  local hr=k==1 and 'LA UNA' or 'LAS '..n[k]
  if m==0 then return hr..' EN PUNTO' end
  local i=math.min(m,60-m)
  local mins=i==15 and 'CUARTO' or i==30 and 'MEDIA' or i==1 and 'UN MINUTO' or n[i]
  return joined({hr,m>30 and 'MENOS' or 'Y',mins})
end
local function pt(h,m,a,b)
  local n=seq('UM DOIS TRÊS QUATRO CINCO SEIS SETE OITO NOVE DEZ ONZE DOZE TREZE QUATORZE QUINZE DEZESSEIS DEZESSETE DEZOITO DEZENOVE VINTE')
  local function hour(i) return i==1 and 'UMA' or i==2 and 'DUAS' or n[i] end
  local function number(i) return n[i] or 'VINTE E '..n[i%10] end
  local hs=h==0 and 'MEIA-NOITE' or h==12 and 'MEIO-DIA' or hour(a)
  if m==0 then return hs..' EM PONTO' end
  if m<=30 then return hs..' E '..(m==30 and 'MEIA' or number(m)) end
  return joined({number(60-m),m==59 and 'MINUTO' or '','PARA',b==1 and 'A' or 'AS',hour(b)})
end
local function zh(h,m,a,b)
  local n=seq('一 二 三 四 五 六 七 八 九 十')
  local function num(i)
    if i<=10 then return n[i] end
    return (i>=20 and n[i//10] or '')..'十'..n[i%10]
  end
  local function hr(i) return (i==2 and '两' or num(i))..'点' end
  if m==0 then return h==0 and '午夜' or h==12 and '正午' or hr(a)..'整' end
  if m==15 or m==30 then return hr(a)..(m==15 and '一刻' or '半') end
  if m==45 or m==50 or m==55 then return '差'..(m==45 and '一刻' or num(60-m)..'分')..hr(b) end
  return hr(a)..(m<10 and '零' or '')..num(m)..'分'
end
local function fr(h,m,a,b)
  local n=seq('UN DEUX TROIS QUATRE CINQ SIX SEPT HUIT NEUF DIX ONZE DOUZE TREIZE QUATORZE QUINZE SEIZE DIX-SEPT DIX-HUIT DIX-NEUF VINGT')
  local k=m>30 and b or a
  local hr=k==12 and ((h+(m>30 and 1 or 0))%24==0 and 'MINUIT' or 'MIDI') or k==1 and 'UNE HEURE' or n[k]..' HEURES'
  if m==0 then return hr..' PILE' end
  if m==30 then return hr..(k==12 and ' ET DEMI' or ' ET DEMIE') end
  if m==15 then return hr..' ET QUART' end
  if m==45 then return hr..' MOINS LE QUART' end
  local i=math.min(m,60-m)
  local v=i==1 and 'UNE MINUTE' or i==21 and 'VINGT ET UNE' or n[i] or 'VINGT-'..n[i%10]
  return joined({hr,m>30 and 'MOINS' or '',v})
end
local function it(h,m,a,b)
  local n=seq('UNO DUE TRE QUATTRO CINQUE SEI SETTE OTTO NOVE DIECI UNDICI DODICI TREDICI QUATTORDICI QUINDICI SEDICI DICIASSETTE DICIOTTO DICIANNOVE VENTI VENTUNO VENTIDUE VENTITRÉ VENTIQUATTRO VENTICINQUE VENTISEI VENTISETTE VENTOTTO VENTINOVE')
  local k=m>30 and b or a
  local hr=k==12 and ((h+(m>30 and 1 or 0))%24==0 and 'MEZZANOTTE' or 'MEZZOGIORNO') or k==1 and "L'UNA" or 'LE '..n[k]
  if m==0 then return hr..' IN PUNTO' end
  local i=math.min(m,60-m)
  local mins=i==15 and 'UN QUARTO' or i==30 and 'MEZZA' or i==1 and 'UN MINUTO' or n[i]
  return joined({hr,m>30 and 'MENO' or 'E',mins})
end
local formats={ru,en,de,es,pt,zh,fr,it}
local function phrase(l,h,m,day)
  return formats[l](h,m,(h+11)%12+1,h%12+1,day)
end
