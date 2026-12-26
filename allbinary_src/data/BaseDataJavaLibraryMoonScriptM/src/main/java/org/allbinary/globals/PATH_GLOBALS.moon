-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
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
-- package org.allbinary.globals
PATH_GLOBALS = {}
package.loaded['org.allbinary.globals.PATH_GLOBALS'] = PATH_GLOBALS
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
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
PATH_GLOBALS.__index = PATH_GLOBALS
PATH_GLOBALS.className = 'PATH_GLOBALS'
PATH_GLOBALS.javaClassName = 'org.allbinary.globals.PATH_GLOBALS'
PATH_GLOBALS._init_fields = =>
  if self.DATA_PATH == nil
    self.DATA_PATH = nil
  if self.INIT_PATH == nil
    self.INIT_PATH = nil
  if self.VIEWS_PATH == nil
    self.VIEWS_PATH = nil
  if self.LOG_PATH == nil
    self.LOG_PATH = nil
  if self.BACKUP_PATH == nil
    self.BACKUP_PATH = nil
  return
PATH_GLOBALS.getInstance = ->
  return PATH_GLOBALS.instance_f
PATH_GLOBALS._jinit = (self) ->
  PATH_GLOBALS._init_fields(self)
  stringBuffer = StringMaker.new()
  abPathData = AbPathData.getInstance()
  stringBuffer\append('data')
  stringBuffer\append(abPathData.SEPARATOR)
  self.DATA_PATH = require('allbinary_java').to_string(stringBuffer)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(self.DATA_PATH)
  stringBuffer\append(CommonStrings.getInstance().INIT)
  stringBuffer\append(abPathData.SEPARATOR)
  self.INIT_PATH = require('allbinary_java').to_string(stringBuffer)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(self.DATA_PATH)
  stringBuffer\append('log')
  stringBuffer\append(abPathData.SEPARATOR)
  self.LOG_PATH = require('allbinary_java').to_string(stringBuffer)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(self.DATA_PATH)
  stringBuffer\append('backup')
  stringBuffer\append(abPathData.SEPARATOR)
  self.BACKUP_PATH = require('allbinary_java').to_string(stringBuffer)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(self.INIT_PATH)
  stringBuffer\append('views')
  stringBuffer\append(abPathData.SEPARATOR)
  self.VIEWS_PATH = require('allbinary_java').to_string(stringBuffer)
  return self
PATH_GLOBALS.new = (...) ->
  self = setmetatable({}, PATH_GLOBALS)
  PATH_GLOBALS._jinit(self, ...)
  return self
PATH_GLOBALS.instance_f = PATH_GLOBALS.new()
return PATH_GLOBALS

