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
-- package org.allbinary.business.category.properties.root.store
RootStoreCategoryProperties = {}
package.loaded['org.allbinary.business.category.properties.root.store.RootStoreCategoryProperties'] = RootStoreCategoryProperties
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
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
CategoryData = java_lazy('org.allbinary.business.category.CategoryData')
CategoryUtil = java_lazy('org.allbinary.business.category.CategoryUtil')
CategoryHierarchyInterface = java_lazy('org.allbinary.business.category.hierarchy.CategoryHierarchyInterface')
CategoryPropertiesInterface = java_lazy('org.allbinary.business.category.properties.CategoryPropertiesInterface')
RootCategoryPropertiesInterface = java_lazy('org.allbinary.business.category.properties.root.RootCategoryPropertiesInterface')
StoreFrontFactory = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontFactory')
StoreFrontInterface = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontInterface')
URLGLOBALS = java_lazy('org.allbinary.globals.URLGLOBALS')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
TransformInfoHttpInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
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
RootStoreCategoryProperties.__index = RootStoreCategoryProperties
RootStoreCategoryProperties.className = 'RootStoreCategoryProperties'
RootStoreCategoryProperties.javaClassName = 'org.allbinary.business.category.properties.root.store.RootStoreCategoryProperties'
RootStoreCategoryProperties.java_implements = ' RootCategoryPropertiesInterface CategoryPropertiesInterface '
RootStoreCategoryProperties.java_interfaces = ->
  return {RootCategoryPropertiesInterface, CategoryPropertiesInterface}
RootStoreCategoryProperties._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.pathData_pRootStoreCategoryProperties = AbPathData.getInstance()
  if self.fileAbPath_pRootStoreCategoryProperties == nil
    self.fileAbPath_pRootStoreCategoryProperties = nil
  if self.abPath_pRootStoreCategoryProperties == nil
    self.abPath_pRootStoreCategoryProperties = nil
  if self.category_pRootStoreCategoryProperties == nil
    self.category_pRootStoreCategoryProperties = nil
  if self.isRealRoot_f_pRootStoreCategoryProperties == nil
    self.isRealRoot_f_pRootStoreCategoryProperties = false
  if self.webAppAbPath == nil
    self.webAppAbPath = nil
  if self.transformInfoInterface == nil
    self.transformInfoInterface = nil
  return
RootStoreCategoryProperties._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 1
    return RootStoreCategoryProperties._new1(self, ...)
  elseif count == 2
    return RootStoreCategoryProperties._new2(self, ...)
  error('No constructor of RootStoreCategoryProperties takes ' .. count .. ' arguments')
  return
RootStoreCategoryProperties.new = (...) ->
  self = setmetatable({}, RootStoreCategoryProperties)
  RootStoreCategoryProperties._jinit(self, ...)
  return self
RootStoreCategoryProperties._new2 = (self, ...) ->
  java_a1, java_a2 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'TransformInfoInterface')) and (java_a2 == nil or java_is(java_a2, 'AbPath'))
    return RootStoreCategoryProperties._new2_1(self, ...)
  if true and (java_a1 == nil or java_is(java_a1, 'TransformInfoInterface')) and (java_a2 == nil or java_is(java_a2, 'Node'))
    return RootStoreCategoryProperties._new2_2(self, ...)
  return RootStoreCategoryProperties._new2_3(self, ...)
RootStoreCategoryProperties._new1 = (self, transformInfoInterface) ->
  RootStoreCategoryProperties._init_fields(self)
  self.transformInfoInterface = transformInfoInterface
  self.abPath_pRootStoreCategoryProperties = AbPath.createAbPath()
  self.category_pRootStoreCategoryProperties = CategoryData.getInstance().ROOTCATEGORY
  self.isRealRoot_f_pRootStoreCategoryProperties = true
  self\initPath()
  self\log()
  return self
RootStoreCategoryProperties._new2_1 = (self, transformInfoInterface, categoryAbPath) ->
  RootStoreCategoryProperties._init_fields(self)
  self.transformInfoInterface = transformInfoInterface
  self.abPath_pRootStoreCategoryProperties = categoryAbPath
  self.category_pRootStoreCategoryProperties = self.pathData_pRootStoreCategoryProperties\getNameFromPath(require('allbinary_java').to_string(categoryAbPath))
  if StringValidationUtil.getInstance()\isEmpty(self.category_pRootStoreCategoryProperties)
    self.isRealRoot_f_pRootStoreCategoryProperties = true
    self.category_pRootStoreCategoryProperties = CategoryData.getInstance().ROOTCATEGORY
  self\initPath()
  self\log()
  return self
