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
-- package views.business.context.modules.storefront.customizer.template
InsertCustomizerValidationView = {}
package.loaded['views.business.context.modules.storefront.customizer.template.InsertCustomizerValidationView'] = InsertCustomizerValidationView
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
TransformInfoEntityBuilder = java_lazy('org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder')
RequestParams = java_lazy('org.allbinary.logic.communication.http.request.RequestParams')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
ValidationComponentInterface = java_lazy('org.allbinary.logic.control.validate.ValidationComponentInterface')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
TransformFactory = java_lazy('org.allbinary.logic.visual.transform.TransformFactory')
TransformInterface = java_lazy('org.allbinary.logic.visual.transform.TransformInterface')
GeneratorTransformInfoData = java_lazy('org.allbinary.logic.visual.transform.info.GeneratorTransformInfoData')
TransformInfo = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfo')
TransformInfoData = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoData')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
TransformInfosData = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfosData')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
HttpStoreComponentView = require('views.business.context.modules.storefront.HttpStoreComponentView')
InsertTemplateCustomizerTransformInfoObjectConfig = java_lazy('views.business.context.modules.storefront.customizer.template.objectConfig.InsertTemplateCustomizerTransformInfoObjectConfig')
NoTemplateTransformInfoObjectConfig = java_lazy('views.business.context.modules.storefront.customizer.template.objectConfig.NoTemplateTransformInfoObjectConfig')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
ValidationOnlyTempUtil = java_lazy('views.ValidationOnlyTempUtil')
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
InsertCustomizerValidationView.__index = InsertCustomizerValidationView
InsertCustomizerValidationView.className = 'InsertCustomizerValidationView'
InsertCustomizerValidationView.javaClassName = 'views.business.context.modules.storefront.customizer.template.InsertCustomizerValidationView'
setmetatable(InsertCustomizerValidationView, {__index: HttpStoreComponentView})
InsertCustomizerValidationView.java_implements = ' ValidationComponentInterface '
InsertCustomizerValidationView.java_interfaces = ->
  return {ValidationComponentInterface}
InsertCustomizerValidationView._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.viewName == nil
    self.viewName = nil
  return
InsertCustomizerValidationView._jinit = (self, transformInfoInterface) ->
  java_super_init(HttpStoreComponentView, self, transformInfoInterface)
  InsertCustomizerValidationView._init_fields(self)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF(require('allbinary_java').to_string('View Name: ') .. require('allbinary_java').to_string(transformInfoInterface\getName()), self, self.commonStrings.CONSTRUCTOR)
  requestHashMap = RequestParams.new(self\getPageContext())\toHashMap()
  self.viewName = requestHashMap\get(TransformInfoData.getInstance().NAME)
  return self
InsertCustomizerValidationView.new = (...) ->
  self = setmetatable({}, InsertCustomizerValidationView)
  InsertCustomizerValidationView._jinit(self, ...)
  return self
