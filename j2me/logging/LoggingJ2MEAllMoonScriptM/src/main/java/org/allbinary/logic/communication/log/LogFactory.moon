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
LogFactory = {}
package.loaded['org.allbinary.logic.communication.log.LogFactory'] = LogFactory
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
Log = java_lazy('org.allbinary.logic.communication.log.Log')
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
LogFactory.__index = LogFactory
LogFactory.className = 'LogFactory'
LogFactory.javaClassName = 'org.allbinary.logic.communication.log.LogFactory'
LogFactory._jinit = (self) ->
  return self
LogFactory.new = ->
  return LogFactory._jinit(setmetatable({}, LogFactory))
LogFactory.getInstanceD = ->
  stringUtil = StringUtil.getInstance()
  nullUtil = NullUtil.getInstance()
  return Log.new(stringUtil.EMPTY_STRING, nullUtil.NULL_OBJECT, stringUtil.EMPTY_STRING, nullUtil.NULL_OBJECT)
LogFactory.getInstanceNoF = (specialMessage, anyType, exception) ->
  return Log.new(specialMessage, anyType, StringUtil.getInstance().EMPTY_STRING, exception)
LogFactory.getInstance = (specialMessage, anyType, functionName, exception) ->
  return Log.new(specialMessage, anyType, functionName, exception)
LogFactory.getInstanceF = (specialMessage, anyType, functionName) ->
  nullUtil = NullUtil.getInstance()
  return Log.new(specialMessage, anyType, functionName, nullUtil.NULL_OBJECT)
return LogFactory

