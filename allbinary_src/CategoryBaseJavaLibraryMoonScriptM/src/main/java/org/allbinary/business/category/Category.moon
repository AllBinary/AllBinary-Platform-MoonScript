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
Category.__index = Category
Category.className = 'Category'
Category.javaClassName = 'org.allbinary.business.category.Category'
Category.java_implements = ' CategoryInterface '
Category.java_interfaces = ->
  return {CategoryInterface}
Category._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.categoryHierarchyInterface == nil
    self.categoryHierarchyInterface = nil
  if self.categoryPropertiesInterface == nil
    self.categoryPropertiesInterface = nil
  self.childCategoryVector = BasicArrayListD.new()
  self.typeVector = BasicArrayListD.new()
  self.PROPERTIES = 1
  self.CATEGORY = 0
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
  self.categoryPropertiesInterface = categoryPropertiesFactoryInterface\getInstance()
  self.categoryHierarchyInterface = CategoryHierarchy.new(self, self)
  self\log()
  return self
Category._new2 = (self, categoryPropertiesFactoryInterface, level) ->
  Category._init_fields(self)
  self.categoryPropertiesInterface = categoryPropertiesFactoryInterface\getInstance()
  self.categoryHierarchyInterface = CategoryHierarchy.new(self, self, level)
  self\log()
  return self
Category._new3 = (self, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface) ->
  Category._init_fields(self)
  self.categoryPropertiesInterface = categoryPropertiesFactoryInterface\getInstance()
  self.categoryHierarchyInterface = CategoryHierarchy.new(rootCategoryInterface, parentCategoryInterface)
  self\log()
  return self
Category.getKey = =>
  return self.categoryPropertiesInterface\getKey()
Category.getRootFilePath = =>
  rootAbPath = AbPath.new(Category.NOT_ROOT, StringUtil.getInstance().EMPTY_STRING)
  categoryInterface = self.categoryHierarchyInterface\getRoot()
  if categoryInterface\getProperties()\isRoot()
    rootCategoryPropertiesInterface = categoryInterface\getProperties()
    rootAbPath = rootCategoryPropertiesInterface\getRootFilePath()
  return rootAbPath
Category.getFilePath = =>
  return AbPath.new(require('allbinary_java').to_string(tostring(self\getRootFilePath())) .. require('allbinary_java').to_string(tostring(self\getProperties()\getPath(self\getHierarchy()))), self\getProperties()\getFileName())
Category.getWebAppPath = =>
  categoryInterface = self.categoryHierarchyInterface\getRoot()
  return categoryInterface\getProperties()\getWebAppPath()
Category.getPath = =>
  return self.categoryPropertiesInterface\getPath(self.categoryHierarchyInterface)
Category.addChildProperty = (categoryPropertiesInterface) =>
  self.typeVector\add(self.PROPERTIES)
  return self.childCategoryVector\add(categoryPropertiesInterface)
Category.addChild = (categoryInterface) =>
  self\removeDuplicateChild(categoryInterface)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().CATEGORY)
    self.logUtil\putF('adding', self, 'addChild')
  childCategoryHierarchyInterface = categoryInterface\getHierarchy()
  childCategoryHierarchyInterface\setParent(self)
  childCategoryHierarchyInterface\setRoot(self\getHierarchy()\getRoot())
  categoryInterface\setHierarchy(childCategoryHierarchyInterface)
  self.typeVector\add(self.CATEGORY)
  return self.childCategoryVector\add(categoryInterface)
Category.getChildNodes = =>
  return self.childCategoryVector
Category.removeChild = (categoryInterface) =>
  removalVector = BasicArrayListD.new()
  bool_return = false
  size = self.childCategoryVector\size()
  for index = 0, size - 1
    if rawequal(self.CATEGORY, self.typeVector\get(index))
      anyType = self.childCategoryVector\get(index)
      currentCategoryInterface = anyType
      if rawequal(currentCategoryInterface\getProperties()\getValue()\compareTo(categoryInterface\getProperties()\getValue()), 0)
        removalVector\add(currentCategoryInterface)
        bool_return = true
  self\removal(removalVector)
  return bool_return
Category.removal = (removalVector) =>
  removalSize = removalVector\size()
  for index = 0, removalSize - 1
    anyType = removalVector\get(index)
    objectIndex = self.childCategoryVector\indexOf(anyType)
    self.typeVector\remove(objectIndex)
    self.childCategoryVector\remove(objectIndex)
  return
Category.removeDuplicateChild = (categoryInterface) =>
  removalVector = BasicArrayListD.new()
  bool_return = false
  size = self.childCategoryVector\size()
  for index = 0, size - 1
    anyType = self.childCategoryVector\get(index)
    if rawequal(self.PROPERTIES, self.typeVector\get(index))
      categoryPropertiesInterface = anyType
      if rawequal(categoryInterface\getProperties()\getValue()\compareTo(categoryPropertiesInterface\getValue()), 0)
        removalVector\add(categoryPropertiesInterface)
        bool_return = true
        break
    elseif rawequal(self.CATEGORY, self.typeVector\get(index))
      existingCategoryInterface = anyType
      categoryPropertiesInterface = existingCategoryInterface\getProperties()
      if rawequal(categoryInterface\getProperties()\getValue()\compareTo(categoryPropertiesInterface\getValue()), 0)
        removalVector\add(existingCategoryInterface)
        bool_return = true
        break
  self\removal(removalVector)
  return bool_return
Category.isLeaf = =>
  if rawequal(self.childCategoryVector, nil)
    error(require('java.lang.Exception').new('Category Error'), 0)
  if rawequal(self.childCategoryVector\size(), 0)
    return true
  else
    return false
  return
Category.getProperties = =>
  return self.categoryPropertiesInterface
Category.setProperties = (categoryPropertiesInterface) =>
  self.categoryPropertiesInterface = categoryPropertiesInterface
  return
Category.getHierarchy = =>
  return self.categoryHierarchyInterface
Category.setHierarchy = (categoryHierarchyInterface) =>
  self.categoryHierarchyInterface = categoryHierarchyInterface
  return
Category.isValid = =>
  if not (self.categoryPropertiesInterface\isValid())
    return false
  size = self.childCategoryVector\size()
  for index = 0, size - 1
    anyType = self.childCategoryVector\get(index)
    if rawequal(self.PROPERTIES, self.typeVector\get(index))
      categoryPropertiesInterface = anyType
      if not (categoryPropertiesInterface\isValid())
        return false
    elseif rawequal(self.CATEGORY, self.typeVector\get(index))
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
  categoryHashMap = self.categoryPropertiesInterface\toHashMap()
  return categoryHashMap
Category.toVector = =>
  categoryVector = self.categoryPropertiesInterface\toVector()
  categoryVector\add(self.childCategoryVector)
  return categoryVector
Category.log = =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().CATEGORY)
    stringBuffer = StringMaker.new()
    stringBuffer\append('Category Name: ')
    stringBuffer\append(self.categoryPropertiesInterface\getValue())
    stringBuffer\append('\nPath = ')
    stringBuffer\append(tostring(self\getPath()))
    stringBuffer\append('\nFile Path: ')
    stringBuffer\append(tostring(self\getFilePath()))
    self.logUtil\putF(tostring(stringBuffer), self, 'log()')
  return
Category.NOT_ROOT = 'This is not the root so it has no file path.'
return Category

