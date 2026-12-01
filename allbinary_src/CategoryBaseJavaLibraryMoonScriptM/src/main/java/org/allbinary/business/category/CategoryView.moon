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
CategoryView.__index = CategoryView
CategoryView.className = 'CategoryView'
CategoryView.javaClassName = 'org.allbinary.business.category.CategoryView'
CategoryView.java_implements = ' DomNodeInterface '
CategoryView.java_interfaces = ->
  return {DomNodeInterface}
CategoryView._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.categoryInterface == nil
    self.categoryInterface = nil
  return
CategoryView._jinit = (self, categoryInterface) ->
  CategoryView._init_fields(self)
  self.categoryInterface = categoryInterface
  return self
CategoryView.new = (...) ->
  self = setmetatable({}, CategoryView)
  CategoryView._jinit(self, ...)
  return self
CategoryView.getCategoryInterface = =>
  return self.categoryInterface
CategoryView.toXmlNode = (document) =>
  node = document\createElement(CategoryData.getInstance().NAME)
  childCategoryVector = self.categoryInterface\getChildNodes()
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().CATEGORY)
    self.logUtil\putF(require('allbinary_java').to_string('Number Of Children: ') .. require('allbinary_java').to_string(childCategoryVector\size()), self, 'toXmlNode')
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
      isImpl = InterfaceUtil.viewAll(getmetatable(anyType), CommonSeps.getInstance().NEW_LINE)
      error(require('java.lang.Exception').new(require('allbinary_java').to_string(require('allbinary_java').to_string('CategoryView found unknown object.\n') .. require('allbinary_java').to_string('Show Testing:')) .. require('allbinary_java').to_string(isImpl)), 0)
    childCategoryNode = CategoryPropertiesView.new(categoryPropertiesInterface)\toXmlNode(document)
    node\appendChild(childCategoryNode)
  return node
return CategoryView

