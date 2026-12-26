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
ThemeValidation.__index = ThemeValidation
ThemeValidation.className = 'ThemeValidation'
ThemeValidation.javaClassName = 'org.allbinary.logic.visual.theme.ThemeValidation'
ThemeValidation.java_implements = ' ThemeInterface ValidationInterface DomNodeInterface CompositeTransformInfoInterface '
ThemeValidation.java_interfaces = ->
  return {ThemeInterface, ValidationInterface, DomNodeInterface, CompositeTransformInfoInterface}
ThemeValidation._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.transformInfoInterface_pThemeValidation == nil
    self.transformInfoInterface_pThemeValidation = nil
  if self.styleValidationInterface_pThemeValidation == nil
    self.styleValidationInterface_pThemeValidation = nil
  if self.themeName_pThemeValidation == nil
    self.themeName_pThemeValidation = nil
  if self.themePreviewImageName_pThemeValidation == nil
    self.themePreviewImageName_pThemeValidation = nil
  if self.webAppAbPath_pThemeValidation == nil
    self.webAppAbPath_pThemeValidation = nil
  if self.categoryAbPath_pThemeValidation == nil
    self.categoryAbPath_pThemeValidation = nil
  if self.fileAbPath_pThemeValidation == nil
    self.fileAbPath_pThemeValidation = nil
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
  self.transformInfoInterface_pThemeValidation = transformInfoInterface
  pathData = AbPathData.getInstance()
  pathUtil = PathUtil.getInstance()
  self.categoryAbPath_pThemeValidation = pathUtil\removeNameFromPath(categoryThemePath)
  self.themeName_pThemeValidation = pathData\getNameFromPath(categoryThemePath)
  self.styleValidationInterface_pThemeValidation = cssStyleValidation
  self\init()
  return self
ThemeValidation._new2_1 = (self, transformInfoInterface, hashMap) ->
  ThemeValidation._init_fields(self)
  self.transformInfoInterface_pThemeValidation = transformInfoInterface
  categoryThemeAbPath = AbPath.new(hashMap\get(ThemeData.getInstance().PATH), StringUtil.getInstance().EMPTY_STRING)
  pathData = AbPathData.getInstance()
  pathUtil = PathUtil.getInstance()
  self.categoryAbPath_pThemeValidation = pathUtil\removeNameFromPath(require('allbinary_java').to_string(categoryThemeAbPath))
  self.themeName_pThemeValidation = pathData\getNameFromPath(require('allbinary_java').to_string(categoryThemeAbPath))
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    stringBuffer = StringMaker.new()
    stringBuffer\append('CategoryThemePath: ')
    stringBuffer\append(require('allbinary_java').to_string(categoryThemeAbPath))
    stringBuffer\append(' & CategoryPath: ')
    stringBuffer\append(require('allbinary_java').to_string(self.categoryAbPath_pThemeValidation))
    stringBuffer\append(' & ThemeName: ')
    stringBuffer\append(self.themeName_pThemeValidation)
    self.logUtil\putF('Http Request Constructor', self, require('allbinary_java').to_string(stringBuffer))
  self\init()
  return self
ThemeValidation._new2_2 = (self, storeThemeCategoryInterface, node) ->
  ThemeValidation._init_fields(self)
  self.transformInfoInterface_pThemeValidation = storeThemeCategoryInterface\getTransformInfoInterface()
  self.categoryAbPath_pThemeValidation = storeThemeCategoryInterface\getPath()
  themeNameNode = DomSearchHelper.getNode(ThemeData.getInstance().NAME, node\getChildNodes())
  valueNode = DomSearchHelper.getNode(DomData.VALUE, themeNameNode\getChildNodes())
  self.themeName_pThemeValidation = DomNodeHelper.getTextNodeValue(valueNode)
  previewImageNameNode = DomSearchHelper.getNode(ThemeData.getInstance().PREVIEW_IMAGE_NAME, node\getChildNodes())
  previewImageNameValueNode = DomSearchHelper.getNode(DomData.VALUE, previewImageNameNode\getChildNodes())
  self.themePreviewImageName_pThemeValidation = DomNodeHelper.getTextNodeValue(previewImageNameValueNode)
  self.webAppAbPath_pThemeValidation = storeThemeCategoryInterface\getWebAppPath()
  self\init(storeThemeCategoryInterface)
  return self
