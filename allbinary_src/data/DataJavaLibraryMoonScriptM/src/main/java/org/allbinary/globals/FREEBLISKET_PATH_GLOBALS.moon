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
FREEBLISKET_PATH_GLOBALS = {}
package.loaded['org.allbinary.globals.FREEBLISKET_PATH_GLOBALS'] = FREEBLISKET_PATH_GLOBALS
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
PATH_GLOBALS = java_lazy('org.allbinary.globals.PATH_GLOBALS')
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
FREEBLISKET_PATH_GLOBALS.__index = FREEBLISKET_PATH_GLOBALS
FREEBLISKET_PATH_GLOBALS.className = 'FREEBLISKET_PATH_GLOBALS'
FREEBLISKET_PATH_GLOBALS.javaClassName = 'org.allbinary.globals.FREEBLISKET_PATH_GLOBALS'
FREEBLISKET_PATH_GLOBALS._init_fields = =>
  if self.INSTALLPATH == nil
    self.INSTALLPATH = nil
  if self.XSLPATH == nil
    self.XSLPATH = nil
  self.TEMPLATEPATH = 'template' .. require('allbinary_java').to_string(AbPathData.getInstance().SEPARATOR)
  self.STYLEPATH = require('allbinary_java').to_string(self.TEMPLATEPATH) .. 'style' .. require('allbinary_java').to_string(AbPathData.getInstance().SEPARATOR)
  self.THEMEPATH = require('allbinary_java').to_string(self.STYLEPATH) .. 'theme' .. require('allbinary_java').to_string(AbPathData.getInstance().SEPARATOR)
  self.DBINITPATH = require('allbinary_java').to_string(PATH_GLOBALS.getInstance().INIT_PATH) .. 'db' .. require('allbinary_java').to_string(AbPathData.getInstance().SEPARATOR)
  self.LINEDATAPATH = require('allbinary_java').to_string(PATH_GLOBALS.getInstance().INIT_PATH) .. 'lineData' .. require('allbinary_java').to_string(AbPathData.getInstance().SEPARATOR)
  if self.CONFIGURATIONPATH == nil
    self.CONFIGURATIONPATH = nil
  if self.USERCONFIGURATIONPATH == nil
    self.USERCONFIGURATIONPATH = nil
  if self.CONTEXTCONFIGURATIONPATH == nil
    self.CONTEXTCONFIGURATIONPATH = nil
  self.LICENSEERRORPAGE = 'LicensingError.jsp'
  self.ERRORPAGE = 'Error.jsp'
  return
FREEBLISKET_PATH_GLOBALS.getInstance = ->
  return FREEBLISKET_PATH_GLOBALS.instance_f
FREEBLISKET_PATH_GLOBALS._jinit = (self) ->
  FREEBLISKET_PATH_GLOBALS._init_fields(self)
  stringBuffer = StringMaker.new()
  stringBuffer\append('install')
  stringBuffer\append(AbPathData.getInstance().SEPARATOR)
  self.INSTALLPATH = require('allbinary_java').to_string(stringBuffer)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(PATH_GLOBALS.getInstance().INIT_PATH)
  stringBuffer\append('views')
  stringBuffer\append(AbPathData.getInstance().SEPARATOR)
  self.XSLPATH = require('allbinary_java').to_string(stringBuffer)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(self.XSLPATH)
  stringBuffer\append('configuration')
  stringBuffer\append(AbPathData.getInstance().SEPARATOR)
  self.CONFIGURATIONPATH = require('allbinary_java').to_string(stringBuffer)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(self.CONFIGURATIONPATH)
  stringBuffer\append('user')
  stringBuffer\append(AbPathData.getInstance().SEPARATOR)
  self.USERCONFIGURATIONPATH = require('allbinary_java').to_string(stringBuffer)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(self.CONFIGURATIONPATH)
  stringBuffer\append('context')
  stringBuffer\append(AbPathData.getInstance().SEPARATOR)
  self.CONTEXTCONFIGURATIONPATH = require('allbinary_java').to_string(stringBuffer)
  stringBuffer\delete(0, stringBuffer\length())
  return self
FREEBLISKET_PATH_GLOBALS.new = (...) ->
  self = setmetatable({}, FREEBLISKET_PATH_GLOBALS)
  FREEBLISKET_PATH_GLOBALS._jinit(self, ...)
  return self
FREEBLISKET_PATH_GLOBALS.instance_f = FREEBLISKET_PATH_GLOBALS.new()
return FREEBLISKET_PATH_GLOBALS