InsertCustomizerValidationView.isValid = =>
  jm_fn_3 = ->
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF('Started Validation', self, self.commonStrings.IS_VALID)
    isValid = true
    if StringValidationUtil.getInstance()\isEmpty(self.viewName)
      isValid = false
    else
      objectConfig = NoTemplateTransformInfoObjectConfig.new(self\getTransformInfoInterface(), self\getTransformInfoInterface()\getObjectConfigInterface()\toXmlDoc())
      componentVector = objectConfig\getGroupTransforms()
      size = componentVector\size()
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
        stringBuffer = StringMaker.new()
        stringBuffer\append('Pointing ')
        stringBuffer\appendint(componentVector\size())
        stringBuffer\append(' Components')
        self.logUtil\putF(tostring(stringBuffer), self, self.commonStrings.IS_VALID)
      for index = 0, size - 1
        transformInfo = componentVector\get(index)
        transformInfoName = transformInfo\getName()
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
          self.logUtil\putF(require('allbinary_java').to_string('Setting Template Component with ViewName: ') .. require('allbinary_java').to_string(transformInfoName), self, self.commonStrings.IS_VALID)
        componentInterface = TransformFactory.getInstance()\getInstance(self.abeClientInformation, transformInfoName, self\getTransformInfoInterface())
        templateViewObjectConfig = InsertTemplateCustomizerTransformInfoObjectConfig.new(componentInterface\getTransformInfoInterface(), componentInterface\getTransformInfoInterface()\getObjectConfigInterface()\toXmlDoc())
        storeName = self\getTransformInfoInterface()\getStoreName()
        endIndex = ((string.find(self.viewName, storeName, 1, true) or 0) - 1) + (#storeName)
        storePrepend = string.sub(self.viewName, (0) + 1, endIndex)
        viewNamePostfix = string.sub(self.viewName, (endIndex) + 1, #self.viewName)
        newViewNameStringBuffer = StringMaker.new()
        newViewNameStringBuffer\append(storePrepend)
        commonSeps = CommonSeps.getInstance()
        transformInfosData = TransformInfosData.getInstance()
        if ((string.find(transformInfoName, transformInfosData.SMALL_PREVIEW, 1, true) or 0) - 1) >= 0
          newViewNameStringBuffer\append(commonSeps.SPACE)
          newViewNameStringBuffer\append(transformInfosData.SMALL_PREVIEW)
        elseif ((string.find(transformInfoName, transformInfosData.PREVIEW, 1, true) or 0) - 1) >= 0
          newViewNameStringBuffer\append(commonSeps.SPACE)
          newViewNameStringBuffer\append(transformInfosData.PREVIEW)
        newViewNameStringBuffer\append(commonSeps.SPACE)
        newViewNameStringBuffer\append(viewNamePostfix)
        if ((string.find(transformInfoName, GeneratorTransformInfoData.NAME, 1, true) or 0) - 1) >= 0
          newViewNameStringBuffer\append(commonSeps.SPACE)
          newViewNameStringBuffer\append(GeneratorTransformInfoData.NAME)
        newViewName = tostring(newViewNameStringBuffer)
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
          stringBuffer = StringMaker.new()
          stringBuffer\append('Template Component: ')
          stringBuffer\append(transformInfoName)
          stringBuffer\append('\n Now Pointing To View Name: ')
          stringBuffer\append(newViewName)
          self.logUtil\putF(tostring(stringBuffer), self, self.commonStrings.IS_VALID)
        templateViewObjectConfig\set(newViewName)
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
          stringBuffer = StringMaker.new()
          stringBuffer\append('Template Component: ')
          stringBuffer\append(transformInfoName)
          stringBuffer\append('\n with ObjectConfig: ')
          stringBuffer\append(tostring(templateViewObjectConfig))
          self.logUtil\putF(tostring(stringBuffer), self, self.commonStrings.IS_VALID)
        componentInterface\getTransformInfoInterface()\setObjectConfigInterface(templateViewObjectConfig)
        updatedTransformInfoHashMap = componentInterface\getTransformInfoInterface()\toHashMap()
        TransformInfoEntityBuilder.getInstance()\update(updatedTransformInfoHashMap)
    do
      return '__jreturn', isValid
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
      self.logUtil\put('Failed to validate', self, self.commonStrings.IS_VALID, e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(InsertCustomizerValidationView, 'isValid', 0)
InsertCustomizerValidationView.validationInfo = =>
  jm_fn_4 = ->
    stringBuffer = StringMaker.new()
    stringBuffer\append('Error: Template Name Is Empty.')
    do
      return '__jreturn', tostring(stringBuffer)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
      self.logUtil\put('Failed to generate validation error info', self, 'validationInfo()', e)
    return 'Error Getting Validation Info'
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(InsertCustomizerValidationView, 'validationInfo', 0)
InsertCustomizerValidationView.toValidationInfoDoc = =>
  return nil
java_overload(InsertCustomizerValidationView, 'toValidationInfoDoc', 0)
InsertCustomizerValidationView.toValidationInfoNode = (document) =>
  return nil
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(InsertCustomizerValidationView, 'toValidationInfoNode', 1, jm_fn_5)
InsertCustomizerValidationView.view = =>
  return ValidationOnlyTempUtil.getInstance()\view(self)
java_overload(InsertCustomizerValidationView, 'view', 0)
InsertCustomizerValidationView.getTransformInfoInterface = =>
  return java_super(HttpStoreComponentView, 'getTransformInfoInterface', 0)(self)
java_overload(InsertCustomizerValidationView, 'getTransformInfoInterface', 0)
return InsertCustomizerValidationView

