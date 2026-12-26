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
-- package org.allbinary.business.category.properties
CategoryProperties = {}
package.loaded['org.allbinary.business.category.properties.CategoryProperties'] = CategoryProperties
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
CategoryData = java_lazy('org.allbinary.business.category.CategoryData')
CategoryInterface = java_lazy('org.allbinary.business.category.CategoryInterface')
CategoryUtil = java_lazy('org.allbinary.business.category.CategoryUtil')
CategoryHierarchyInterface = java_lazy('org.allbinary.business.category.hierarchy.CategoryHierarchyInterface')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbSqlData = java_lazy('org.allbinary.logic.communication.sql.AbSqlData')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
CategoryPropertiesInterface = require('org.allbinary.business.category.properties.CategoryPropertiesInterface')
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
CategoryProperties.__index = CategoryProperties
CategoryProperties.className = 'CategoryProperties'
CategoryProperties.javaClassName = 'org.allbinary.business.category.properties.CategoryProperties'
CategoryProperties.java_implements = ' CategoryPropertiesInterface '
CategoryProperties.java_interfaces = ->
  return {CategoryPropertiesInterface}
CategoryProperties._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.category_pCategoryProperties == nil
    self.category_pCategoryProperties = nil
  return
CategoryProperties._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 1
    return CategoryProperties._new1(self, ...)
  error('No constructor of CategoryProperties takes ' .. count .. ' arguments')
  return
CategoryProperties.new = (...) ->
  self = setmetatable({}, CategoryProperties)
  CategoryProperties._jinit(self, ...)
  return self
CategoryProperties._new1 = (self, ...) ->
  java_a1 = ...
  if true and (java_a1 == nil or type(java_a1) == 'string')
    return CategoryProperties._new1_1(self, ...)
  if true and (java_a1 == nil or java_is(java_a1, 'Node'))
    return CategoryProperties._new1_2(self, ...)
  return CategoryProperties._new1_3(self, ...)
CategoryProperties._new1_1 = (self, name) ->
  CategoryProperties._init_fields(self)
  self.category_pCategoryProperties = name
  return self
CategoryProperties._new1_2 = (self, node) ->
  CategoryProperties._init_fields(self)
  self.category_pCategoryProperties = CategoryUtil.getNameFromNode(node)
  return self
CategoryProperties._new1_3 = (self, categoryPropertiesHashMap) ->
  CategoryProperties._init_fields(self)
  self.category_pCategoryProperties = tostring(categoryPropertiesHashMap\get(CategoryData.getInstance().NAME))
  return self
CategoryProperties.isRealRoot = =>
  return false
CategoryProperties.isRoot = =>
  return false
CategoryProperties.getKey = =>
  return self\getValue()
CategoryProperties.getValue = =>
  return self.category_pCategoryProperties
CategoryProperties.getPath = (categoryHierarchyInterface) =>
  abPathData = AbPathData.getInstance()
  pathStringBuffer = StringMaker.new()
  list = BasicArrayListD.new()
  nextParentCategoryInterface = categoryHierarchyInterface\getParent()
  if not rawequal(self, nextParentCategoryInterface\getProperties())
    depthIndex = 0
    while not rawequal(nextParentCategoryInterface, nil)
      if nextParentCategoryInterface\getProperties()\isRealRoot()
        break
      if nextParentCategoryInterface\getProperties()\isRoot()
        list\addAt(0, require('allbinary_java').to_string(nextParentCategoryInterface\getPath()))
      else
        pathStringBuffer\delete(0, pathStringBuffer\length())
        list\addAt(0, require('allbinary_java').to_string(pathStringBuffer\append(abPathData.SEPARATOR)\append(nextParentCategoryInterface\getProperties()\getValue())))
      if rawequal(nextParentCategoryInterface, nextParentCategoryInterface\getHierarchy()\getParent())
        break
      nextParentCategoryInterface = nextParentCategoryInterface\getHierarchy()\getParent()
      depthIndex = (((depthIndex + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      if depthIndex > CategoryProperties.MAXDEPTH
        error(require('java.lang.Exception').new('Probably Major Error'), 0)
  pathStringBuffer\delete(0, pathStringBuffer\length())
  pathStringBuffer\append(abPathData.SEPARATOR)\append(self\getValue())
  size = list\size()
  for index = 0, size - 1
    pathStringBuffer\append(list\get(index))
  pathStringBuffer\append(abPathData.SEPARATOR)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().CATEGORY)
    self.logUtil\putF('path = ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(pathStringBuffer)), self, 'getPath')
  return AbPath.new(require('allbinary_java').to_string(pathStringBuffer), StringUtil.getInstance().EMPTY_STRING)
CategoryProperties.getFileName = =>
  return self\getValue() + AbPathData.getInstance().EXTENSION_SEP + CategoryData.getInstance().UNCRYPTED_EXTENSION
CategoryProperties.getWebAppPath = =>
  error(require('java.lang.Exception').new('Not Root'), 0)
  return
CategoryProperties.setValue = (value) =>
  self.category_pCategoryProperties = value
  return
CategoryProperties.isValid = =>
  returnBoolean = false
  if StringValidationUtil.getInstance()\isValidRequired(self.category_pCategoryProperties, 1, AbSqlData.MAXSTRING)
    returnBoolean = true
  return returnBoolean
CategoryProperties.toHashMap = =>
  categoryHashMap = StdUtil.getInstance()\createHashMap()
  categoryHashMap\put(CategoryData.getInstance().NAME, self.category_pCategoryProperties)
  return categoryHashMap
CategoryProperties.toVector = =>
  categoryVector = BasicArrayListD.new()
  categoryVector\add(self.category_pCategoryProperties)
  return categoryVector
CategoryProperties.toValidationInfoDoc = =>
  return nil
CategoryProperties.toValidationInfoNode = (document) =>
  return nil
CategoryProperties.validationInfo = =>
  return nil
CategoryProperties.MAXDEPTH = 100
return CategoryProperties