RootStoreCategoryProperties._new2_2 = (self, transformInfoInterface, node) ->
  RootStoreCategoryProperties._init_fields(self)
  self.transformInfoInterface = transformInfoInterface
  categoryPath = CategoryUtil.getNameFromNode(node)
  self.abPath_pRootStoreCategoryProperties = AbPath.new(categoryPath, StringUtil.getInstance().EMPTY_STRING)
  self.category_pRootStoreCategoryProperties = self.pathData_pRootStoreCategoryProperties\getNameFromPath(categoryPath)
  if StringValidationUtil.getInstance()\isEmpty(self.category_pRootStoreCategoryProperties)
    self.isRealRoot_f_pRootStoreCategoryProperties = true
    self.category_pRootStoreCategoryProperties = CategoryData.getInstance().ROOTCATEGORY
  self\initPath()
  self\log()
  return self
RootStoreCategoryProperties._new2_3 = (self, transformInfoInterface, categoryPropertiesHashMap) ->
  RootStoreCategoryProperties._init_fields(self)
  self.transformInfoInterface = transformInfoInterface
  categoryPath = tostring(categoryPropertiesHashMap\get(CategoryData.getInstance().NAME))
  self.abPath_pRootStoreCategoryProperties = AbPath.new(categoryPath, StringUtil.getInstance().EMPTY_STRING)
  self.category_pRootStoreCategoryProperties = self.pathData_pRootStoreCategoryProperties\getNameFromPath(categoryPath)
  if StringValidationUtil.getInstance()\isEmpty(self.category_pRootStoreCategoryProperties)
    self.isRealRoot_f_pRootStoreCategoryProperties = true
    self.category_pRootStoreCategoryProperties = CategoryData.getInstance().ROOTCATEGORY
  self\initPath()
  self\log()
  return self
RootStoreCategoryProperties.initPath = =>
  transformInfoHttpStoreInterface = self.transformInfoInterface
  storeFrontInterface = StoreFrontFactory.getInstance(transformInfoHttpStoreInterface\getStoreName())
  postPath = storeFrontInterface\getCurrentHostNamePath() + storeFrontInterface\getCategoryPath()
  httpServletRequest = transformInfoHttpStoreInterface\getPageContext()\getRequest()
  self.webAppAbPath = AbPath.new(require('allbinary_java').to_string(httpServletRequest\getContextPath()) .. require('allbinary_java').to_string(postPath), StringUtil.getInstance().EMPTY_STRING)
  self\setRootFilePath(AbPath.new(require('allbinary_java').to_string(URLGLOBALS.getMainPath()) .. require('allbinary_java').to_string(postPath), StringUtil.getInstance().EMPTY_STRING))
  return
RootStoreCategoryProperties.isRealRoot = =>
  return self.isRealRoot_f_pRootStoreCategoryProperties
RootStoreCategoryProperties.isRoot = =>
  return true
RootStoreCategoryProperties.getKey = =>
  return self\getValue()
RootStoreCategoryProperties.setPath = (path) =>
  self.abPath_pRootStoreCategoryProperties = path
  return
RootStoreCategoryProperties.setRootFilePath = (value) =>
  self.fileAbPath_pRootStoreCategoryProperties = value
  return
RootStoreCategoryProperties.getRootFilePath = =>
  return self.fileAbPath_pRootStoreCategoryProperties
RootStoreCategoryProperties.getValue = =>
  return self.category_pRootStoreCategoryProperties
RootStoreCategoryProperties.getWebAppPath = =>
  return self.webAppAbPath
RootStoreCategoryProperties.getPath = (categoryHierarchyInterface) =>
  return self.abPath_pRootStoreCategoryProperties
RootStoreCategoryProperties.getFileName = =>
  return self\getValue() + AbPathData.getInstance().EXTENSION_SEP + CategoryData.getInstance().UNCRYPTED_EXTENSION
RootStoreCategoryProperties.setValue = (value) =>
  self.category_pRootStoreCategoryProperties = value
  return
RootStoreCategoryProperties.isValid = =>
  return true
RootStoreCategoryProperties.toHashMap = =>
  categoryHashMap = StdUtil.getInstance()\createHashMap()
  categoryHashMap\put(CategoryData.getInstance().NAME, self\getValue())
  return categoryHashMap
RootStoreCategoryProperties.toVector = =>
  categoryVector = BasicArrayListD.new()
  categoryVector\add(self\getValue())
  return categoryVector
RootStoreCategoryProperties.toValidationInfoDoc = =>
  return nil
RootStoreCategoryProperties.toValidationInfoNode = (document) =>
  return nil
RootStoreCategoryProperties.validationInfo = =>
  return nil
RootStoreCategoryProperties.log = =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().CATEGORY)
    self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('filePath = ')\append(require('allbinary_java').to_string(self.fileAbPath_pRootStoreCategoryProperties))\append('\npath = ')\append(require('allbinary_java').to_string(self.abPath_pRootStoreCategoryProperties))\append('\ncategory = ')\append(self.category_pRootStoreCategoryProperties)), self, 'log()')
  return
return RootStoreCategoryProperties

