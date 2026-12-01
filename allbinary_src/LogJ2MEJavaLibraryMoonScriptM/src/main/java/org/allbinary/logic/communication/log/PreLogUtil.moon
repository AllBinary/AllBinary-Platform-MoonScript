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
PreLogUtil = {}
package.loaded['org.allbinary.logic.communication.log.PreLogUtil'] = PreLogUtil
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
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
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
PreLogUtil.__index = PreLogUtil
PreLogUtil.className = 'PreLogUtil'
PreLogUtil.javaClassName = 'org.allbinary.logic.communication.log.PreLogUtil'
PreLogUtil._jinit = (self) ->
  return self
PreLogUtil.new = (...) ->
  self = setmetatable({}, PreLogUtil)
  PreLogUtil._jinit(self, ...)
  return self
PreLogUtil.put = (specialMessage, anyType, functionName) ->
  PreLogUtil.putOE(specialMessage, anyType, functionName, NullUtil.getInstance().NULL_OBJECT)
  return
PreLogUtil.putOE = (specialMessage, anyType, functionName, exception) ->
  className = CommonStrings.getInstance().EMPTY
  if not rawequal((getmetatable(anyType).javaClassName or getmetatable(anyType).className), nil)
    className = tostring((getmetatable(anyType).javaClassName or getmetatable(anyType).className))
  message = LogFormatUtil.getInstance()\get(className, functionName, specialMessage, exception)
  io.write(tostring(PreLogUtil.LOG_SUCCESS))
  print(message)
  return
PreLogUtil.putS = (specialMessage, className, functionName) ->
  PreLogUtil.putSE(specialMessage, className, functionName, NullUtil.getInstance().NULL_OBJECT)
  return
PreLogUtil.putSE = (specialMessage, className, functionName, exception) ->
  message = LogFormatUtil.getInstance()\get(className, functionName, specialMessage, exception)
  io.write(tostring(PreLogUtil.LOG_SUCCESS))
  print(message)
  return
PreLogUtil.getClassName = (anyType) ->
  return (getmetatable(anyType).javaClassName or getmetatable(anyType).className)
PreLogUtil.LOG_SUCCESS = 'org.allbinary: '
return PreLogUtil

