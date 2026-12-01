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
-- package org.allbinary.business.category.properties
CategoryPropertiesInterface = {}
package.loaded['org.allbinary.business.category.properties.CategoryPropertiesInterface'] = CategoryPropertiesInterface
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
CategoryHierarchyInterface = java_lazy('org.allbinary.business.category.hierarchy.CategoryHierarchyInterface')
TableMappingInterface = require('org.allbinary.data.tables.TableMappingInterface')
ValidationInterface = require('org.allbinary.logic.control.validate.ValidationInterface')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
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
CategoryPropertiesInterface.__index = CategoryPropertiesInterface
CategoryPropertiesInterface.className = 'CategoryPropertiesInterface'
CategoryPropertiesInterface.javaClassName = 'org.allbinary.business.category.properties.CategoryPropertiesInterface'
setmetatable(CategoryPropertiesInterface, {__index: TableMappingInterface})
CategoryPropertiesInterface.java_interfaces = ->
  return {TableMappingInterface, ValidationInterface}
CategoryPropertiesInterface.setValue = (value) =>
  error('abstract method setValue')
  return
CategoryPropertiesInterface.getValue = =>
  error('abstract method getValue')
  return
CategoryPropertiesInterface.getWebAppPath = =>
  error('abstract method getWebAppPath')
  return
CategoryPropertiesInterface.getPath = (categoryHierarchyInterface) =>
  error('abstract method getPath')
  return
CategoryPropertiesInterface.getFileName = =>
  error('abstract method getFileName')
  return
CategoryPropertiesInterface.isRoot = =>
  error('abstract method isRoot')
  return
CategoryPropertiesInterface.isRealRoot = =>
  error('abstract method isRealRoot')
  return
return CategoryPropertiesInterface

