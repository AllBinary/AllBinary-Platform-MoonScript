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
-- package org.allbinary.business.user.commerce.inventory.basket
BasketReview = {}
package.loaded['org.allbinary.business.user.commerce.inventory.basket.BasketReview'] = BasketReview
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
HashSet = java_lazy('java.util.HashSet')
Set = java_lazy('java.util.Set')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
Item = java_lazy('org.allbinary.business.user.commerce.inventory.item.Item')
ItemView = java_lazy('org.allbinary.business.user.commerce.inventory.item.ItemView')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
BasketData = java_lazy('org.allbinary.business.user.commerce.inventory.basket.BasketData')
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
BasketReview.__index = BasketReview
BasketReview.className = 'BasketReview'
BasketReview.javaClassName = 'org.allbinary.business.user.commerce.inventory.basket.BasketReview'
BasketReview._init_fields = =>
  self.items = BasicArrayListD.new()
  return
BasketReview._jinit = (self) ->
  BasketReview._init_fields(self)
  return self
BasketReview.new = (...) ->
  self = setmetatable({}, BasketReview)
  BasketReview._jinit(self, ...)
  return self
BasketReview.isValid = =>
  return true
BasketReview.addItem = (item) =>
  self.items\add(item)
  return
BasketReview.getItems = =>
  return self.items
BasketReview.removeItem = (id) =>
  itemArray = self.items\toArray()
  size = (itemArray.n or (#itemArray))
  for index = 0, size - 1
    item = itemArray[index + 1]
    if rawequal(item\getId()\compareTo(id), 0)
      self.items\remove(item)
  return
BasketReview.adjustItem = (id, num) =>
  itemArray = self.items\toArray()
  size = (itemArray.n or (#itemArray))
  for index = 0, size - 1
    item = itemArray[index + 1]
    if rawequal(item\getId()\compareTo(id), 0)
      item\setNumber(num)
  return
BasketReview.getTotalWeight = =>
  weightFloat = 0.0
  itemArray = self.items\toArray()
  size = (itemArray.n or (#itemArray))
  for index = 0, size - 1
    item = itemArray[index + 1]
    weightFloat = weightFloat + ((item\getWeight() + 0.0))
  return tostring(weightFloat)
BasketReview.getNumberOfItems = =>
  return self.items\size()
BasketReview.getIds = =>
  idSet = HashSet.new()
  itemArray = self.items\toArray()
  size = (itemArray.n or (#itemArray))
  for index = 0, size - 1
    item = itemArray[index + 1]
    idSet\add(item\getId())
  return idSet
BasketReview.getNumberOf = (id) =>
  itemArray = self.items\toArray()
  size = (itemArray.n or (#itemArray))
  for index = 0, size - 1
    item = itemArray[index + 1]
    if rawequal(item\getId()\compareTo(id), 0)
      return item\getNumber()
  return 0
BasketReview.toXmlNode = (document) =>
  node = document\createElement(BasketData.BASKET)
  itemArray = self.items\toArray()
  size = (itemArray.n or (#itemArray))
  for index = 0, size - 1
    item = itemArray[index + 1]
    node\appendChild(ItemView.new(item, BasicArrayListD.new())\toXmlNode(document))
  return node
return BasketReview

