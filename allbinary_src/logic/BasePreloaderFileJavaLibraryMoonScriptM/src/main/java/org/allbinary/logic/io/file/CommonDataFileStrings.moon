-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2026 AllBinary
-- 
-- By agreeing to this license you and any business entity you represent are
-- legally bound to the AllBinary Open License Version 1 legal agreement.
-- 
-- You may obtain the AllBinary Open License Version 1 legal agreement from
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository.
-- 
-- Created By: Travis Berthelot
-- 
-- Generated Code Do Not Modify
-- package org.allbinary.logic.io.file
CommonDataFileStrings = {}
package.loaded['org.allbinary.logic.io.file.CommonDataFileStrings'] = CommonDataFileStrings
require('java.lang.String')
local java_lazy
java_lazy = (name) ->
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
    return
  return setmetatable({}, {__jmodule: name, __index: jm_fn_1, __newindex: jm_fn_2})
local java_real
java_real = (class_jm) ->
  metatable = type(class_jm) == 'table' and getmetatable(class_jm)
  if metatable and rawget(metatable, '__jmodule')
    return require(metatable.__jmodule)
  return class_jm
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
CommonDataFileStrings.__index = CommonDataFileStrings
CommonDataFileStrings.className = 'CommonDataFileStrings'
CommonDataFileStrings.javaClassName = 'org.allbinary.logic.io.file.CommonDataFileStrings'
CommonDataFileStrings._init_fields = =>
  self.XML = 'xml'
  self._XML = '.xml'
  self.JSON = 'json'
  self._JSON = '.json'
  self.XSL = 'xsl'
  self._XSL = '.xsl'
  self.JAVA = 'java'
  self._JAVA = '.java'
  self.KT = 'kt'
  self._KT = '.kt'
  self.TS = 'ts'
  self._TS = '.ts'
  self.JS = 'js'
  self._JS = '.js'
  self.CPP = 'cpp'
  self._CPP = '.cpp'
  self.H = 'h'
  self._H = '.h'
  self.PY = 'py'
  self._PY = '.py'
  self.GO = 'go'
  self._GO = '.go'
  self.CS = 'cs'
  self._CS = '.cs'
  self.ADB = 'adb'
  self._ADB = '.adb'
  self.ADS = 'ads'
  self._ADS = '.ads'
  self.ADA = 'ada'
  self._ADA = '.ada'
  self.RUST = 'rs'
  self._RUST = '.rs'
  self.C = 'c'
  self._C = '.c'
  self.CSHARP = 'cs'
  self._CSHARP = '.cs'
  self.ERL = 'erl'
  self._ERL = '.erl'
  self.HS = 'hs'
  self._HS = '.hs'
  self.HX = 'hx'
  self._HX = '.hx'
  self.LUA = 'lua'
  self._LUA = '.lua'
  self.PAS = 'pas'
  self._PAS = '.pas'
  self.ML = 'ml'
  self._ML = '.ml'
  self.PL = 'pl'
  self._PL = '.pl'
  self.RB = 'rb'
  self._RB = '.rb'
  self.ZIG = 'zig'
  self._ZIG = '.zig'
  self.PM = 'pm'
  self._PM = '.pm'
  self.KTS = 'kts'
  self._KTS = '.kts'
  self.CBL = 'cbl'
  self._CBL = '.cbl'
  self.COB = 'cob'
  self._COB = '.cob'
  self.F90 = 'f90'
  self._F90 = '.f90'
  self.F = 'f'
  self._F = '.f'
  self.DART = 'dart'
  self._DART = '.dart'
  self.EX = 'ex'
  self._EX = '.ex'
  self.EXS = 'exs'
  self._EXS = '.exs'
  self.M = 'm'
  self._M = '.m'
  self.SWIFT = 'swift'
  self._SWIFT = '.swift'
  self.ASM = 'asm'
  self._ASM = '.asm'
  self.S = 's'
  self._S = '.s'
  self.NIM = 'nim'
  self._NIM = '.nim'
  self.VALA = 'vala'
  self._VALA = '.vala'
  self.LISP = 'lisp'
  self._LISP = '.lisp'
  self.RKT = 'rkt'
  self._RKT = '.rkt'
  self.SCM = 'scm'
  self._SCM = '.scm'
  self.AS = 'as'
  self._AS = '.as'
  self.OBX = 'obx'
  self._OBX = '.obx'
  self.SCALA = 'scala'
  self._SCALA = '.scala'
  self.GROOVY = 'groovy'
  self._GROOVY = '.groovy'
  self.JL = 'jl'
  self._JL = '.jl'
  self.TCL = 'tcl'
  self._TCL = '.tcl'
  self.WREN = 'wren'
  self._WREN = '.wren'
  self.JANET = 'janet'
  self._JANET = '.janet'
  self.GR = 'gr'
  self._GR = '.gr'
  self.ELM = 'elm'
  self._ELM = '.elm'
  self.KOTLIN = 'kotlin'
  self.TYPESCRIPT = 'typescript'
  self.JAVASCRIPT = 'javascript'
  self.C_PLUS_PLUS = 'c++'
  self.PYTHON = 'python'
  self.C_SHARP = 'c#'
  self.RUST_NAME = 'rust'
  self.RUBY = 'ruby'
  self.PERL = 'perl'
  self.OBJECT_PASCAL = 'objectpascal'
  self.OCAML = 'ocaml'
  self.HASKELL = 'haskell'
  self.HAXE = 'haxe'
  self.ERLANG = 'erlang'
  self.COBOL = 'cobol'
  self.FORTRAN = 'fortran'
  self.ELIXIR = 'elixir'
  self.OBJECTIVE_C = 'objective-c'
  self.RACKET = 'racket'
  self.SCHEME = 'scheme'
  self.ACTIONSCRIPT = 'actionscript'
  self.OBERON_PLUS = 'oberon+'
  self.JULIA = 'julia'
  self.GRAIN = 'grain'
  self.CPLUSPLUS = 'cplusplus'
  self.GOLANG = 'golang'
  self.CSHARP_ALIAS = 'csharp'
  self.C23 = 'c23'
  self.PASCAL = 'pascal'
  self.OBJECT_PASCAL_ALIAS = 'object pascal'
  self.OBJC = 'objc'
  self.OBJECTIVE_C_ALIAS = 'objectivec'
  self.ASSEMBLY = 'assembly'
  self.COMMON_LISP = 'common lisp'
  self.OBERON = 'oberon'
  self.OBERON_PLUS_ALIAS = 'oberonplus'
  self.KT_SHORT_NAME = 'Kt'
  self.TS_SHORT_NAME = 'Ts'
  self.JS_SHORT_NAME = 'Js'
  self.CPP_SHORT_NAME = 'Cpp'
  self.PY_SHORT_NAME = 'Py'
  self.GO_SHORT_NAME = 'Go'
  self.CS_SHORT_NAME = 'Cs'
  self.ADA_SHORT_NAME = 'Ada'
  self.RUST_SHORT_NAME = 'Rust'
  self.LUA_SHORT_NAME = 'Lua'
  self.C_SHORT_NAME = 'C'
  self.ZIG_SHORT_NAME = 'Zig'
  self.RB_SHORT_NAME = 'Rb'
  self.PL_SHORT_NAME = 'Pl'
  self.PAS_SHORT_NAME = 'Pas'
  self.ML_SHORT_NAME = 'Ml'
  self.HS_SHORT_NAME = 'Hs'
  self.HX_SHORT_NAME = 'Hx'
  self.ERL_SHORT_NAME = 'Erl'
  self.CBL_SHORT_NAME = 'Cbl'
  self.F90_SHORT_NAME = 'F90'
  self.DART_SHORT_NAME = 'Dart'
  self.EX_SHORT_NAME = 'Ex'
  self.OBJC_SHORT_NAME = 'ObjC'
  self.SWIFT_SHORT_NAME = 'Swift'
  self.ASM_SHORT_NAME = 'Asm'
  self.NIM_SHORT_NAME = 'Nim'
  self.VALA_SHORT_NAME = 'Vala'
  self.LISP_SHORT_NAME = 'Lisp'
  self.RKT_SHORT_NAME = 'Rkt'
  self.SCM_SHORT_NAME = 'Scm'
  self.AS_SHORT_NAME = 'As'
  self.OBX_SHORT_NAME = 'Obx'
  self.SCALA_SHORT_NAME = 'Scala'
  self.GROOVY_SHORT_NAME = 'Groovy'
  self.JL_SHORT_NAME = 'Jl'
  self.TCL_SHORT_NAME = 'Tcl'
  self.WREN_SHORT_NAME = 'Wren'
  self.JANET_SHORT_NAME = 'Janet'
  self.GR_SHORT_NAME = 'Gr'
  self.ELM_SHORT_NAME = 'Elm'
  self.UNCRYPTED_EXTENSION = self.XML
  self.ENCRYPTED_EXTENSION = 'abd'
  return
CommonDataFileStrings._jinit = (self) ->
  CommonDataFileStrings._init_fields(self)
  return self
CommonDataFileStrings.new = ->
  return CommonDataFileStrings._jinit(setmetatable({}, CommonDataFileStrings))
CommonDataFileStrings.getInstance = ->
  return CommonDataFileStrings.instance_f
CommonDataFileStrings.instance_f = CommonDataFileStrings.new()
return CommonDataFileStrings

