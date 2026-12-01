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
-- package org.allbinary.logic.visual.theme
ThemeValidation = {}
package.loaded['org.allbinary.logic.visual.theme.ThemeValidation'] = ThemeValidation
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
CategoryData = java_lazy('org.allbinary.business.category.CategoryData')
CategoryFactoryInterface = java_lazy('org.allbinary.business.category.CategoryFactoryInterface')
StoreThemeCategoryFactory = java_lazy('org.allbinary.business.category.store.theme.StoreThemeCategoryFactory')
StoreThemeCategoryInterface = java_lazy('org.allbinary.business.category.store.theme.StoreThemeCategoryInterface')
CategoryLoaderFactory = java_lazy('org.allbinary.data.tree.category.CategoryLoaderFactory')
CategoryLoaderInterface = java_lazy('org.allbinary.data.tree.category.CategoryLoaderInterface')
DomData = java_lazy('org.allbinary.data.tree.dom.DomData')
DomNodeHelper = java_lazy('org.allbinary.data.tree.dom.DomNodeHelper')
DomNodeInterface = java_lazy('org.allbinary.data.tree.dom.DomNodeInterface')
DomSearchHelper = java_lazy('org.allbinary.data.tree.dom.DomSearchHelper')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
DomDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.DomDocumentHelper')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbSqlData = java_lazy('org.allbinary.logic.communication.sql.AbSqlData')
CryptFileReader = java_lazy('org.allbinary.logic.control.crypt.file.CryptFileReader')
ValidationInterface = java_lazy('org.allbinary.logic.control.validate.ValidationInterface')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
PathUtil = java_lazy('org.allbinary.logic.io.path.PathUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
CompositeTransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.CompositeTransformInfoInterface')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
CssStyleValidation = java_lazy('org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail.CssStyleValidation')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
ThemeInterface = require('org.allbinary.logic.visual.theme.ThemeInterface')
ThemeData = java_lazy('org.allbinary.logic.visual.theme.ThemeData')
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
ThemeValidation.__index = ThemeValidation
ThemeValidation.className = 'ThemeValidation'
ThemeValidation.javaClassName = 'org.allbinary.logic.visual.theme.ThemeValidation'
ThemeValidation.java_implements = ' ThemeInterface ValidationInterface DomNodeInterface CompositeTransformInfoInterface '
ThemeValidation.java_interfaces = ->
  return {ThemeInterface, ValidationInterface, DomNodeInterface, CompositeTransformInfoInterface}
ThemeValidation._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.transformInfoInterface == nil
    self.transformInfoInterface = nil
  if self.styleValidationInterface == nil
    self.styleValidationInterface = nil
  if self.themeName == nil
    self.themeName = nil
  if self.themePreviewImageName == nil
    self.themePreviewImageName = nil
  if self.webAppAbPath == nil
    self.webAppAbPath = nil
  if self.categoryAbPath == nil
    self.categoryAbPath = nil
  if self.fileAbPath == nil
    self.fileAbPath = nil
  return
ThemeValidation._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 3
    return ThemeValidation._new3(self, ...)
  elseif count == 2
    return ThemeValidation._new2(self, ...)
  error('No constructor of ThemeValidation takes ' .. count .. ' arguments')
  return
ThemeValidation.new = (...) ->
  self = setmetatable({}, ThemeValidation)
  ThemeValidation._jinit(self, ...)
  return self
ThemeValidation._new2 = (self, ...) ->
  java_a1, java_a2 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'TransformInfoInterface')) and (java_a2 == nil or java_is(java_a2, 'HashMap'))
    return ThemeValidation._new2_1(self, ...)
  return ThemeValidation._new2_2(self, ...)
ThemeValidation._new3 = (self, transformInfoInterface, cssStyleValidation, categoryThemePath) ->
  ThemeValidation._init_fields(self)
  self.transformInfoInterface = transformInfoInterface
  pathData = AbPathData.getInstance()
  pathUtil = PathUtil.getInstance()
  self.categoryAbPath = pathUtil\removeNameFromPath(categoryThemePath)
  self.themeName = pathData\getNameFromPath(categoryThemePath)
  self.styleValidationInterface = cssStyleValidation
  self\init()
  return self
ThemeValidation._new2_1 = (self, transformInfoInterface, hashMap) ->
  ThemeValidation._init_fields(self)
  self.transformInfoInterface = transformInfoInterface
  categoryThemeAbPath = AbPath.new(hashMap\get(ThemeData.getInstance().PATH), StringUtil.getInstance().EMPTY_STRING)
  pathData = AbPathData.getInstance()
  pathUtil = PathUtil.getInstance()
  self.categoryAbPath = pathUtil\removeNameFromPath(tostring(categoryThemeAbPath))
  self.themeName = pathData\getNameFromPath(tostring(categoryThemeAbPath))
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    stringBuffer = StringMaker.new()
    stringBuffer\append('CategoryThemePath: ')
    stringBuffer\append(tostring(categoryThemeAbPath))
    stringBuffer\append(' & CategoryPath: ')
    stringBuffer\append(tostring(self.categoryAbPath))
    stringBuffer\append(' & ThemeName: ')
    stringBuffer\append(self.themeName)
    self.logUtil\putF('Http Request Constructor', self, tostring(stringBuffer))
  self\init()
  return self
