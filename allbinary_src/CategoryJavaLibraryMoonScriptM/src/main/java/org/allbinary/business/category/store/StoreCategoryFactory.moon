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
-- package org.allbinary.business.category.store
StoreCategoryFactory = {}
package.loaded['org.allbinary.business.category.store.StoreCategoryFactory'] = StoreCategoryFactory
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
Category = java_lazy('org.allbinary.business.category.Category')
CategoryAbstractFactory = require('org.allbinary.business.category.CategoryAbstractFactory')
CategoryFactoryInterface = java_lazy('org.allbinary.business.category.CategoryFactoryInterface')
CategoryInterface = java_lazy('org.allbinary.business.category.CategoryInterface')
CategoryUtil = java_lazy('org.allbinary.business.category.CategoryUtil')
CategoryPropertiesFactoryInterface = java_lazy('org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface')
RootStoreCategoryPropertiesFactory = java_lazy('org.allbinary.business.category.properties.root.store.RootStoreCategoryPropertiesFactory')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
Node = java_lazy('org.w3c.dom.Node')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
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
local java_super_init
java_super_init = (base, self, ...) ->
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  typed = (self, ...) ->
    if test == nil or test(...)
      return override(self, ...)
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return override(self, ...)
    return inherited(self, ...)
  class_jm[mangled] = typed
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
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
StoreCategoryFactory.__index = StoreCategoryFactory
StoreCategoryFactory.className = 'StoreCategoryFactory'
StoreCategoryFactory.javaClassName = 'org.allbinary.business.category.store.StoreCategoryFactory'
setmetatable(StoreCategoryFactory, {__index: CategoryAbstractFactory})
StoreCategoryFactory.java_implements = ' CategoryFactoryInterface '
StoreCategoryFactory.java_interfaces = ->
  return {CategoryFactoryInterface}
StoreCategoryFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.transformInfoInterface == nil
    self.transformInfoInterface = nil
  return
StoreCategoryFactory._jinit = (self, transformInfoInterface) ->
  java_super_init(CategoryAbstractFactory, self)
  StoreCategoryFactory._init_fields(self)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().CATEGORY)
    self.logUtil\putF(self.commonStrings.START, self, 'StoreCategoryFactory(TransformInfoInterface transformInfoInterface)')
  self.transformInfoInterface = transformInfoInterface
  return self
StoreCategoryFactory.new = (...) ->
  self = setmetatable({}, StoreCategoryFactory)
  StoreCategoryFactory._jinit(self, ...)
  return self
StoreCategoryFactory.getRootInstance_j0 = =>
  jm_fn_3 = ->
    categoryPropertiesFactoryInterface = RootStoreCategoryPropertiesFactory.new(self.transformInfoInterface)
    do
      return '__jreturn', Category.new(categoryPropertiesFactoryInterface)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'getInstance(String, int)', e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
StoreCategoryFactory.getRootInstance_j1 = (categoryPath) =>
  jm_fn_4 = ->
    level = CategoryUtil.getPathLevel(categoryPath)
    categoryPropertiesFactoryInterface = RootStoreCategoryPropertiesFactory.new(self.transformInfoInterface, categoryPath)
    do
      return '__jreturn', Category.new(categoryPropertiesFactoryInterface, level)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'getInstance(String, int)', e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
StoreCategoryFactory.getRootInstance = (...) =>
  count = select('#', ...)
  if count == 0
    return self\getRootInstance_j0(...)
  if count == 1
    return self\getRootInstance_j1(...)
  parent = getmetatable(StoreCategoryFactory).__index
  if parent.getRootInstance
    return parent.getRootInstance(self, ...)
  error('No method getRootInstance takes ' .. count .. ' arguments')
  return
StoreCategoryFactory.getRootInstance__jdispatcher = StoreCategoryFactory.getRootInstance
StoreCategoryFactory.getRootInstanceFromNode = (node) =>
  jm_fn_5 = ->
    categoryPropertiesFactoryInterface = RootStoreCategoryPropertiesFactory.new(self.transformInfoInterface, node)
    categoryPath = AbPath.new(CategoryUtil.getNameFromNode(node), StringUtil.getInstance().EMPTY_STRING)
    level = CategoryUtil.getPathLevel(categoryPath)
    do
      return '__jreturn', Category.new(categoryPropertiesFactoryInterface, level)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'getInstance(String, int)', e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Node'))
  java_overload(StoreCategoryFactory, 'getRootInstanceFromNode', 1, jm_fn_6)
return StoreCategoryFactory

