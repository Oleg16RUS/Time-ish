#!/usr/bin/env python3
"""Run Lua 5.4 scripts via the system liblua5.4 when a CLI is unavailable."""
import ctypes as C
from ctypes.util import find_library
import sys
libname=find_library('lua5.4')
if not libname: sys.exit('liblua5.4 not installed')
lua=C.CDLL(libname)
def fn(name,restype,*args):
    f=getattr(lua,name); f.restype=restype; f.argtypes=list(args);return f
P=C.c_void_p;I=C.c_int;S=C.c_char_p
new=fn('luaL_newstate',P)
openlibs=fn('luaL_openlibs',None,P)
close=fn('lua_close',None,P)
load=fn('luaL_loadfilex',I,P,S,S)
pcall=fn('lua_pcallk',I,P,I,I,I,C.c_longlong,P)
tolstr=fn('lua_tolstring',S,P,I,P)
table=fn('lua_createtable',None,P,I,I)
push=fn('lua_pushstring',S,P,S)
rawseti=fn('lua_rawseti',None,P,I,C.c_longlong)
setglobal=fn('lua_setglobal',None,P,S)
if len(sys.argv)<2:sys.exit('usage: lua54.py script.lua [args]')
L=new()
if not L:sys.exit('cannot allocate Lua state')
try:
    openlibs(L)
    table(L,len(sys.argv)-1,0)
    for i,arg in enumerate(sys.argv[1:]):
        push(L,arg.encode());rawseti(L,-2,i)
    setglobal(L,b'arg')
    rc=load(L,sys.argv[1].encode(),None)
    if not rc:rc=pcall(L,0,0,0,0,None)
    if rc:
        message=tolstr(L,-1,None)
        print(message.decode('utf-8','replace') if message else 'Lua error',file=sys.stderr)
        sys.exit(1)
finally:
    close(L)
