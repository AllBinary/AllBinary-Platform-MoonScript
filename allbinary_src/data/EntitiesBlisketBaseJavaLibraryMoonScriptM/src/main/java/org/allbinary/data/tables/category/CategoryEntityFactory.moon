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
-- package org.allbinary.data.tables.category
CategoryEntityFactory = {}
package.loaded['org.allbinary.data.tables.category.CategoryEntityFactory'] = CategoryEntityFactory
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
CategoryEntity = java_lazy('org.allbinary.data.tables.category.CategoryEntity')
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
CategoryEntityFactory.__index = CategoryEntityFactory
CategoryEntityFactory.className = 'CategoryEntityFactory'
CategoryEntityFactory.javaClassName = 'org.allbinary.data.tables.category.CategoryEntityFactory'
CategoryEntityFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
CategoryEntityFactory.getInstance = ->
  return CategoryEntityFactory.instance_f
CategoryEntityFactory._jinit = (self) ->
  CategoryEntityFactory._init_fields(self)
  return self
CategoryEntityFactory.new = (...) ->
  self = setmetatable({}, CategoryEntityFactory)
  CategoryEntityFactory._jinit(self, ...)
  return self
CategoryEntityFactory.getCategoryEntityInstance = =>
  jm_fn_3 = ->
    do
      return '__jreturn', CategoryEntity.new()
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR)
      self.logUtil\put(commonStrings.EXCEPTION, self, 'getCategoryEntityInstance()', e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
CategoryEntityFactory.instance_f = CategoryEntityFactory.new()
return CategoryEntityFactory

