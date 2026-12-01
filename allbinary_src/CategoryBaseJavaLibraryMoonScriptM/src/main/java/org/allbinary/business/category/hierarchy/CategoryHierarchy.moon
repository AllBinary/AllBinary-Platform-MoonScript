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
-- package org.allbinary.business.category.hierarchy
CategoryHierarchy = {}
package.loaded['org.allbinary.business.category.hierarchy.CategoryHierarchy'] = CategoryHierarchy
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
HashMap = java_lazy('java.util.HashMap')
CategoryData = java_lazy('org.allbinary.business.category.CategoryData')
CategoryInterface = java_lazy('org.allbinary.business.category.CategoryInterface')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CategoryHierarchyInterface = require('org.allbinary.business.category.hierarchy.CategoryHierarchyInterface')
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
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
CategoryHierarchy.__index = CategoryHierarchy
CategoryHierarchy.className = 'CategoryHierarchy'
CategoryHierarchy.javaClassName = 'org.allbinary.business.category.hierarchy.CategoryHierarchy'
CategoryHierarchy.java_implements = ' CategoryHierarchyInterface '
CategoryHierarchy.java_interfaces = ->
  return {CategoryHierarchyInterface}
CategoryHierarchy._init_fields = =>
  if self.rootCategoryInterface == nil
    self.rootCategoryInterface = nil
  if self.parentCategoryInterface == nil
    self.parentCategoryInterface = nil
  if self.level == nil
    self.level = 0
  return
CategoryHierarchy._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 2
    return CategoryHierarchy._new2(self, ...)
  elseif count == 3
    return CategoryHierarchy._new3(self, ...)
  error('No constructor of CategoryHierarchy takes ' .. count .. ' arguments')
  return
CategoryHierarchy.new = (...) ->
  self = setmetatable({}, CategoryHierarchy)
  CategoryHierarchy._jinit(self, ...)
  return self
CategoryHierarchy._new3 = (self, ...) ->
  java_a1, java_a2, java_a3 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'CategoryInterface')) and (java_a2 == nil or java_is(java_a2, 'CategoryInterface')) and math.type(java_a3) == 'integer'
    return CategoryHierarchy._new3_1(self, ...)
  return CategoryHierarchy._new3_2(self, ...)
CategoryHierarchy._new2 = (self, rootCategoryInterface, parentCategoryInterface) ->
  CategoryHierarchy._init_fields(self)
  self.level = 0
  self\setRoot(rootCategoryInterface)
  self\setParent(parentCategoryInterface)
  return self
CategoryHierarchy._new3_1 = (self, rootCategoryInterface, parentCategoryInterface, level) ->
  CategoryHierarchy._init_fields(self)
  self.level = level
  self\setRoot(rootCategoryInterface)
  self\setParent(parentCategoryInterface)
  return self
CategoryHierarchy._new3_2 = (self, rootCategoryInterface, parentCategoryInterface, categoryPropertiesHashMap) ->
  CategoryHierarchy._init_fields(self)
  levelString = StringUtil.getInstance()\getNonNull(categoryPropertiesHashMap\get(CategoryData.getInstance().LEVEL))
  self.level = require('allbinary_java').number_value(tostring(levelString), 'intValue')
  self\setRoot(rootCategoryInterface)
  self\setParent(parentCategoryInterface)
  return self
CategoryHierarchy.getLevel = =>
  return self.level
CategoryHierarchy.getLevelString = =>
  return tostring(self.level)
CategoryHierarchy.setLevel = (level) =>
  self.level = level
  return
CategoryHierarchy.setParent = (categoryInterface) =>
  self.parentCategoryInterface = categoryInterface
  return
CategoryHierarchy.setRoot = (categoryInterface) =>
  self.rootCategoryInterface = categoryInterface
  return
CategoryHierarchy.getRoot = =>
  return self.rootCategoryInterface
CategoryHierarchy.getParent = =>
  return self.parentCategoryInterface
return CategoryHierarchy

