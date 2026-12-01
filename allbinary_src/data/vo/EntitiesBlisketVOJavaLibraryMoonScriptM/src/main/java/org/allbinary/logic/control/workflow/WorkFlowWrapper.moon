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
-- package org.allbinary.logic.control.workflow
WorkFlowWrapper = {}
package.loaded['org.allbinary.logic.control.workflow.WorkFlowWrapper'] = WorkFlowWrapper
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
Method = java_lazy('java.lang.reflect.Method')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
WorkFlowInterface = require('org.allbinary.logic.control.workflow.WorkFlowInterface')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
WorkFlowWrapper.__index = WorkFlowWrapper
WorkFlowWrapper.className = 'WorkFlowWrapper'
WorkFlowWrapper.javaClassName = 'org.allbinary.logic.control.workflow.WorkFlowWrapper'
WorkFlowWrapper.java_implements = ' WorkFlowInterface '
WorkFlowWrapper.java_interfaces = ->
  return {WorkFlowInterface}
WorkFlowWrapper._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.anyType == nil
    self.anyType = nil
  return
WorkFlowWrapper._jinit = (self, anyType) ->
  WorkFlowWrapper._init_fields(self)
  self.anyType = anyType
  return self
WorkFlowWrapper.new = (...) ->
  self = setmetatable({}, WorkFlowWrapper)
  WorkFlowWrapper._jinit(self, ...)
  return self
WorkFlowWrapper.getWorkFlowObject = =>
  return self.anyType
WorkFlowWrapper.getName = =>
  jm_fn_4 = ->
    helperClass = getmetatable(self.anyType)
    method = helperClass\getMethod('getName', nil)
    result = method\invoke(self.anyType, nil)
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Reflection Exception'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'getName()', e)
    error(require('java.lang.Exception').new(error), 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
WorkFlowWrapper.getStoreName = =>
  jm_fn_5 = ->
    helperClass = getmetatable(self.anyType)
    method = helperClass\getMethod('getStoreName', nil)
    result = method\invoke(self.anyType, nil)
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Reflection Exception'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'getStoreName()', e)
    error(require('java.lang.Exception').new(error), 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
WorkFlowWrapper.process = =>
  jm_fn_6 = ->
    helperClass = getmetatable(self.anyType)
    method = helperClass\getMethod(self.commonStrings.PROCESS, nil)
    result = method\invoke(self.anyType, nil)
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Reflection Exception'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
    error(require('java.lang.Exception').new(error), 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
return WorkFlowWrapper

