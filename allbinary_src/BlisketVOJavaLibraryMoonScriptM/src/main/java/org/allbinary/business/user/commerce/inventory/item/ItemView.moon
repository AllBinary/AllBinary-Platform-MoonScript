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
-- package org.allbinary.business.user.commerce.inventory.item
ItemView = {}
package.loaded['org.allbinary.business.user.commerce.inventory.item.ItemView'] = ItemView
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
Set = java_lazy('java.util.Set')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
StreetAddressData = java_lazy('org.allbinary.business.user.address.StreetAddressData')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
BasicItemView = java_lazy('org.allbinary.business.user.commerce.inventory.item.BasicItemView')
ItemData = java_lazy('org.allbinary.business.user.commerce.inventory.item.ItemData')
OrderItemInterface = java_lazy('org.allbinary.business.user.commerce.inventory.item.OrderItemInterface')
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
ItemView.__index = ItemView
ItemView.className = 'ItemView'
ItemView.javaClassName = 'org.allbinary.business.user.commerce.inventory.item.ItemView'
ItemView._init_fields = =>
  if self.itemInterface == nil
    self.itemInterface = nil
  if self.vector == nil
    self.vector = nil
  return
ItemView._jinit = (self, itemInterface, vector) ->
  ItemView._init_fields(self)
  self.itemInterface = itemInterface
  self.vector = vector
  return self
ItemView.new = (...) ->
  self = setmetatable({}, ItemView)
  ItemView._jinit(self, ...)
  return self
ItemView.toXmlNode = (document) =>
  hashMap = self.itemInterface\toHashMap()
  keySet = hashMap\keySet()
  node = document\createElement(ItemData.ITEM)
  basicItemView = BasicItemView.new(self.itemInterface, self.vector)
  node\appendChild(basicItemView\toXmlNode(document))
  stringUtil = StringUtil.getInstance()
  nameArray = keySet\toArray()
  size = (nameArray.n or (#nameArray))
  for index = 0, size - 1
    name = nameArray[index + 1]
    value = hashMap\get(name)
    value = stringUtil\getNonNull(value)
    node\appendChild(ModDomHelper.createNameValueNodes(document, name, value))
  shippingAddressNode = document\createElement(StreetAddressData.NAME)
  shippingAddressNode\appendChild(self.itemInterface\getShippingAddress()\toXmlNode(document))
  return node
return ItemView

