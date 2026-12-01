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
-- package org.allbinary.logic.control.validate
ValidatorBase = {}
package.loaded['org.allbinary.logic.control.validate.ValidatorBase'] = ValidatorBase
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
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
BooleanFactory = java_lazy('org.allbinary.logic.java.bool.BooleanFactory')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListUtil = java_lazy('org.allbinary.util.BasicArrayListUtil')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
ValidatorBaseInterface = require('org.allbinary.logic.control.validate.ValidatorBaseInterface')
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
ValidatorBase.__index = ValidatorBase
ValidatorBase.className = 'ValidatorBase'
ValidatorBase.javaClassName = 'org.allbinary.logic.control.validate.ValidatorBase'
ValidatorBase.java_implements = ' ValidatorBaseInterface '
ValidatorBase.java_interfaces = ->
  return {ValidatorBaseInterface}
ValidatorBase.getInstance = ->
  return ValidatorBase.instance_f
ValidatorBase._jinit = (self) ->
  return self
ValidatorBase.new = (...) ->
  self = setmetatable({}, ValidatorBase)
  ValidatorBase._jinit(self, ...)
  return self
ValidatorBase.isValid = =>
  return BooleanFactory.getInstance().TRUE
ValidatorBase.validationInfo = =>
  return StringUtil.getInstance().EMPTY_STRING
ValidatorBase.toHashtable = =>
  return StdUtil.getInstance().NULL_TABLE
ValidatorBase.toList = =>
  return BasicArrayListUtil.getInstance()\getImmutableInstance()
ValidatorBase.instance_f = ValidatorBase.new()
return ValidatorBase

