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
-- package org.allbinary.data.tables
TableDataFactory = {}
package.loaded['org.allbinary.data.tables.TableDataFactory'] = TableDataFactory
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
CommonPhoneStrings = java_lazy('org.allbinary.string.CommonPhoneStrings')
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
TableDataFactory.__index = TableDataFactory
TableDataFactory.className = 'TableDataFactory'
TableDataFactory.javaClassName = 'org.allbinary.data.tables.TableDataFactory'
TableDataFactory._init_fields = =>
  self.INTEGER_MAX_VALUE_STRING = tostring(require('java.lang.Integer').MAX_VALUE)
  self.ZERO_STRING = CommonPhoneStrings.getInstance().ZERO
  return
TableDataFactory._jinit = (self) ->
  TableDataFactory._init_fields(self)
  return self
TableDataFactory.new = ->
  return TableDataFactory._jinit(setmetatable({}, TableDataFactory))
TableDataFactory.getInstance = ->
  return TableDataFactory.instance_f
TableDataFactory.instance_f = TableDataFactory.new()
return TableDataFactory