ThemeValidation._new2_2 = (self, storeThemeCategoryInterface, node) ->
  ThemeValidation._init_fields(self)
  self.transformInfoInterface = storeThemeCategoryInterface\getTransformInfoInterface()
  self.categoryAbPath = storeThemeCategoryInterface\getPath()
  themeNameNode = DomSearchHelper.getNode(ThemeData.getInstance().NAME, node\getChildNodes())
  valueNode = DomSearchHelper.getNode(DomData.VALUE, themeNameNode\getChildNodes())
  self.themeName = DomNodeHelper.getTextNodeValue(valueNode)
  previewImageNameNode = DomSearchHelper.getNode(ThemeData.getInstance().PREVIEW_IMAGE_NAME, node\getChildNodes())
  previewImageNameValueNode = DomSearchHelper.getNode(DomData.VALUE, previewImageNameNode\getChildNodes())
  self.themePreviewImageName = DomNodeHelper.getTextNodeValue(previewImageNameValueNode)
  self.webAppAbPath = storeThemeCategoryInterface\getWebAppPath()
  self\init(storeThemeCategoryInterface)
  return self
ThemeValidation.init_j0 = =>
  categoryFactoryInterface = StoreThemeCategoryFactory.new(self\getTransformInfoInterface())
  categoryLoaderInterface = CategoryLoaderFactory.getInstance(categoryFactoryInterface)
  rootStoreThemeCategoryInterface = categoryFactoryInterface\getRootInstance()
  self\init(rootStoreThemeCategoryInterface)
  return
ThemeValidation.init_j1 = (storeThemeCategoryInterface) =>
  self.fileAbPath = AbPath.new(require('allbinary_java').to_string(tostring(storeThemeCategoryInterface\getRootFilePath())) .. require('allbinary_java').to_string(tostring(self.categoryAbPath)), StringUtil.getInstance().EMPTY_STRING)
  self.webAppAbPath = storeThemeCategoryInterface\getWebAppPath()
  return
ThemeValidation.init = (...) =>
  count = select('#', ...)
  if count == 0
    return self\init_j0(...)
  if count == 1
    return self\init_j1(...)
  error('No method init takes ' .. count .. ' arguments')
  return
ThemeValidation.init__jdispatcher = ThemeValidation.init
ThemeValidation.getTransformInfoInterface = =>
  return self.transformInfoInterface
ThemeValidation.getName = =>
  return self.themeName
ThemeValidation.getPreviewImageName = =>
  return self.themePreviewImageName
ThemeValidation.getPreviewImagePath = =>
  return require('allbinary_java').to_string(tostring(self.webAppAbPath)) .. require('allbinary_java').to_string(tostring(self.categoryAbPath))
ThemeValidation.getPath = =>
  return tostring(self.categoryAbPath)
ThemeValidation.getCssStyleValidation = =>
  if rawequal(self.styleValidationInterface, nil)
    cssStyleFileAbPath = AbPath.new(tostring(self.fileAbPath), require('allbinary_java').to_string(require('allbinary_java').to_string(self.themeName) .. require('allbinary_java').to_string(AbPathData.getInstance().EXTENSION_SEP)) .. require('allbinary_java').to_string(CategoryData.getInstance().UNCRYPTED_EXTENSION))
    cryptFileReader = CryptFileReader.new(CategoryData.getInstance().UNCRYPTED_EXTENSION, CategoryData.getInstance().ENCRYPTED_EXTENSION)
    document = DomDocumentHelper.create(cryptFileReader\get(cssStyleFileAbPath))
    self.styleValidationInterface = CssStyleValidation.new(document)
  return self.styleValidationInterface
ThemeValidation.isValid = =>
  jm_fn_3 = ->
    isValid = true
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.IS_VALID)
    if not (StringValidationUtil.getInstance()\isValidRequired(tostring(self.categoryAbPath), AbSqlData.MINSTRING, AbSqlData.MAXSTRING))
      isValid = false
    if not (StringValidationUtil.getInstance()\isValidRequired(self.themeName, AbSqlData.MINSTRING, AbSqlData.MAXSTRING))
      isValid = false
    if not (self\getCssStyleValidation()\isValid())
      isValid = false
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF(require('allbinary_java').to_string('End: ') .. require('allbinary_java').to_string(isValid), self, self.commonStrings.IS_VALID)
    do
      return '__jreturn', isValid
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put('Failed to validate form', self, self.commonStrings.IS_VALID, e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
ThemeValidation.validationInfo = =>
  jm_fn_4 = ->
    stringBuffer = StringMaker.new()
    stringBuffer\append('Theme Validation Error')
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
    return 'Error Validating Form'
  if try_ok and try_error == '__jreturn'
    return try_value
  return
ThemeValidation.toValidationInfoDoc = =>
  return nil
ThemeValidation.toValidationInfoNode = (document) =>
  return nil
ThemeValidation.getKey = =>
  return self\getName()
ThemeValidation.toVector = =>
  vector = BasicArrayListD.new()
  vector\add(self\getName())
  vector\add(self\getPath())
  vector\add(self\getPreviewImageName())
  vector\add(self\getPreviewImagePath())
  return vector
ThemeValidation.toHashMap = =>
  themeData = ThemeData.getInstance()
  hashMap = StdUtil.getInstance()\createHashMap()
  hashMap\put(themeData.NAME, self\getName())
  hashMap\put(themeData.PATH, self\getPath())
  hashMap\put(themeData.PREVIEW_IMAGE_NAME, self\getPreviewImageName())
  hashMap\put(themeData.PREVIEW_IMAGE_PATH, self\getPreviewImagePath())
  return hashMap
ThemeValidation.toXmlNode = (document) =>
  node = ModDomHelper.createNameValueNodes(document, ThemeData.getInstance().NAME, self\toHashMap())
  domNodeInterface = self\getCssStyleValidation()
  node\appendChild(domNodeInterface\toXmlNode(document))
  return node
return ThemeValidation

