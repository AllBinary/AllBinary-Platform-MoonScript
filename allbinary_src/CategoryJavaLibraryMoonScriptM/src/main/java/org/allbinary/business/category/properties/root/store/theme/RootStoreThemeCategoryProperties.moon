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
RootStoreThemeCategoryProperties = {}
package.loaded['org.allbinary.business.category.properties.root.store.theme.RootStoreThemeCategoryProperties'] = RootStoreThemeCategoryProperties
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
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
RootStoreCategoryProperties = require('org.allbinary.business.category.properties.root.store.RootStoreCategoryProperties')
StoreFrontFactory = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontFactory')
StoreFrontInterface = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontInterface')
FREEBLISKET_PATH_GLOBALS = java_lazy('org.allbinary.globals.FREEBLISKET_PATH_GLOBALS')
URLGLOBALS = java_lazy('org.allbinary.globals.URLGLOBALS')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
TransformInfoHttpStoreInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoHttpStoreInterface')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
Node = java_lazy('org.w3c.dom.Node')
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
RootStoreThemeCategoryProperties.__index = RootStoreThemeCategoryProperties
RootStoreThemeCategoryProperties.className = 'RootStoreThemeCategoryProperties'
RootStoreThemeCategoryProperties.javaClassName = 'org.allbinary.business.category.properties.root.store.theme.RootStoreThemeCategoryProperties'
setmetatable(RootStoreThemeCategoryProperties, {__index: RootStoreCategoryProperties})
RootStoreThemeCategoryProperties._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 1
    return RootStoreThemeCategoryProperties._new1(self, ...)
  elseif count == 2
    return RootStoreThemeCategoryProperties._new2(self, ...)
  error('No constructor of RootStoreThemeCategoryProperties takes ' .. count .. ' arguments')
  return
RootStoreThemeCategoryProperties.new = (...) ->
  self = setmetatable({}, RootStoreThemeCategoryProperties)
  RootStoreThemeCategoryProperties._jinit(self, ...)
  return self
RootStoreThemeCategoryProperties._new2 = (self, ...) ->
  java_a1, java_a2 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'TransformInfoInterface')) and (java_a2 == nil or java_is(java_a2, 'AbPath'))
    return RootStoreThemeCategoryProperties._new2_1(self, ...)
  if true and (java_a1 == nil or java_is(java_a1, 'TransformInfoInterface')) and (java_a2 == nil or java_is(java_a2, 'Node'))
    return RootStoreThemeCategoryProperties._new2_2(self, ...)
  return RootStoreThemeCategoryProperties._new2_3(self, ...)
RootStoreThemeCategoryProperties._new1 = (self, transformInfoInterface) ->
  java_super_init(RootStoreCategoryProperties, self, transformInfoInterface)
  return self
RootStoreThemeCategoryProperties._new2_1 = (self, transformInfoInterface, abPath) ->
  java_super_init(RootStoreCategoryProperties, self, transformInfoInterface, abPath)
  return self
RootStoreThemeCategoryProperties._new2_2 = (self, transformInfoInterface, node) ->
  java_super_init(RootStoreCategoryProperties, self, transformInfoInterface, node)
  return self
RootStoreThemeCategoryProperties._new2_3 = (self, transformInfoInterface, categoryPropertiesHashMap) ->
  java_super_init(RootStoreCategoryProperties, self, transformInfoInterface, categoryPropertiesHashMap)
  return self
RootStoreThemeCategoryProperties.initPath = =>
  transformInfoHttpStoreInterface = self.transformInfoInterface
  storeFrontInterface = StoreFrontFactory.getInstance(transformInfoHttpStoreInterface\getStoreName())
  stringBuffer = StringMaker.new()
  stringBuffer\append(AbPathData.getInstance().SEPARATOR)
  stringBuffer\append(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH)
  stringBuffer\append(storeFrontInterface\getName())
  stringBuffer\append(AbPathData.getInstance().SEPARATOR)
  stringBuffer\append(FREEBLISKET_PATH_GLOBALS.getInstance().THEMEPATH)
  abPath = AbPath.new(tostring(stringBuffer), StringUtil.getInstance().EMPTY_STRING)
  httpServletRequest = transformInfoHttpStoreInterface\getPageContext()\getRequest()
  self.webAppAbPath = AbPath.new(require('allbinary_java').to_string(httpServletRequest\getContextPath()) .. require('allbinary_java').to_string(tostring(abPath)), StringUtil.getInstance().EMPTY_STRING)
  self\setRootFilePath(AbPath.new(require('allbinary_java').to_string(URLGLOBALS.getMainPath()) .. require('allbinary_java').to_string(tostring(abPath)), StringUtil.getInstance().EMPTY_STRING))
  return
java_overload(RootStoreThemeCategoryProperties, 'initPath', 0)
return RootStoreThemeCategoryProperties

