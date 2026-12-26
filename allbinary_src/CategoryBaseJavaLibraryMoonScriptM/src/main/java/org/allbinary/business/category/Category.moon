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
-- package org.allbinary.business.category
Category = {}
package.loaded['org.allbinary.business.category.Category'] = Category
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
CategoryHierarchy = java_lazy('org.allbinary.business.category.hierarchy.CategoryHierarchy')
CategoryHierarchyInterface = java_lazy('org.allbinary.business.category.hierarchy.CategoryHierarchyInterface')
CategoryPropertiesFactoryInterface = java_lazy('org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface')
CategoryPropertiesInterface = java_lazy('org.allbinary.business.category.properties.CategoryPropertiesInterface')
RootCategoryPropertiesInterface = java_lazy('org.allbinary.business.category.properties.root.RootCategoryPropertiesInterface')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
CategoryInterface = require('org.allbinary.business.category.CategoryInterface')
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
Category.__index = Category
Category.className = 'Category'
Category.javaClassName = 'org.allbinary.business.category.Category'
Category.java_implements = ' CategoryInterface '
Category.java_interfaces = ->
  return {CategoryInterface}
Category._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.categoryHierarchyInterface_pCategory == nil
    self.categoryHierarchyInterface_pCategory = nil
  if self.categoryPropertiesInterface_pCategory == nil
    self.categoryPropertiesInterface_pCategory = nil
  self.childCategoryVector_pCategory = BasicArrayListD.new()
  self.typeVector_pCategory = BasicArrayListD.new()
  self.PROPERTIES_pCategory = 1
  self.CATEGORY_pCategory = 0
  return
Category._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 1
    return Category._new1(self, ...)
  elseif count == 2
    return Category._new2(self, ...)
  elseif count == 3
    return Category._new3(self, ...)
  error('No constructor of Category takes ' .. count .. ' arguments')
  return
Category.new = (...) ->
  self = setmetatable({}, Category)
  Category._jinit(self, ...)
  return self
Category._new1 = (self, categoryPropertiesFactoryInterface) ->
  Category._init_fields(self)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().CATEGORY)
    self.logUtil\putF(self.commonStrings.CONSTRUCTOR, self, 'Category(CategoryPropertiesFactoryInterface)')
  self.categoryPropertiesInterface_pCategory = categoryPropertiesFactoryInterface\getInstance()
  self.categoryHierarchyInterface_pCategory = CategoryHierarchy.new(self, self)
  self\log()
  return self
Category._new2 = (self, categoryPropertiesFactoryInterface, level) ->
  Category._init_fields(self)
  self.categoryPropertiesInterface_pCategory = categoryPropertiesFactoryInterface\getInstance()
  self.categoryHierarchyInterface_pCategory = CategoryHierarchy.new(self, self, level)
  self\log()
  return self
Category._new3 = (self, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface) ->
  Category._init_fields(self)
  self.categoryPropertiesInterface_pCategory = categoryPropertiesFactoryInterface\getInstance()
  self.categoryHierarchyInterface_pCategory = CategoryHierarchy.new(rootCategoryInterface, parentCategoryInterface)
  self\log()
  return self
Category.getKey = =>
  return self.categoryPropertiesInterface_pCategory\getKey()
Category.getRootFilePath = =>
  rootAbPath = AbPath.new(Category.NOT_ROOT, StringUtil.getInstance().EMPTY_STRING)
  categoryInterface = self.categoryHierarchyInterface_pCategory\getRoot()
  if categoryInterface\getProperties()\isRoot()
    rootCategoryPropertiesInterface = categoryInterface\getProperties()
    rootAbPath = rootCategoryPropertiesInterface\getRootFilePath()
  return rootAbPath
Category.getFilePath = =>
  return AbPath.new(require('allbinary_java').to_string(require('allbinary_java').to_string(self\getRootFilePath())) .. require('allbinary_java').to_string(require('allbinary_java').to_string(self\getProperties()\getPath(self\getHierarchy()))), self\getProperties()\getFileName())
Category.getWebAppPath = =>
  categoryInterface = self.categoryHierarchyInterface_pCategory\getRoot()
  return categoryInterface\getProperties()\getWebAppPath()
Category.getPath = =>
  return self.categoryPropertiesInterface_pCategory\getPath(self.categoryHierarchyInterface_pCategory)
Category.addChildProperty = (categoryPropertiesInterface) =>
  self.typeVector_pCategory\add(self.PROPERTIES_pCategory)
  return self.childCategoryVector_pCategory\add(categoryPropertiesInterface)
Category.addChild = (categoryInterface) =>
  self\removeDuplicateChild(categoryInterface)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().CATEGORY)
    self.logUtil\putF('adding', self, 'addChild')
  childCategoryHierarchyInterface = categoryInterface\getHierarchy()
  childCategoryHierarchyInterface\setParent(self)
  childCategoryHierarchyInterface\setRoot(self\getHierarchy()\getRoot())
  categoryInterface\setHierarchy(childCategoryHierarchyInterface)
  self.typeVector_pCategory\add(self.CATEGORY_pCategory)
  return self.childCategoryVector_pCategory\add(categoryInterface)