ThemeValidation.init_j0 = =>
  categoryFactoryInterface = StoreThemeCategoryFactory.new(self\getTransformInfoInterface())
  categoryLoaderInterface = CategoryLoaderFactory.getInstance(categoryFactoryInterface)
  rootStoreThemeCategoryInterface = categoryFactoryInterface\getRootInstance()
  self\init(rootStoreThemeCategoryInterface)
  return
ThemeValidation.init_j1 = (storeThemeCategoryInterface) =>
  self.fileAbPath_pThemeValidation = AbPath.new(require('allbinary_java').to_string(require('allbinary_java').to_string(storeThemeCategoryInterface\getRootFilePath())) .. require('allbinary_java').to_string(require('allbinary_java').to_string(self.categoryAbPath_pThemeValidation)), StringUtil.getInstance().EMPTY_STRING)
  self.webAppAbPath_pThemeValidation = storeThemeCategoryInterface\getWebAppPath()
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
  return self.transformInfoInterface_pThemeValidation
ThemeValidation.getName = =>
  return self.themeName_pThemeValidation
ThemeValidation.getPreviewImageName = =>
  return self.themePreviewImageName_pThemeValidation
ThemeValidation.getPreviewImagePath = =>
  return require('allbinary_java').to_string(require('allbinary_java').to_string(self.webAppAbPath_pThemeValidation)) .. require('allbinary_java').to_string(require('allbinary_java').to_string(self.categoryAbPath_pThemeValidation))
ThemeValidation.getPath = =>
  return require('allbinary_java').to_string(self.categoryAbPath_pThemeValidation)
ThemeValidation.getCssStyleValidation = =>
  if rawequal(self.styleValidationInterface_pThemeValidation, nil)
    cssStyleFileAbPath = AbPath.new(require('allbinary_java').to_string(self.fileAbPath_pThemeValidation), require('allbinary_java').to_string(self.themeName_pThemeValidation) .. require('allbinary_java').to_string(AbPathData.getInstance().EXTENSION_SEP) .. require('allbinary_java').to_string(CategoryData.getInstance().UNCRYPTED_EXTENSION))
    cryptFileReader = CryptFileReader.new(CategoryData.getInstance().UNCRYPTED_EXTENSION, CategoryData.getInstance().ENCRYPTED_EXTENSION)
    document = DomDocumentHelper.create(cryptFileReader\get(cssStyleFileAbPath))
    self.styleValidationInterface_pThemeValidation = CssStyleValidation.new(document)
  return self.styleValidationInterface_pThemeValidation
ThemeValidation.isValid = =>
  jm_fn_3 = ->
    isValid = true
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.IS_VALID)
    if not (StringValidationUtil.getInstance()\isValidRequired(require('allbinary_java').to_string(self.categoryAbPath_pThemeValidation), AbSqlData.MINSTRING, AbSqlData.MAXSTRING))
      isValid = false
    if not (StringValidationUtil.getInstance()\isValidRequired(self.themeName_pThemeValidation, AbSqlData.MINSTRING, AbSqlData.MAXSTRING))
      isValid = false
    if not (self\getCssStyleValidation()\isValid())
      isValid = false
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF('End: ' .. require('allbinary_java').to_string(isValid), self, self.commonStrings.IS_VALID)
    do
      return '__jreturn', isValid
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
        self.logUtil\put('Failed to validate form', self, self.commonStrings.IS_VALID, e)
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
ThemeValidation.validationInfo = =>
  jm_fn_4 = ->
    stringBuffer = StringMaker.new()
    stringBuffer\append('Theme Validation Error')
    do
      return '__jreturn', require('allbinary_java').to_string(stringBuffer)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
        self.logUtil\put('Failed to generate validation error info', self, 'validationInfo()', e)
      return 'Error Validating Form'
  if not try_ok
    error(try_error, 0)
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

