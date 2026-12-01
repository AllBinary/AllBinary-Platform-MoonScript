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
-- package views.business.context
OverrideObjectConfigRootContextView = {}
package.loaded['views.business.context.OverrideObjectConfigRootContextView'] = OverrideObjectConfigRootContextView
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
XmlDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.XmlDocumentHelper')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
TransformFactory = java_lazy('org.allbinary.logic.visual.transform.TransformFactory')
TransformInterface = java_lazy('org.allbinary.logic.visual.transform.TransformInterface')
GeneratorTransformInfoData = java_lazy('org.allbinary.logic.visual.transform.info.GeneratorTransformInfoData')
RootTransformInfoData = java_lazy('org.allbinary.logic.visual.transform.info.RootTransformInfoData')
TransformInfoHttp = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoHttp')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
TransformInfoObjectConfigAndManipulatorFactory = java_lazy('org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactory')
TransformInfoObjectConfigInterface = java_lazy('org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface')
TransformTemplateInterface = java_lazy('org.allbinary.logic.visual.transform.template.TransformTemplateInterface')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
Document = java_lazy('org.w3c.dom.Document')
HttpStoreComponentView = require('views.business.context.modules.storefront.HttpStoreComponentView')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
OverrideObjectConfigRootContextView.__index = OverrideObjectConfigRootContextView
OverrideObjectConfigRootContextView.className = 'OverrideObjectConfigRootContextView'
OverrideObjectConfigRootContextView.javaClassName = 'views.business.context.OverrideObjectConfigRootContextView'
setmetatable(OverrideObjectConfigRootContextView, {__index: HttpStoreComponentView})
OverrideObjectConfigRootContextView._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
OverrideObjectConfigRootContextView._jinit = (self, transformInfoInterface) ->
  java_super_init(HttpStoreComponentView, self, transformInfoInterface)
  OverrideObjectConfigRootContextView._init_fields(self)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF(require('allbinary_java').to_string('View Name: ') .. require('allbinary_java').to_string(transformInfoInterface\getName()), self, 'OverrideObjectRootContextView()')
  return self
OverrideObjectConfigRootContextView.new = (...) ->
  self = setmetatable({}, OverrideObjectConfigRootContextView)
  OverrideObjectConfigRootContextView._jinit(self, ...)
  return self
OverrideObjectConfigRootContextView.view = =>
  jm_fn_4 = ->
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF(require('allbinary_java').to_string('View Name: ') .. require('allbinary_java').to_string(self\getTransformInfoInterface()\getName()), self, 'view()')
    rootTransformInfoInterface = TransformInfoHttp.new(self\getTransformInfoInterface())
    stringBuffer = StringMaker.new()
    stringBuffer\append(self\getTransformInfoInterface()\getStoreName())
    stringBuffer\append(CommonSeps.getInstance().SPACE)
    nameStart = tostring(stringBuffer)
    if self\getTransformInfoInterface()\getName()\indexOf(GeneratorTransformInfoData.NAME) > 0
      rootTransformInfoInterface\setName(require('allbinary_java').to_string(nameStart) .. require('allbinary_java').to_string(GeneratorTransformInfoData.NAME))
    elseif self\getTransformInfoInterface()\getName()\indexOf(RootTransformInfoData.NAME) > 0
      rootTransformInfoInterface\setName(require('allbinary_java').to_string(nameStart) .. require('allbinary_java').to_string(RootTransformInfoData.NAME))
    else
      error(require('java.lang.Exception').new('Override Currently Not Supported'), 0)
    overrideObjectConfigDocument = self\getTransformInfoInterface()\getObjectConfigInterface()\toXmlDoc()
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF(require('allbinary_java').to_string('Retrieved OverrideObjectConfig: ') .. require('allbinary_java').to_string(XmlDocumentHelper.toString(overrideObjectConfigDocument)), self, 'view()')
    transformFactory = TransformFactory.getInstance()
    rootComponentInterface = transformFactory\getInstance(self.abeClientInformation, rootTransformInfoInterface\getName(), rootTransformInfoInterface)
    transformTemplateInterface = rootComponentInterface
    componentInterface = transformFactory\getInstance(self.abeClientInformation, transformTemplateInterface\getName(), rootComponentInterface\getTransformInfoInterface())
    transformInfoObjectConfigInterface = TransformInfoObjectConfigAndManipulatorFactory.getInstance()\getInstance(self.abeClientInformation, componentInterface\getTransformInfoInterface(), overrideObjectConfigDocument)
    componentInterface\getTransformInfoInterface()\setObjectConfigInterface(transformInfoObjectConfigInterface)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF(require('allbinary_java').to_string('Set OverrideObjectConfig: ') .. require('allbinary_java').to_string(tostring(componentInterface\getTransformInfoInterface()\getObjectConfigInterface())), self, 'view()')
    do
      return '__jreturn', componentInterface\view()
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'view()', e)
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(OverrideObjectConfigRootContextView, 'view', 0)
return OverrideObjectConfigRootContextView

