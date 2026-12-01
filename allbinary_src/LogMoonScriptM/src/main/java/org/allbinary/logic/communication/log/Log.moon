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
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
Log.__index = Log
Log.className = 'Log'
Log.javaClassName = 'org.allbinary.logic.communication.log.Log'
Log._init_fields = =>
  self.logFormatUtil = LogFormatUtil.getInstance()
  if self.specialMessage == nil
    self.specialMessage = nil
  if self.anyType == nil
    self.anyType = nil
  if self.functionName == nil
    self.functionName = nil
  if self.exception == nil
    self.exception = nil
  return
Log._jinit = (self, specialMessage, anyType, functionName, exception) ->
  Log._init_fields(self)
  self.specialMessage = specialMessage
  self.anyType = anyType
  self.functionName = functionName
  self.exception = exception
  return self
Log.new = (...) ->
  self = setmetatable({}, Log)
  Log._jinit(self, ...)
  return self
Log.getSpecialMessage = =>
  return self.specialMessage
Log.getObject = =>
  return self.anyType
Log.getFunctionName = =>
  return self.functionName
Log.getThrowable = =>
  return self.exception
Log.toString = =>
  className = CommonStrings.getInstance().EMPTY
  clazz = getmetatable(self.anyType)
  if not rawequal((clazz.javaClassName or clazz.className), nil)
    className = (clazz.javaClassName or clazz.className)
  return self.logFormatUtil\get(className, self.functionName, self.specialMessage, self.exception)
Log.__tostring = (self) ->
  return self\toString()
return Log

