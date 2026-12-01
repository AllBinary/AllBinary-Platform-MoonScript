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
Level = java_lazy('java.util.logging.Level')
Logger = java_lazy('java.util.logging.Logger')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Log = java_lazy('org.allbinary.logic.communication.log.Log')
LogFormatUtil = java_lazy('org.allbinary.logic.communication.log.LogFormatUtil')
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
  self.logger = Logger.getLogger(LogUtil.javaClassName)
  self.logFormatUtil = LogFormatUtil.getInstance()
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
  specialMessage = log\getSpecialMessage()
  anyType = log\getObject()
  functionName = log\getFunctionName()
  exception = log\getThrowable()
  self\put(specialMessage, anyType, functionName, exception)
  return
LogUtil.putF = (specialMessage, anyType, functionName) =>
  self\put(specialMessage, anyType, functionName, NullUtil.getInstance().NULL_OBJECT)
  return
LogUtil.putFS = (specialMessage, className, functionName) =>
  self\putS(specialMessage, className, functionName, NullUtil.getInstance().NULL_OBJECT)
  return
LogUtil.put = (specialMessage, anyType, functionName, exception) =>
  jm_fn_3 = ->
    className = CommonStrings.getInstance().EMPTY
    clazz = getmetatable(anyType)
    if not rawequal((clazz.javaClassName or clazz.className), nil)
      className = (clazz.javaClassName or clazz.className)
    message = self.logFormatUtil\getS(className, functionName, specialMessage)
    if not rawequal(exception, nil)
      self.logger\log(Level.SEVERE, message, exception)
    else
      self.logger\log(Level.INFO, message)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
  return
LogUtil.putS = (specialMessage, className, functionName, exception) =>
  jm_fn_4 = ->
    message = self.logFormatUtil\getS(className, functionName, specialMessage)
    if not rawequal(exception, nil)
      self.logger\log(Level.SEVERE, message, exception)
    else
      self.logger\log(Level.INFO, message)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
  return
LogUtil.instance_f = LogUtil.new()
return LogUtil

