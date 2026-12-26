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
CategoryView = {}
package.loaded['org.allbinary.business.category.CategoryView'] = CategoryView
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
CategoryPropertiesInterface = java_lazy('org.allbinary.business.category.properties.CategoryPropertiesInterface')
CategoryPropertiesView = java_lazy('org.allbinary.business.category.properties.CategoryPropertiesView')
DomNodeInterface = java_lazy('org.allbinary.data.tree.dom.DomNodeInterface')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
InterfaceUtil = java_lazy('org.allbinary.logic.java.anyType.InterfaceUtil')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
CategoryData = java_lazy('org.allbinary.business.category.CategoryData')
CategoryInterface = java_lazy('org.allbinary.business.category.CategoryInterface')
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
CategoryView.__index = CategoryView
CategoryView.className = 'CategoryView'
CategoryView.javaClassName = 'org.allbinary.business.category.CategoryView'
CategoryView.java_implements = ' DomNodeInterface '
CategoryView.java_interfaces = ->
  return {DomNodeInterface}
CategoryView._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.categoryInterface_pCategoryView == nil
    self.categoryInterface_pCategoryView = nil
  return
CategoryView._jinit = (self, categoryInterface) ->
  CategoryView._init_fields(self)
  self.categoryInterface_pCategoryView = categoryInterface
  return self
CategoryView.new = (...) ->
  self = setmetatable({}, CategoryView)
  CategoryView._jinit(self, ...)
  return self
CategoryView.getCategoryInterface = =>
  return self.categoryInterface_pCategoryView
CategoryView.toXmlNode = (document) =>
  node = document\createElement(CategoryData.getInstance().NAME)
  childCategoryVector = self.categoryInterface_pCategoryView\getChildNodes()
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().CATEGORY)
    self.logUtil\putF('Number Of Children: ' .. require('allbinary_java').to_string(childCategoryVector\size()), self, 'toXmlNode')
  size = childCategoryVector\size()
  for i = 0, size - 1
    anyType = childCategoryVector\get(i)
    categoryPropertiesInterface = nil
    if InterfaceUtil.isImplemented('CategoryPropertiesInterface', anyType)
      categoryPropertiesInterface = anyType
    elseif InterfaceUtil.isImplemented('CategoryInterface', anyType)
      categoryInterface = anyType
      categoryPropertiesInterface = categoryInterface\getProperties()
    else
      isImpl = InterfaceUtil.viewAll(require('allbinary_java').get_class(anyType), CommonSeps.getInstance().NEW_LINE)
      error(require('java.lang.Exception').new('CategoryView found unknown object.\n' .. 'Show Testing:' .. require('allbinary_java').to_string(isImpl)), 0)
    childCategoryNode = CategoryPropertiesView.new(categoryPropertiesInterface)\toXmlNode(document)
    node\appendChild(childCategoryNode)
  return node
return CategoryView

