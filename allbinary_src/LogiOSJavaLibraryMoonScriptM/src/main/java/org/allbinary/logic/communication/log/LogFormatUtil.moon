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
  jm_fn_1 = (_, key) ->
    return require(name)[key]
  jm_fn_2 = (_, key, value) ->
    require(name)[key] = value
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
local java_idiv
java_idiv = (a, b) ->
  q = a / b
  if q < 0
    return math.ceil(q)
  return math.floor(q)
local java_int
java_int = (value) ->
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value < 0
    return math.tointeger(math.ceil(value))
  return math.tointeger(math.floor(value))
LogFormatUtil.__index = LogFormatUtil
LogFormatUtil.className = 'LogFormatUtil'
LogFormatUtil.javaClassName = 'org.allbinary.logic.communication.log.LogFormatUtil'
LogFormatUtil._init_fields = =>
  self.timeStampUtil = TimeStampUtil.getInstance()
  self.commonSeps = CommonSeps.getInstance()
  self.NONE = 'None'
  self.LOG_ERROR = '\nLog-Error: '
  self.EMPTY = 'Empty'
  self.STACK_TRACE = '\nStack Trace: '
  self.TIME = 'Time: '
  self.CLASS_NAME = self.commonSeps.SPACE
  self.FUNCTION_CALL = CommonLabels.getInstance().COLON_SEP
  self.SPECIAL_MESSAGE = '> '
  self.stringUtil = StringUtil.getInstance()
  self.exceptionUtil = ExceptionUtil.getInstance()
  self.nullUtil = NullUtil.getInstance()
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
  stringBuffer\append(self.SPECIAL_MESSAGE)
  stringBuffer\append(specialMessage)
  stringBuffer\append(self.commonSeps.NEW_LINE)
  return tostring(stringBuffer)
LogFormatUtil.getS = (className, functionName, specialMessage) =>
  stringBuffer = self\getF(className, functionName)
  stringBuffer\append(self.SPECIAL_MESSAGE)
  stringBuffer\append(specialMessage)
  stringBuffer\append(self.commonSeps.NEW_LINE)
  return tostring(stringBuffer)
LogFormatUtil.getF = (className, functionName) =>
  if rawequal(functionName, nil)
    functionName = self.NONE
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.TIME)
  stringBuffer\append(self.timeStampUtil\getAsString())
  stringBuffer\append(self.CLASS_NAME)
  stringBuffer\append(className)
  stringBuffer\append(self.FUNCTION_CALL)
  stringBuffer\append(functionName)
  return stringBuffer
LogFormatUtil.getO = (exception) =>
  if not rawequal(exception, self.nullUtil.NULL_OBJECT)
    stringBuffer = StringMaker.new()
    stringBuffer\append(self.LOG_ERROR)
    exceptionAsString = tostring(exception)
    if not rawequal(exceptionAsString, nil)
      stringBuffer\append(exceptionAsString)
    else
      stringBuffer\append(self.EMPTY)
    stringBuffer\append(self.STACK_TRACE)
    if not rawequal(exception, self.nullUtil.NULL_OBJECT)
      stringBuffer\append(self.exceptionUtil\getStackTrace(exception))
    else
      stringBuffer\append(self.stringUtil.NULL_STRING)
    return tostring(stringBuffer)
  else
    return StringUtil.getInstance().EMPTY_STRING
  return
LogFormatUtil.instance_f = LogFormatUtil.new()
return LogFormatUtil