Category.getChildNodes = =>
  return self.childCategoryVector_pCategory
Category.removeChild = (categoryInterface) =>
  removalVector = BasicArrayListD.new()
  bool_return = false
  size = self.childCategoryVector_pCategory\size()
  for index = 0, size - 1
    if rawequal(self.CATEGORY_pCategory, self.typeVector_pCategory\get(index))
      anyType = self.childCategoryVector_pCategory\get(index)
      currentCategoryInterface = anyType
      if rawequal(((currentCategoryInterface\getProperties()\getValue() < categoryInterface\getProperties()\getValue() and (-1)) or (currentCategoryInterface\getProperties()\getValue() > categoryInterface\getProperties()\getValue() and 1) or 0), 0)
        removalVector\add(currentCategoryInterface)
        bool_return = true
  self\removal(removalVector)
  return bool_return
Category.removal = (removalVector) =>
  removalSize = removalVector\size()
  for index = 0, removalSize - 1
    anyType = removalVector\get(index)
    objectIndex = self.childCategoryVector_pCategory\indexOf(anyType)
    self.typeVector_pCategory\remove(objectIndex)
    self.childCategoryVector_pCategory\remove(objectIndex)
  return
Category.removeDuplicateChild = (categoryInterface) =>
  removalVector = BasicArrayListD.new()
  bool_return = false
  size = self.childCategoryVector_pCategory\size()
  for index = 0, size - 1
    anyType = self.childCategoryVector_pCategory\get(index)
    if rawequal(self.PROPERTIES_pCategory, self.typeVector_pCategory\get(index))
      categoryPropertiesInterface = anyType
      if rawequal(((categoryInterface\getProperties()\getValue() < categoryPropertiesInterface\getValue() and (-1)) or (categoryInterface\getProperties()\getValue() > categoryPropertiesInterface\getValue() and 1) or 0), 0)
        removalVector\add(categoryPropertiesInterface)
        bool_return = true
        break
    elseif rawequal(self.CATEGORY_pCategory, self.typeVector_pCategory\get(index))
      existingCategoryInterface = anyType
      categoryPropertiesInterface = existingCategoryInterface\getProperties()
      if rawequal(((categoryInterface\getProperties()\getValue() < categoryPropertiesInterface\getValue() and (-1)) or (categoryInterface\getProperties()\getValue() > categoryPropertiesInterface\getValue() and 1) or 0), 0)
        removalVector\add(existingCategoryInterface)
        bool_return = true
        break
  self\removal(removalVector)
  return bool_return
Category.isLeaf = =>
  if rawequal(self.childCategoryVector_pCategory, nil)
    error(require('java.lang.Exception').new('Category Error'), 0)
  if rawequal(self.childCategoryVector_pCategory\size(), 0)
    return true
  else
    return false
  return
Category.getProperties = =>
  return self.categoryPropertiesInterface_pCategory
Category.setProperties = (categoryPropertiesInterface) =>
  self.categoryPropertiesInterface_pCategory = categoryPropertiesInterface
  return
Category.getHierarchy = =>
  return self.categoryHierarchyInterface_pCategory
Category.setHierarchy = (categoryHierarchyInterface) =>
  self.categoryHierarchyInterface_pCategory = categoryHierarchyInterface
  return
Category.isValid = =>
  if not (self.categoryPropertiesInterface_pCategory\isValid())
    return false
  size = self.childCategoryVector_pCategory\size()
  for index = 0, size - 1
    anyType = self.childCategoryVector_pCategory\get(index)
    if rawequal(self.PROPERTIES_pCategory, self.typeVector_pCategory\get(index))
      categoryPropertiesInterface = anyType
      if not (categoryPropertiesInterface\isValid())
        return false
    elseif rawequal(self.CATEGORY_pCategory, self.typeVector_pCategory\get(index))
      categoryInterface = anyType
      if not (categoryInterface\isValid())
        return false
  return true
Category.toValidationInfoDoc = =>
  return nil
Category.toValidationInfoNode = (document) =>
  return nil
Category.validationInfo = =>
  return nil
Category.toHashMap = =>
  categoryHashMap = self.categoryPropertiesInterface_pCategory\toHashMap()
  return categoryHashMap
Category.toVector = =>
  categoryVector = self.categoryPropertiesInterface_pCategory\toVector()
  categoryVector\add(self.childCategoryVector_pCategory)
  return categoryVector
Category.log = =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().CATEGORY)
    stringBuffer = StringMaker.new()
    stringBuffer\append('Category Name: ')
    stringBuffer\append(self.categoryPropertiesInterface_pCategory\getValue())
    stringBuffer\append('\nPath = ')
    stringBuffer\append(require('allbinary_java').to_string(self\getPath()))
    stringBuffer\append('\nFile Path: ')
    stringBuffer\append(require('allbinary_java').to_string(self\getFilePath()))
    self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'log()')
  return
Category.NOT_ROOT = 'This is not the root so it has no file path.'
return Category

