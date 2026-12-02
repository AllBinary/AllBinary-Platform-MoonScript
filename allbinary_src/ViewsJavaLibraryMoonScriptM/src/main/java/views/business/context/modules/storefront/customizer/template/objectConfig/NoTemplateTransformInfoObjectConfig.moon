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
-- package views.business.context.modules.storefront.customizer.template.objectConfig
NoTemplateTransformInfoObjectConfig = {}
package.loaded['views.business.context.modules.storefront.customizer.template.objectConfig.NoTemplateTransformInfoObjectConfig'] = NoTemplateTransformInfoObjectConfig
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
StoreFrontData = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontData')
DomDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.DomDocumentHelper')
XmlDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.XmlDocumentHelper')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
Replace = java_lazy('org.allbinary.logic.string.regex.replace.Replace')
TransformInfoData = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoData')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
TransformInfoObjectConfig = require('org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfig')
TransformInfoObjectConfigData = java_lazy('org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData')
TransformTemplateCustomizerUtil = java_lazy('org.allbinary.logic.visual.transform.template.util.TransformTemplateCustomizerUtil')
Document = java_lazy('org.w3c.dom.Document')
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
NoTemplateTransformInfoObjectConfig.__index = NoTemplateTransformInfoObjectConfig
NoTemplateTransformInfoObjectConfig.className = 'NoTemplateTransformInfoObjectConfig'
NoTemplateTransformInfoObjectConfig.javaClassName = 'views.business.context.modules.storefront.customizer.template.objectConfig.NoTemplateTransformInfoObjectConfig'
setmetatable(NoTemplateTransformInfoObjectConfig, {__index: TransformInfoObjectConfig})
NoTemplateTransformInfoObjectConfig._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
NoTemplateTransformInfoObjectConfig._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 1
    return NoTemplateTransformInfoObjectConfig._new1(self, ...)
  elseif count == 2
    return NoTemplateTransformInfoObjectConfig._new2(self, ...)
  elseif count == 3
    return NoTemplateTransformInfoObjectConfig._new3(self, ...)
  error('No constructor of NoTemplateTransformInfoObjectConfig takes ' .. count .. ' arguments')
  return
NoTemplateTransformInfoObjectConfig.new = (...) ->
  self = setmetatable({}, NoTemplateTransformInfoObjectConfig)
  NoTemplateTransformInfoObjectConfig._jinit(self, ...)
  return self
NoTemplateTransformInfoObjectConfig._new1 = (self, transformInfoInterface) ->
  java_super_init(TransformInfoObjectConfig, self, transformInfoInterface)
  NoTemplateTransformInfoObjectConfig._init_fields(self)
  return self
NoTemplateTransformInfoObjectConfig._new2 = (self, transformInfoInterface, document) ->
  java_super_init(TransformInfoObjectConfig, self, transformInfoInterface, document)
  NoTemplateTransformInfoObjectConfig._init_fields(self)
  self\setDocument(self\generate(self\toXmlDoc()))
  return self
NoTemplateTransformInfoObjectConfig._new3 = (self, transformInfoInterface, name, type) ->
  java_super_init(TransformInfoObjectConfig, self, transformInfoInterface, name, type)
  NoTemplateTransformInfoObjectConfig._init_fields(self)
  self\setDocument(self\generate(self\toXmlDoc()))
  return self
NoTemplateTransformInfoObjectConfig.generate = (objectConfigDocument) =>
  docString = XmlDocumentHelper.toString(objectConfigDocument)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF(require('allbinary_java').to_string('Initial ObjectConfig: ') .. require('allbinary_java').to_string(docString), self, 'generate()')
  storeName = self\getTransformInfoInterface()\getStoreName()
  viewName = self\getTransformInfoInterface()\getName()
  hashMap = StdUtil.getInstance()\createHashMap()
  VARKEY = TransformInfoObjectConfigData.getInstance().VARKEY
  hashMap\put(require('allbinary_java').to_string(VARKEY) .. require('allbinary_java').to_string(StoreFrontData.getInstance().NAME), storeName)
  hashMap\put(require('allbinary_java').to_string(VARKEY) .. require('allbinary_java').to_string(TransformInfoData.getInstance().OWNER), viewName)
  pageName = TransformTemplateCustomizerUtil.getInstance()\getPageNameHack(self\getTransformInfoInterface()\getName(), self\getTransformInfoInterface()\getStoreName())
  hashMap\put(require('allbinary_java').to_string(VARKEY) .. require('allbinary_java').to_string(TransformInfoData.getInstance().PARTIAL), pageName)
  replace = Replace.new(hashMap)
  newObjectConfigDocument = DomDocumentHelper.create(replace\all(docString))
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF(require('allbinary_java').to_string('Final ObjectConfig: ') .. require('allbinary_java').to_string(XmlDocumentHelper.toString(newObjectConfigDocument)), self, 'generate()')
  return newObjectConfigDocument
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(NoTemplateTransformInfoObjectConfig, 'generate', 1, jm_fn_3)
return NoTemplateTransformInfoObjectConfig

