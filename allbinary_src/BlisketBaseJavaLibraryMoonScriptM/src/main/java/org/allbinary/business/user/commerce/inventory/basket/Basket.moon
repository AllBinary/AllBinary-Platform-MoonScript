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
Basket = {}
package.loaded['org.allbinary.business.user.commerce.inventory.basket.Basket'] = Basket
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
Serializable = java_lazy('java.io.Serializable')
HashMap = java_lazy('java.util.HashMap')
Set = java_lazy('java.util.Set')
ItemInterface = java_lazy('org.allbinary.business.user.commerce.inventory.item.ItemInterface')
Money = java_lazy('org.allbinary.business.user.commerce.money.Money')
MoneyException = java_lazy('org.allbinary.business.user.commerce.money.MoneyException')
InventoryEntity = java_lazy('org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity')
InventoryEntityFactory = java_lazy('org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
BasketInterface = require('org.allbinary.business.user.commerce.inventory.basket.BasketInterface')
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
Basket.__index = Basket
Basket.className = 'Basket'
Basket.javaClassName = 'org.allbinary.business.user.commerce.inventory.basket.Basket'
Basket.java_implements = ' BasketInterface Serializable '
Basket.java_interfaces = ->
  return {BasketInterface, Serializable}
Basket._init_fields = =>
  self.items = StdUtil.getInstance()\createHashMap()
  return
Basket._jinit = (self) ->
  Basket._init_fields(self)
  return self
Basket.new = (...) ->
  self = setmetatable({}, Basket)
  Basket._jinit(self, ...)
  return self
Basket.addItem = (id, num) =>
  if self.items\containsKey(id)
    oldNumStr = tostring(self.items\get(id))
    oldNumInt = tostring(oldNumStr)
    numInt = tostring(num)
    newNumInt = require('allbinary_java').number_value(oldNumInt, 'intValue') + require('allbinary_java').number_value(numInt, 'intValue')
    self.items\put(id, tostring(newNumInt))
  else
    self.items\put(id, num)
  return
Basket.removeItem = (id) =>
  self.items\remove(id)
  return
Basket.adjustItem = (id, num) =>
  if require('allbinary_java').number_value(tostring(num), 'intValue') > 0
    self.items\put(id, num)
  else
    self.items\remove(id)
  return
Basket.getTotalWeight = =>
  itemsAndNumberInBasket = self\getItems()
  totalWeight = Money.new()
  if itemsAndNumberInBasket\size() > 0
    items = itemsAndNumberInBasket\keySet()
    product = nil
    weightFloat = nil
    itemArray = items\toArray()
    size = (itemArray.n or (#itemArray))
    for index = 0, size - 1
      product = tostring(itemArray[index + 1])
      weightFloat = InventoryEntity.new()\getWeight(product)
      weightFloat = (self\getNumberOf(product) + 0.0) * (weightFloat + 0.0)
      totalWeight\add(tostring(weightFloat))
  return tostring(totalWeight)
Basket.getNumberOfItems = =>
  return self.items\size()
Basket.getIds = =>
  set = self.items\keySet()
  return set
Basket.getItems = =>
  return self.items
Basket.getNumberOf = (product) =>
  numStr = self.items\get(product)
  return tostring(numStr)
Basket.getSubTotal = =>
  itemsAndNumberInBasket = self\getItems()
  subTotal = Money.new()
  if itemsAndNumberInBasket\size() > 0
    items = itemsAndNumberInBasket\keySet()
    inventoryEntityFactory = InventoryEntityFactory.getInstance()
    inventoryEntity = inventoryEntityFactory\getInventoryEntityInstance()
    itemArray = items\toArray()
    size = (itemArray.n or (#itemArray))
    for index = 0, size - 1
      product = tostring(itemArray[index + 1])
      itemInterface = inventoryEntity\getItem(product)
      productTotal = itemInterface\getPrice()
      productTotal\multiply(require('allbinary_java').number_value(self\getNumberOf(product), 'intValue'))
      subTotal\add(tostring(productTotal))
  return subTotal
return Basket

