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
LogUtil = {}
package.loaded['org.allbinary.logic.communication.log.LogUtil'] = LogUtil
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
JsType = java_lazy('jsinterop.annotations.JsType')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
PlayN = java_lazy('playn.core.PlayN')
JsMethod = java_lazy('jsinterop.annotations.JsMethod')
JsConstructor = java_lazy('jsinterop.annotations.JsConstructor')
Log = java_lazy('org.allbinary.logic.communication.log.Log')
LogFormatUtil = java_lazy('org.allbinary.logic.communication.log.LogFormatUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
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
LogUtil.__index = LogUtil
LogUtil.className = 'LogUtil'
LogUtil.javaClassName = 'org.allbinary.logic.communication.log.LogUtil'
LogUtil._init_fields = =>
  self.logFormatUtil = LogFormatUtil.getInstance()
  self.LOG_SUCCESS = 'org.allbinary: '
  return
LogUtil.getInstance = ->
  return LogUtil.instance_f
LogUtil._jinit = (self) ->
  LogUtil._init_fields(self)
  return self
LogUtil.new = (...) ->
  self = setmetatable({}, LogUtil)
  LogUtil._jinit(self, ...)
  return self
LogUtil.putL = (log) =>
  if rawequal(log, nil)
    return
  specialMessage = log\getSpecialMessage()
  anyType = log\getObject()
  functionName = log\getFunctionName()
  exception = log\getThrowable()
  self\put(specialMessage, anyType, functionName, exception)
  return
LogUtil.putF = (specialMessage, anyType, functionName) =>
  className = PreLogUtil.getClassName(anyType)
  if rawequal(className, nil)
    className = CommonStrings.getInstance().EMPTY
  message = self.logFormatUtil\getS(className, functionName, specialMessage)
  playN = PlayN.getInstance()
  playN\log()\debug(require('allbinary_java').to_string(self.LOG_SUCCESS) .. require('allbinary_java').to_string(message))
  return
LogUtil.putFS = (specialMessage, className, functionName) =>
  message = self.logFormatUtil\getS(className, functionName, specialMessage)
  playN = PlayN.getInstance()
  playN\log()\debug(require('allbinary_java').to_string(self.LOG_SUCCESS) .. require('allbinary_java').to_string(message))
  return
LogUtil.put = (specialMessage, anyType, functionName, exception) =>
  className = PreLogUtil.getClassName(anyType)
  if rawequal(className, nil)
    className = CommonStrings.getInstance().EMPTY
  message = self.logFormatUtil\get(className, functionName, specialMessage, exception)
  playN = PlayN.getInstance()
  if not rawequal(exception, nil)
    playN\log()\error(require('allbinary_java').to_string(self.LOG_SUCCESS) .. require('allbinary_java').to_string(message), exception)
  else
    playN\log()\debug(require('allbinary_java').to_string(self.LOG_SUCCESS) .. require('allbinary_java').to_string(message))
  return
LogUtil.instance_f = LogUtil.new()
return LogUtil

