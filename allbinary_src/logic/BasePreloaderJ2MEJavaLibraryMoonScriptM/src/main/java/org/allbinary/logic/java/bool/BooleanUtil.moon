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
-- package org.allbinary.logic.java.bool
BooleanUtil = {}
package.loaded['org.allbinary.logic.java.bool.BooleanUtil'] = BooleanUtil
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
TsUtil = java_lazy('org.allbinary.TsUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
BooleanFactory = java_lazy('org.allbinary.logic.java.bool.BooleanFactory')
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
BooleanUtil.__index = BooleanUtil
BooleanUtil.className = 'BooleanUtil'
BooleanUtil.javaClassName = 'org.allbinary.logic.java.bool.BooleanUtil'
BooleanUtil._init_fields = =>
  self.tsUtil = TsUtil.getInstance()
  return
BooleanUtil.getInstance = ->
  return BooleanUtil.instance_f
BooleanUtil._jinit = (self) ->
  BooleanUtil._init_fields(self)
  return self
BooleanUtil.new = (...) ->
  self = setmetatable({}, BooleanUtil)
  BooleanUtil._jinit(self, ...)
  return self
BooleanUtil.getFromString = (booleanString) =>
  stringValidationUtil = StringValidationUtil.getInstance()
  booleanFactory = BooleanFactory.getInstance()
  if stringValidationUtil\isEmpty(booleanString)
    return false
  booleanStringLowerCase = string.lower(booleanString)
  if rawequal(self.tsUtil\compareTo(booleanStringLowerCase, booleanFactory.TRUE_STRING), 0)
    return true
  elseif rawequal(self.tsUtil\compareTo(booleanStringLowerCase, booleanFactory.FALSE_STRING), 0)
    return false
  else
    error(require('java.lang.Exception').new('Invalid booleanString - Must be true or false'), 0)
  return
BooleanUtil.isStringBoolean = (booleanString) =>
  booleanFactory = BooleanFactory.getInstance()
  booleanStringLowerCase = string.lower(booleanString)
  if rawequal(((booleanStringLowerCase < booleanFactory.TRUE_STRING and (-1)) or (booleanStringLowerCase > booleanFactory.TRUE_STRING and 1) or 0), 0) or rawequal(((booleanStringLowerCase < booleanFactory.FALSE_STRING and (-1)) or (booleanStringLowerCase > booleanFactory.FALSE_STRING and 1) or 0), 0)
    return true
  return false
BooleanUtil.toStringFromBooleanArray = (booleanArray) =>
  stringMaker = StringMaker.new()
  size = (booleanArray.n or (#booleanArray))
  for index = 0, size - 1
    stringMaker\appendboolean(booleanArray[index + 1])
  return tostring(stringMaker)
BooleanUtil.instance_f = BooleanUtil.new()
return BooleanUtil

