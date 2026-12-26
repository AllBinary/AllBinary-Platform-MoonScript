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
-- package org.allbinary.logic.communication.log
Log = {}
package.loaded['org.allbinary.logic.communication.log.Log'] = Log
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
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogFormatUtil = java_lazy('org.allbinary.logic.communication.log.LogFormatUtil')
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
Log.__index = Log
Log.className = 'Log'
Log.javaClassName = 'org.allbinary.logic.communication.log.Log'
Log._init_fields = =>
  self.logFormatUtil_pLog = LogFormatUtil.getInstance()
  if self.specialMessage_pLog == nil
    self.specialMessage_pLog = nil
  if self.anyType_pLog == nil
    self.anyType_pLog = nil
  if self.functionName_pLog == nil
    self.functionName_pLog = nil
  if self.exception_pLog == nil
    self.exception_pLog = nil
  return
Log._jinit = (self, specialMessage, anyType, functionName, exception) ->
  Log._init_fields(self)
  self.specialMessage_pLog = specialMessage
  self.anyType_pLog = anyType
  self.functionName_pLog = functionName
  self.exception_pLog = exception
  return self
Log.new = (...) ->
  self = setmetatable({}, Log)
  Log._jinit(self, ...)
  return self
Log.getSpecialMessage = =>
  return self.specialMessage_pLog
Log.getObject = =>
  return self.anyType_pLog
Log.getFunctionName = =>
  return self.functionName_pLog
Log.getThrowable = =>
  return self.exception_pLog
Log.toString = =>
  className = CommonStrings.getInstance().EMPTY
  clazz = require('allbinary_java').get_class(self.anyType_pLog)
  if not rawequal((clazz.javaClassName or clazz.className), nil)
    className = (clazz.javaClassName or clazz.className)
  return self.logFormatUtil_pLog\get(className, self.functionName_pLog, self.specialMessage_pLog, self.exception_pLog)
Log.__tostring = (self) ->
  return self\toString()
return Log

