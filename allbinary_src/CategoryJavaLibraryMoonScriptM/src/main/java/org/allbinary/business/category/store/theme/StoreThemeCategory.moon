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
-- package org.allbinary.business.category.store.theme
StoreThemeCategory = {}
package.loaded['org.allbinary.business.category.store.theme.StoreThemeCategory'] = StoreThemeCategory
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
Category = require('org.allbinary.business.category.Category')
CategoryInterface = java_lazy('org.allbinary.business.category.CategoryInterface')
CategoryPropertiesFactoryInterface = java_lazy('org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface')
DomSearchHelper = java_lazy('org.allbinary.data.tree.dom.DomSearchHelper')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
ThemeData = java_lazy('org.allbinary.logic.visual.theme.ThemeData')
ThemeValidation = java_lazy('org.allbinary.logic.visual.theme.ThemeValidation')
ThemesData = java_lazy('org.allbinary.logic.visual.theme.ThemesData')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
Node = java_lazy('org.w3c.dom.Node')
NodeList = java_lazy('org.w3c.dom.NodeList')
StoreThemeCategoryInterface = require('org.allbinary.business.category.store.theme.StoreThemeCategoryInterface')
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
local java_super
java_super = (class_jm, name, count) ->
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method != nil
      return method
    method = rawget(current, name)
    if method != nil and method != rawget(current, name .. '__jdispatcher')
      return method
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  return class_jm[name]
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
StoreThemeCategory.__index = StoreThemeCategory
StoreThemeCategory.className = 'StoreThemeCategory'
StoreThemeCategory.javaClassName = 'org.allbinary.business.category.store.theme.StoreThemeCategory'
setmetatable(StoreThemeCategory, {__index: Category})
StoreThemeCategory.java_implements = ' StoreThemeCategoryInterface '
StoreThemeCategory.java_interfaces = ->
  return {StoreThemeCategoryInterface}
StoreThemeCategory._init_fields = =>
  if self.transformInfoInterface == nil
    self.transformInfoInterface = nil
  if self.themeVector == nil
    self.themeVector = nil
  return
StoreThemeCategory._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 3
    return StoreThemeCategory._new3(self, ...)
  elseif count == 4
    return StoreThemeCategory._new4(self, ...)
  elseif count == 5
    return StoreThemeCategory._new5(self, ...)
  error('No constructor of StoreThemeCategory takes ' .. count .. ' arguments')
  return
StoreThemeCategory.new = (...) ->
  self = setmetatable({}, StoreThemeCategory)
  StoreThemeCategory._jinit(self, ...)
  return self
StoreThemeCategory._new4 = (self, ...) ->
  java_a1, java_a2, java_a3, java_a4 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'TransformInfoInterface')) and (java_a2 == nil or java_is(java_a2, 'CategoryInterface')) and (java_a3 == nil or java_is(java_a3, 'CategoryInterface')) and (java_a4 == nil or java_is(java_a4, 'CategoryPropertiesFactoryInterface'))
    return StoreThemeCategory._new4_1(self, ...)
  return StoreThemeCategory._new4_2(self, ...)
StoreThemeCategory._new3 = (self, transformInfoInterface, categoryPropertiesFactoryInterface, level) ->
  java_super_init(Category, self, categoryPropertiesFactoryInterface, level)
  StoreThemeCategory._init_fields(self)
  self.transformInfoInterface = transformInfoInterface
  self.themeVector = BasicArrayListD.new()
  return self
StoreThemeCategory._new4_1 = (self, transformInfoInterface, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface) ->
  java_super_init(Category, self, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface)
  StoreThemeCategory._init_fields(self)
  self.transformInfoInterface = transformInfoInterface
  self.themeVector = BasicArrayListD.new()
  return self
StoreThemeCategory._new4_2 = (self, transformInfoInterface, node, categoryPropertiesFactoryInterface, level) ->
  java_super_init(Category, self, categoryPropertiesFactoryInterface, level)
  StoreThemeCategory._init_fields(self)
  self.transformInfoInterface = transformInfoInterface
  self.themeVector = BasicArrayListD.new()
  self\addThemes(node)
  return self
StoreThemeCategory._new5 = (self, transformInfoInterface, node, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface) ->
  java_super_init(Category, self, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface)
  StoreThemeCategory._init_fields(self)
  self.transformInfoInterface = transformInfoInterface
  self.themeVector = BasicArrayListD.new()
  self\addThemes(node)
  return self
StoreThemeCategory.getTransformInfoInterface = =>
  return self.transformInfoInterface
java_overload(StoreThemeCategory, 'getTransformInfoInterface', 0)
StoreThemeCategory.addThemes = (node) =>
  themesNode = DomSearchHelper.getNode(ThemesData.getInstance().NAME, node\getChildNodes())
  nodeList = themesNode\getChildNodes()
  for index = 0, nodeList\getLength() - 1
    themeNode = nodeList\item(index)
    if rawequal(themeNode\getNodeName()\compareTo(ThemeData.getInstance().NAME), 0)
      self.themeVector\add(ThemeValidation.new(self, themeNode))
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Node'))
  java_overload(StoreThemeCategory, 'addThemes', 1, jm_fn_3)
StoreThemeCategory.addTheme = (themeValidation) =>
  self.themeVector\add(themeValidation)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ThemeValidation'))
  java_overload(StoreThemeCategory, 'addTheme', 1, jm_fn_4)
StoreThemeCategory.getThemes = =>
  return self.themeVector
java_overload(StoreThemeCategory, 'getThemes', 0)
StoreThemeCategory.isValid = =>
  if not (java_super(Category, 'isValid', 0)(self))
    return false
  return true
java_overload(StoreThemeCategory, 'isValid', 0)
StoreThemeCategory.toHashMap = =>
  categoryHashMap = java_super(Category, 'toHashMap', 0)(self)
  categoryHashMap\put(ThemesData.getInstance().NAME, self.themeVector)
  return categoryHashMap
java_overload(StoreThemeCategory, 'toHashMap', 0)
StoreThemeCategory.toVector = =>
  categoryVector = java_super(Category, 'toVector', 0)(self)
  return categoryVector
java_overload(StoreThemeCategory, 'toVector', 0)
return StoreThemeCategory

