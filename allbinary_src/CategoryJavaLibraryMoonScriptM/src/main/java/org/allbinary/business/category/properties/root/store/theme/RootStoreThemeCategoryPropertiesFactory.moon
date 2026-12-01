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
-- package org.allbinary.business.category.properties.root.store.theme
RootStoreThemeCategoryPropertiesFactory = {}
package.loaded['org.allbinary.business.category.properties.root.store.theme.RootStoreThemeCategoryPropertiesFactory'] = RootStoreThemeCategoryPropertiesFactory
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
CategoryPropertiesFactoryInterface = java_lazy('org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface')
CategoryPropertiesInterface = java_lazy('org.allbinary.business.category.properties.CategoryPropertiesInterface')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Node = java_lazy('org.w3c.dom.Node')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
RootStoreThemeCategoryProperties = java_lazy('org.allbinary.business.category.properties.root.store.theme.RootStoreThemeCategoryProperties')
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
RootStoreThemeCategoryPropertiesFactory.__index = RootStoreThemeCategoryPropertiesFactory
RootStoreThemeCategoryPropertiesFactory.className = 'RootStoreThemeCategoryPropertiesFactory'
RootStoreThemeCategoryPropertiesFactory.javaClassName = 'org.allbinary.business.category.properties.root.store.theme.RootStoreThemeCategoryPropertiesFactory'
RootStoreThemeCategoryPropertiesFactory.java_implements = ' CategoryPropertiesFactoryInterface '
RootStoreThemeCategoryPropertiesFactory.java_interfaces = ->
  return {CategoryPropertiesFactoryInterface}
RootStoreThemeCategoryPropertiesFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.categoryPropertiesInterface == nil
    self.categoryPropertiesInterface = nil
  return
RootStoreThemeCategoryPropertiesFactory._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 1
    return RootStoreThemeCategoryPropertiesFactory._new1(self, ...)
  elseif count == 2
    return RootStoreThemeCategoryPropertiesFactory._new2(self, ...)
  error('No constructor of RootStoreThemeCategoryPropertiesFactory takes ' .. count .. ' arguments')
  return
RootStoreThemeCategoryPropertiesFactory.new = (...) ->
  self = setmetatable({}, RootStoreThemeCategoryPropertiesFactory)
  RootStoreThemeCategoryPropertiesFactory._jinit(self, ...)
  return self
RootStoreThemeCategoryPropertiesFactory._new2 = (self, ...) ->
  java_a1, java_a2 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'TransformInfoInterface')) and (java_a2 == nil or java_is(java_a2, 'AbPath'))
    return RootStoreThemeCategoryPropertiesFactory._new2_1(self, ...)
  if true and (java_a1 == nil or java_is(java_a1, 'TransformInfoInterface')) and (java_a2 == nil or java_is(java_a2, 'Node'))
    return RootStoreThemeCategoryPropertiesFactory._new2_2(self, ...)
  return RootStoreThemeCategoryPropertiesFactory._new2_3(self, ...)
RootStoreThemeCategoryPropertiesFactory._new1 = (self, transformInfoInterface) ->
  RootStoreThemeCategoryPropertiesFactory._init_fields(self)
  self.categoryPropertiesInterface = RootStoreThemeCategoryProperties.new(transformInfoInterface)
  return self
RootStoreThemeCategoryPropertiesFactory._new2_1 = (self, transformInfoInterface, abPath) ->
  RootStoreThemeCategoryPropertiesFactory._init_fields(self)
  self.categoryPropertiesInterface = RootStoreThemeCategoryProperties.new(transformInfoInterface, abPath)
  return self
RootStoreThemeCategoryPropertiesFactory._new2_2 = (self, transformInfoInterface, node) ->
  RootStoreThemeCategoryPropertiesFactory._init_fields(self)
  self.categoryPropertiesInterface = RootStoreThemeCategoryProperties.new(transformInfoInterface, node)
  return self
RootStoreThemeCategoryPropertiesFactory._new2_3 = (self, transformInfoInterface, categoryPropertiesHashMap) ->
  RootStoreThemeCategoryPropertiesFactory._init_fields(self)
  self.categoryPropertiesInterface = RootStoreThemeCategoryProperties.new(transformInfoInterface, categoryPropertiesHashMap)
  return self
RootStoreThemeCategoryPropertiesFactory.getInstance = =>
  jm_fn_3 = ->
    do
      return '__jreturn', self.categoryPropertiesInterface
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR)
      self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.GET_INSTANCE, e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
return RootStoreThemeCategoryPropertiesFactory

