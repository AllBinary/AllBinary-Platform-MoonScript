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
-- package org.allbinary.business.category
CategoryInterface = {}
package.loaded['org.allbinary.business.category.CategoryInterface'] = CategoryInterface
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
CategoryHierarchyInterface = java_lazy('org.allbinary.business.category.hierarchy.CategoryHierarchyInterface')
CategoryPropertiesInterface = java_lazy('org.allbinary.business.category.properties.CategoryPropertiesInterface')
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
CategoryInterface.__index = CategoryInterface
CategoryInterface.className = 'CategoryInterface'
CategoryInterface.javaClassName = 'org.allbinary.business.category.CategoryInterface'
setmetatable(CategoryInterface, {__index: TableMappingInterface})
CategoryInterface.java_interfaces = ->
  return {TableMappingInterface, ValidationInterface}
CategoryInterface.getChildNodes = =>
  error('abstract method getChildNodes')
  return
CategoryInterface.addChildProperty = (categoryPropertiesInterface) =>
  error('abstract method addChildProperty')
  return
CategoryInterface.addChild = (categoryInterface) =>
  error('abstract method addChild')
  return
CategoryInterface.removeChild = (categoryInterface) =>
  error('abstract method removeChild')
  return
CategoryInterface.isLeaf = =>
  error('abstract method isLeaf')
  return
CategoryInterface.getProperties = =>
  error('abstract method getProperties')
  return
CategoryInterface.setProperties = (categoryPropertiesInterface) =>
  error('abstract method setProperties')
  return
CategoryInterface.getHierarchy = =>
  error('abstract method getHierarchy')
  return
CategoryInterface.setHierarchy = (categoryHierarchyInterface) =>
  error('abstract method setHierarchy')
  return
CategoryInterface.getPath = =>
  error('abstract method getPath')
  return
CategoryInterface.getFilePath = =>
  error('abstract method getFilePath')
  return
CategoryInterface.getWebAppPath = =>
  error('abstract method getWebAppPath')
  return
CategoryInterface.getRootFilePath = =>
  error('abstract method getRootFilePath')
  return
CategoryInterface.log = =>
  error('abstract method log')
  return
return CategoryInterface

