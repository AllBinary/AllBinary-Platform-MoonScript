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
-- package org.allbinary.business.context.modules.storefront.statistics.inventory
StoreFrontInventoryStatistics = {}
package.loaded['org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatistics'] = StoreFrontInventoryStatistics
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
StoreFrontInterface = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontInterface')
ItemInterface = java_lazy('org.allbinary.business.user.commerce.inventory.item.ItemInterface')
Money = java_lazy('org.allbinary.business.user.commerce.money.Money')
InventoryEntityFactory = java_lazy('org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory')
InventoryEntityInterface = java_lazy('org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityInterface')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
StoreFrontInventoryStatisticsInterface = require('org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsInterface')
StoreFrontInventoryStatisticsData = java_lazy('org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsData')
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
StoreFrontInventoryStatistics.__index = StoreFrontInventoryStatistics
StoreFrontInventoryStatistics.className = 'StoreFrontInventoryStatistics'
StoreFrontInventoryStatistics.javaClassName = 'org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatistics'
StoreFrontInventoryStatistics.java_implements = ' StoreFrontInventoryStatisticsInterface '
StoreFrontInventoryStatistics.java_interfaces = ->
  return {StoreFrontInventoryStatisticsInterface}
StoreFrontInventoryStatistics._init_fields = =>
  if self.totalNumberOfItems == nil
    self.totalNumberOfItems = 0
  if self.totalInventorySaleValueMoney == nil
    self.totalInventorySaleValueMoney = nil
  return
StoreFrontInventoryStatistics._jinit = (self, storeFrontInterface) ->
  StoreFrontInventoryStatistics._init_fields(self)
  self.totalInventorySaleValueMoney = Money.new()
  inventoryEntityInterface = InventoryEntityFactory.getInstance()\getInventoryEntityInstance()
  itemVector = inventoryEntityInterface\getItems(storeFrontInterface)
  size = itemVector\size()
  for index = 0, size - 1
    itemInterface = itemVector\get(index)
    numberInStock = require('allbinary_java').number_value(tostring(itemInterface\getNumber()), 'intValue')
    self.totalNumberOfItems = self.totalNumberOfItems + numberInStock
    itemPriceMoney = itemInterface\getPrice()
    itemPriceMoney\multiply(numberInStock)
    self.totalInventorySaleValueMoney\add(tostring(itemPriceMoney))
  return self
StoreFrontInventoryStatistics.new = (...) ->
  self = setmetatable({}, StoreFrontInventoryStatistics)
  StoreFrontInventoryStatistics._jinit(self, ...)
  return self
StoreFrontInventoryStatistics.getNumber = =>
  return self.totalNumberOfItems
StoreFrontInventoryStatistics.getTotal = =>
  return self.totalInventorySaleValueMoney
StoreFrontInventoryStatistics.toHashMap = =>
  hashMap = StdUtil.getInstance()\createHashMap()
  hashMap\put(StoreFrontInventoryStatisticsData.getInstance().NUMBEROFITEMS, tostring(self\getNumber()))
  hashMap\put(StoreFrontInventoryStatisticsData.getInstance().TOTALVALUE, tostring(self\getTotal()))
  return hashMap
StoreFrontInventoryStatistics.toVector = =>
  return nil
StoreFrontInventoryStatistics.getKey = =>
  return nil
return StoreFrontInventoryStatistics

