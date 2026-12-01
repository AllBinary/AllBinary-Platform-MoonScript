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
-- package org.allbinary.business.category.store.theme
StoreThemeCategoriesView = {}
package.loaded['org.allbinary.business.category.store.theme.StoreThemeCategoriesView'] = StoreThemeCategoriesView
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
CategoryInterface = java_lazy('org.allbinary.business.category.CategoryInterface')
DomNodeInterface = java_lazy('org.allbinary.data.tree.dom.DomNodeInterface')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
StoreThemeCategoryInterface = java_lazy('org.allbinary.business.category.store.theme.StoreThemeCategoryInterface')
StoreThemeCategoryView = java_lazy('org.allbinary.business.category.store.theme.StoreThemeCategoryView')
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
StoreThemeCategoriesView.__index = StoreThemeCategoriesView
StoreThemeCategoriesView.className = 'StoreThemeCategoriesView'
StoreThemeCategoriesView.javaClassName = 'org.allbinary.business.category.store.theme.StoreThemeCategoriesView'
StoreThemeCategoriesView.java_implements = ' DomNodeInterface '
StoreThemeCategoriesView.java_interfaces = ->
  return {DomNodeInterface}
StoreThemeCategoriesView._init_fields = =>
  if self.categoryInterface == nil
    self.categoryInterface = nil
  return
StoreThemeCategoriesView._jinit = (self, categoryInterface) ->
  StoreThemeCategoriesView._init_fields(self)
  self.categoryInterface = categoryInterface
  return self
StoreThemeCategoriesView.new = (...) ->
  self = setmetatable({}, StoreThemeCategoriesView)
  StoreThemeCategoriesView._jinit(self, ...)
  return self
StoreThemeCategoriesView.toXmlNode = (document) =>
  node = StoreThemeCategoryView.new(self.categoryInterface)\toXmlNode(document)
  childArray = self.categoryInterface\getChildNodes()\toArray()
  size = (childArray.n or (#childArray))
  for i = 0, size - 1
    childCategoryInterface = childArray[i + 1]
    childCategoryNode = StoreThemeCategoriesView.new(childCategoryInterface)\toXmlNode(document)
    node\appendChild(childCategoryNode)
  return node
return StoreThemeCategoriesView

