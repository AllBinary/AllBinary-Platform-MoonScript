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
LogFormatUtil = {}
package.loaded['org.allbinary.logic.communication.log.LogFormatUtil'] = LogFormatUtil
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
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
ExceptionUtil = java_lazy('org.allbinary.logic.java.exception.ExceptionUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
TimeStampUtil = java_lazy('org.allbinary.time.TimeStampUtil')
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
LogFormatUtil.__index = LogFormatUtil
LogFormatUtil.className = 'LogFormatUtil'
LogFormatUtil.javaClassName = 'org.allbinary.logic.communication.log.LogFormatUtil'
LogFormatUtil._init_fields = =>
  self.timeStampUtil_pLogFormatUtil = TimeStampUtil.getInstance()
  self.commonSeps_pLogFormatUtil = CommonSeps.getInstance()
  self.NONE_pLogFormatUtil = 'None'
  self.LOG_ERROR_pLogFormatUtil = '\nLog-Error: '
  self.EMPTY_pLogFormatUtil = 'Empty'
  self.STACK_TRACE_pLogFormatUtil = '\nStack Trace: '
  self.TIME_pLogFormatUtil = 'Time: '
  self.CLASS_NAME_pLogFormatUtil = self.commonSeps_pLogFormatUtil.SPACE
  self.FUNCTION_CALL_pLogFormatUtil = CommonLabels.getInstance().COLON_SEP
  self.SPECIAL_MESSAGE_pLogFormatUtil = '> '
  self.stringUtil_pLogFormatUtil = StringUtil.getInstance()
  self.exceptionUtil_pLogFormatUtil = ExceptionUtil.getInstance()
  self.nullUtil_pLogFormatUtil = NullUtil.getInstance()
  return
LogFormatUtil.getInstance = ->
  return LogFormatUtil.instance_f
LogFormatUtil._jinit = (self) ->
  LogFormatUtil._init_fields(self)
  return self
LogFormatUtil.new = (...) ->
  self = setmetatable({}, LogFormatUtil)
  LogFormatUtil._jinit(self, ...)
  return self
LogFormatUtil.get = (className, functionName, specialMessage, exception) =>
  stringBuffer = self\getF(className, functionName)
  stringBuffer\append(self\getO(exception))
  stringBuffer\append(self.SPECIAL_MESSAGE_pLogFormatUtil)
  stringBuffer\append(specialMessage)
  stringBuffer\append(self.commonSeps_pLogFormatUtil.NEW_LINE)
  return require('allbinary_java').to_string(stringBuffer)
LogFormatUtil.getS = (className, functionName, specialMessage) =>
  stringBuffer = self\getF(className, functionName)
  stringBuffer\append(self.SPECIAL_MESSAGE_pLogFormatUtil)
  stringBuffer\append(specialMessage)
  stringBuffer\append(self.commonSeps_pLogFormatUtil.NEW_LINE)
  return require('allbinary_java').to_string(stringBuffer)
LogFormatUtil.getF = (className, functionName) =>
  if rawequal(functionName, nil)
    functionName = self.NONE_pLogFormatUtil
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.TIME_pLogFormatUtil)
  stringBuffer\append(self.timeStampUtil_pLogFormatUtil\getAsString())
  stringBuffer\append(self.CLASS_NAME_pLogFormatUtil)
  stringBuffer\append(className)
  stringBuffer\append(self.FUNCTION_CALL_pLogFormatUtil)
  stringBuffer\append(functionName)
  return stringBuffer
LogFormatUtil.getO = (exception) =>
  if not rawequal(exception, self.nullUtil_pLogFormatUtil.NULL_OBJECT)
    stringBuffer = StringMaker.new()
    stringBuffer\append(self.LOG_ERROR_pLogFormatUtil)
    exceptionAsString = require('allbinary_java').to_string(exception)
    if not rawequal(exceptionAsString, nil)
      stringBuffer\append(exceptionAsString)
    else
      stringBuffer\append(self.EMPTY_pLogFormatUtil)
    stringBuffer\append(self.STACK_TRACE_pLogFormatUtil)
    if not rawequal(exception, self.nullUtil_pLogFormatUtil.NULL_OBJECT)
      stringBuffer\append(self.exceptionUtil_pLogFormatUtil\getStackTrace(exception))
    else
      stringBuffer\append(self.stringUtil_pLogFormatUtil.NULL_STRING)
    return require('allbinary_java').to_string(stringBuffer)
  else
    return StringUtil.getInstance().EMPTY_STRING
  return
LogFormatUtil.instance_f = LogFormatUtil.new()
return LogFormatUtil

