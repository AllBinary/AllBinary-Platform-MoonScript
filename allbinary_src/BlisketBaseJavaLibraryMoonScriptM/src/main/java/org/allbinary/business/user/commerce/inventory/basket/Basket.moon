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
Basket.__index = Basket
Basket.className = 'Basket'
Basket.javaClassName = 'org.allbinary.business.user.commerce.inventory.basket.Basket'
Basket.java_implements = ' BasketInterface Serializable '
Basket.java_interfaces = ->
  return {BasketInterface, Serializable}
Basket._init_fields = =>
  self.items_pBasket = StdUtil.getInstance()\createHashMap()
  return
Basket._jinit = (self) ->
  Basket._init_fields(self)
  return self
Basket.new = (...) ->
  self = setmetatable({}, Basket)
  Basket._jinit(self, ...)
  return self
Basket.addItem = (id, num) =>
  if self.items_pBasket\containsKey(id)
    oldNumStr = tostring(self.items_pBasket\get(id))
    oldNumInt = require('java.lang.Integer').valueOf(oldNumStr)
    numInt = require('java.lang.Integer').valueOf(num)
    newNumInt = (((require('allbinary_java').number_value(oldNumInt, 'intValue') + require('allbinary_java').number_value(numInt, 'intValue')) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    self.items_pBasket\put(id, require('allbinary_java').to_string(newNumInt))
  else
    self.items_pBasket\put(id, num)
  return
Basket.removeItem = (id) =>
  self.items_pBasket\remove(id)
  return
Basket.adjustItem = (id, num) =>
  if require('allbinary_java').number_value(require('java.lang.Integer').valueOf(num), 'intValue') > 0
    self.items_pBasket\put(id, num)
  else
    self.items_pBasket\remove(id)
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
      weightFloat = (InventoryEntity.new()\getWeight(product) + 0.0)
      weightFloat = ((self\getNumberOf(product) + 0.0) * (weightFloat + 0.0) + 0.0)
      totalWeight\add(require('allbinary_java').to_string(weightFloat))
  return require('allbinary_java').to_string(totalWeight)
Basket.getNumberOfItems = =>
  return self.items_pBasket\size()
Basket.getIds = =>
  set = self.items_pBasket\keySet()
  return set
Basket.getItems = =>
  return self.items_pBasket
Basket.getNumberOf = (product) =>
  numStr = self.items_pBasket\get(product)
  return require('java.lang.Integer').valueOf(numStr)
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
      subTotal\add(require('allbinary_java').to_string(productTotal))
  return subTotal
return Basket

