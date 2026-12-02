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
-- package views.business.context.modules.storefront.customizer.includes.style.theme
EditThemeValidationView = {}
package.loaded['views.business.context.modules.storefront.customizer.includes.style.theme.EditThemeValidationView'] = EditThemeValidationView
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
CategoryFactoryInterface = java_lazy('org.allbinary.business.category.CategoryFactoryInterface')
CategoryInterface = java_lazy('org.allbinary.business.category.CategoryInterface')
StoreThemeCategoryFactory = java_lazy('org.allbinary.business.category.store.theme.StoreThemeCategoryFactory')
StoreThemeCategoryInterface = java_lazy('org.allbinary.business.category.store.theme.StoreThemeCategoryInterface')
StoreThemeCategoryPathValidationView = java_lazy('org.allbinary.business.category.store.theme.StoreThemeCategoryPathValidationView')
CategoryLoaderFactory = java_lazy('org.allbinary.data.tree.category.CategoryLoaderFactory')
CategoryLoaderInterface = java_lazy('org.allbinary.data.tree.category.CategoryLoaderInterface')
DomNodeInterface = java_lazy('org.allbinary.data.tree.dom.DomNodeInterface')
DomDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.DomDocumentHelper')
XmlDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.XmlDocumentHelper')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
ValidationComponentInterface = java_lazy('org.allbinary.logic.control.validate.ValidationComponentInterface')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
ThemeCustomizerView = require('views.business.context.modules.storefront.customizer.includes.style.theme.ThemeCustomizerView')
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
EditThemeValidationView.__index = EditThemeValidationView
EditThemeValidationView.className = 'EditThemeValidationView'
EditThemeValidationView.javaClassName = 'views.business.context.modules.storefront.customizer.includes.style.theme.EditThemeValidationView'
setmetatable(EditThemeValidationView, {__index: ThemeCustomizerView})
EditThemeValidationView.java_implements = ' ValidationComponentInterface '
EditThemeValidationView.java_interfaces = ->
  return {ValidationComponentInterface}
EditThemeValidationView._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
EditThemeValidationView._jinit = (self, transformInfoInterface) ->
  java_super_init(ThemeCustomizerView, self, transformInfoInterface)
  EditThemeValidationView._init_fields(self)
  return self
EditThemeValidationView.new = (...) ->
  self = setmetatable({}, EditThemeValidationView)
  EditThemeValidationView._jinit(self, ...)
  return self
EditThemeValidationView.isValid = =>
  jm_fn_3 = ->
    isValid = true
    categoryFactoryInterface = StoreThemeCategoryFactory.new(self\getTransformInfoInterface())
    categoryLoaderInterface = CategoryLoaderFactory.getInstance(categoryFactoryInterface)
    rootStoreThemeCategoryInterface = categoryFactoryInterface\getRootInstance()
    storeThemeCategoryInterface = categoryLoaderInterface\getAll(rootStoreThemeCategoryInterface)
    self.validationInterface = StoreThemeCategoryPathValidationView.new(storeThemeCategoryInterface)
    isValid = self.validationInterface\isValid()
    domNodeInterface = self.validationInterface
    document = DomDocumentHelper.create()
    document\appendChild(domNodeInterface\toXmlNode(document))
    documentString = XmlDocumentHelper.toString(document)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
      self.logUtil\putF(require('allbinary_java').to_string('Setting Data: ') .. require('allbinary_java').to_string(documentString), self, self.commonStrings.CONSTRUCTOR)
    self\getTransformInfoInterface()\setData(documentString)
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
java_overload(EditThemeValidationView, 'isValid', 0)
EditThemeValidationView.validationInfo = =>
  jm_fn_4 = ->
    stringBuffer = StringMaker.new()
    stringBuffer\append(self.validationInterface\validationInfo())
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
java_overload(EditThemeValidationView, 'validationInfo', 0)
EditThemeValidationView.toValidationInfoDoc = =>
  return nil
java_overload(EditThemeValidationView, 'toValidationInfoDoc', 0)
EditThemeValidationView.toValidationInfoNode = (document) =>
  return nil
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(EditThemeValidationView, 'toValidationInfoNode', 1, jm_fn_5)
EditThemeValidationView.getTransformInfoInterface = =>
  return java_super(ThemeCustomizerView, 'getTransformInfoInterface', 0)(self)
java_overload(EditThemeValidationView, 'getTransformInfoInterface', 0)
return EditThemeValidationView

