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
-- package org.allbinary.logic.visual.transform.info
TransformInfoHttpStore = {}
package.loaded['org.allbinary.logic.visual.transform.info.TransformInfoHttpStore'] = TransformInfoHttpStore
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
PageContext = java_lazy('javax.servlet.jsp.PageContext')
StoreFrontData = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontData')
StoreFrontInterface = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontInterface')
FREEBLISKET_PATH_GLOBALS = java_lazy('org.allbinary.globals.FREEBLISKET_PATH_GLOBALS')
URLGLOBALS = java_lazy('org.allbinary.globals.URLGLOBALS')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
TransformInfoHttp = require('org.allbinary.logic.visual.transform.info.TransformInfoHttp')
TransformInfoHttpStoreInterface = require('org.allbinary.logic.visual.transform.info.TransformInfoHttpStoreInterface')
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
TransformInfoHttpStore.__index = TransformInfoHttpStore
TransformInfoHttpStore.className = 'TransformInfoHttpStore'
TransformInfoHttpStore.javaClassName = 'org.allbinary.logic.visual.transform.info.TransformInfoHttpStore'
setmetatable(TransformInfoHttpStore, {__index: TransformInfoHttp})
TransformInfoHttpStore.java_implements = ' TransformInfoHttpStoreInterface '
TransformInfoHttpStore.java_interfaces = ->
  return {TransformInfoHttpStoreInterface}
TransformInfoHttpStore._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
TransformInfoHttpStore._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 2
    return TransformInfoHttpStore._new2(self, ...)
  elseif count == 3
    return TransformInfoHttpStore._new3(self, ...)
  error('No constructor of TransformInfoHttpStore takes ' .. count .. ' arguments')
  return
TransformInfoHttpStore.new = (...) ->
  self = setmetatable({}, TransformInfoHttpStore)
  TransformInfoHttpStore._jinit(self, ...)
  return self
TransformInfoHttpStore._new3 = (self, ...) ->
  java_a1, java_a2, java_a3 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'HashMap')) and (java_a2 == nil or java_is(java_a2, 'HashMap')) and (java_a3 == nil or java_is(java_a3, 'PageContext'))
    return TransformInfoHttpStore._new3_1(self, ...)
  return TransformInfoHttpStore._new3_2(self, ...)
TransformInfoHttpStore._new2 = (self, propertiesHashMap, pageContext) ->
  java_super_init(TransformInfoHttp, self, propertiesHashMap, pageContext, true)
  TransformInfoHttpStore._init_fields(self)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF(require('allbinary_java').to_string('Properties HashMap: ') .. require('allbinary_java').to_string(tostring(propertiesHashMap)), self, self.commonStrings.CONSTRUCTOR)
  return self
TransformInfoHttpStore._new3_1 = (self, databaseHashMap, propertiesHashMap, pageContext) ->
  java_super_init(TransformInfoHttp, self, databaseHashMap, propertiesHashMap, pageContext)
  TransformInfoHttpStore._init_fields(self)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    stringBuffer = StringMaker.new()
    stringBuffer\append('Database HashMap: ')
    stringBuffer\append(tostring(databaseHashMap))
    stringBuffer\append('\nProperties HashMap: ')
    stringBuffer\append(tostring(propertiesHashMap))
    self.logUtil\putF(tostring(stringBuffer), self, 'Constructor(HashMap, HashMap , PageContext)')
  self\setStoreName(databaseHashMap\get(StoreFrontData.getInstance().NAME))
  return self
TransformInfoHttpStore._new3_2 = (self, storeFrontInterface, propertiesHashMap, pageContext) ->
  java_super_init(TransformInfoHttp, self, propertiesHashMap, pageContext)
  TransformInfoHttpStore._init_fields(self)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF(require('allbinary_java').to_string('Properties HashMap: ') .. require('allbinary_java').to_string(tostring(propertiesHashMap)), self, self.commonStrings.CONSTRUCTOR)
  self\setStoreName(storeFrontInterface\getName())
  return self
TransformInfoHttpStore.getPath = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(URLGLOBALS.getMainPath())
  stringBuffer\append(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH)
  stringBuffer\append(self\getStoreName())
  stringBuffer\append(AbPathData.getInstance().SEPARATOR)
  return tostring(stringBuffer)
java_overload(TransformInfoHttpStore, 'getPath', 0)
TransformInfoHttpStore.getTemplateFilePath = =>
  return AbPath.new(self\getPath(), self\getTemplateFile())
java_overload(TransformInfoHttpStore, 'getTemplateFilePath', 0)
TransformInfoHttpStore.getObjectConfigFilePath = =>
  return AbPath.new(self\getPath(), self\getObjectConfigFile())
java_overload(TransformInfoHttpStore, 'getObjectConfigFilePath', 0)
TransformInfoHttpStore.getDataFilePath = =>
  return AbPath.new(self\getPath(), self\getDataFile())
java_overload(TransformInfoHttpStore, 'getDataFilePath', 0)
TransformInfoHttpStore.setStoreName = (value) =>
  java_super(TransformInfoHttp, 'setStoreName', 1)(self, value)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(TransformInfoHttpStore, 'setStoreName', 1, jm_fn_3)
TransformInfoHttpStore.getStoreName = =>
  return java_super(TransformInfoHttp, 'getStoreName', 0)(self)
java_overload(TransformInfoHttpStore, 'getStoreName', 0)
return TransformInfoHttpStore

