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
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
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
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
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
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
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
java_super_found = setmetatable({}, {__mode: 'k'})
local java_super
java_super = (class_jm, name, count) ->
  byName = java_super_found[class_jm]
  byCount = byName and byName[name]
  found = byCount and byCount[count]
  if found != nil
    return found
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method == nil
      method = rawget(current, name)
      if method != nil and method == rawget(current, name .. '__jdispatcher')
        method = nil
    if method != nil
      found = method
      break
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  if found == nil
    return class_jm[name]
  if byName == nil
    byName = {}
    java_super_found[class_jm] = byName
  if byCount == nil
    byCount = {}
    byName[name] = byCount
  byCount[count] = found
  return found
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
StoreThemeCategory.__index = StoreThemeCategory
StoreThemeCategory.className = 'StoreThemeCategory'
StoreThemeCategory.javaClassName = 'org.allbinary.business.category.store.theme.StoreThemeCategory'
setmetatable(StoreThemeCategory, {__index: Category})
StoreThemeCategory.java_implements = ' StoreThemeCategoryInterface '
StoreThemeCategory.java_interfaces = ->
  return {StoreThemeCategoryInterface}
StoreThemeCategory._init_fields = =>
  if self.transformInfoInterface_pStoreThemeCategory == nil
    self.transformInfoInterface_pStoreThemeCategory = nil
  if self.themeVector_pStoreThemeCategory == nil
    self.themeVector_pStoreThemeCategory = nil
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
  self.transformInfoInterface_pStoreThemeCategory = transformInfoInterface
  self.themeVector_pStoreThemeCategory = BasicArrayListD.new()
  return self
StoreThemeCategory._new4_1 = (self, transformInfoInterface, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface) ->
  java_super_init(Category, self, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface)
  StoreThemeCategory._init_fields(self)
  self.transformInfoInterface_pStoreThemeCategory = transformInfoInterface
  self.themeVector_pStoreThemeCategory = BasicArrayListD.new()
  return self
StoreThemeCategory._new4_2 = (self, transformInfoInterface, node, categoryPropertiesFactoryInterface, level) ->
  java_super_init(Category, self, categoryPropertiesFactoryInterface, level)
  StoreThemeCategory._init_fields(self)
  self.transformInfoInterface_pStoreThemeCategory = transformInfoInterface
  self.themeVector_pStoreThemeCategory = BasicArrayListD.new()
  self\addThemes(node)
  return self
StoreThemeCategory._new5 = (self, transformInfoInterface, node, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface) ->
  java_super_init(Category, self, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface)
  StoreThemeCategory._init_fields(self)
  self.transformInfoInterface_pStoreThemeCategory = transformInfoInterface
  self.themeVector_pStoreThemeCategory = BasicArrayListD.new()
  self\addThemes(node)
  return self
StoreThemeCategory.getTransformInfoInterface = =>
  return self.transformInfoInterface_pStoreThemeCategory
java_overload(StoreThemeCategory, 'getTransformInfoInterface', 0, nil, '')
StoreThemeCategory.addThemes = (node) =>
  themesNode = DomSearchHelper.getNode(ThemesData.getInstance().NAME, node\getChildNodes())
  nodeList = themesNode\getChildNodes()
  do
    index = 0
    while index < nodeList\getLength()
      themeNode = nodeList\item(index)
      if rawequal(((themeNode\getNodeName() < ThemeData.getInstance().NAME and (-1)) or (themeNode\getNodeName() > ThemeData.getInstance().NAME and 1) or 0), 0)
        self.themeVector_pStoreThemeCategory\add(ThemeValidation.new(self, themeNode))
      index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Node'))
  java_overload(StoreThemeCategory, 'addThemes', 1, jm_fn_3, 'ClassOrInterfaceType:Node')
StoreThemeCategory.addTheme = (themeValidation) =>
  self.themeVector_pStoreThemeCategory\add(themeValidation)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ThemeValidation'))
  java_overload(StoreThemeCategory, 'addTheme', 1, jm_fn_4, 'ClassOrInterfaceType:ThemeValidation')
StoreThemeCategory.getThemes = =>
  return self.themeVector_pStoreThemeCategory
java_overload(StoreThemeCategory, 'getThemes', 0, nil, '')
StoreThemeCategory.isValid = =>
  if not (java_super(Category, 'isValid', 0)(self))
    return false
  return true
java_overload(StoreThemeCategory, 'isValid', 0, nil, '')
StoreThemeCategory.toHashMap = =>
  categoryHashMap = java_super(Category, 'toHashMap', 0)(self)
  categoryHashMap\put(ThemesData.getInstance().NAME, self.themeVector_pStoreThemeCategory)
  return categoryHashMap
java_overload(StoreThemeCategory, 'toHashMap', 0, nil, '')
StoreThemeCategory.toVector = =>
  categoryVector = java_super(Category, 'toVector', 0)(self)
  return categoryVector
java_overload(StoreThemeCategory, 'toVector', 0, nil, '')
return StoreThemeCategory

