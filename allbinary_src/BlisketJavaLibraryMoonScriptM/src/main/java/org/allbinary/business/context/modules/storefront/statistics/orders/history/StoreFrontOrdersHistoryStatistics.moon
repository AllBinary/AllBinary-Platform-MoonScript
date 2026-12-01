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
-- package org.allbinary.business.context.modules.storefront.statistics.orders.history
StoreFrontOrdersHistoryStatistics = {}
package.loaded['org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatistics'] = StoreFrontOrdersHistoryStatistics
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
OrderHistoryInterface = java_lazy('org.allbinary.business.user.commerce.inventory.order.OrderHistoryInterface')
Money = java_lazy('org.allbinary.business.user.commerce.money.Money')
OrderHistoryEntityFactory = java_lazy('org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityFactory')
OrderHistoryEntityInterface = java_lazy('org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityInterface')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
StoreFrontOrdersHistoryStatisticsInterface = require('org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsInterface')
StoreFrontOrdersHistoryStatisticsData = java_lazy('org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsData')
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
StoreFrontOrdersHistoryStatistics.__index = StoreFrontOrdersHistoryStatistics
StoreFrontOrdersHistoryStatistics.className = 'StoreFrontOrdersHistoryStatistics'
StoreFrontOrdersHistoryStatistics.javaClassName = 'org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatistics'
StoreFrontOrdersHistoryStatistics.java_implements = ' StoreFrontOrdersHistoryStatisticsInterface '
StoreFrontOrdersHistoryStatistics.java_interfaces = ->
  return {StoreFrontOrdersHistoryStatisticsInterface}
StoreFrontOrdersHistoryStatistics._init_fields = =>
  if self.numberOfOrdersLong == nil
    self.numberOfOrdersLong = nil
  if self.subTotalMoney == nil
    self.subTotalMoney = nil
  if self.shippingCostMoney == nil
    self.shippingCostMoney = nil
  if self.taxesMoney == nil
    self.taxesMoney = nil
  if self.totalMoney == nil
    self.totalMoney = nil
  return
StoreFrontOrdersHistoryStatistics._jinit = (self, storeFrontInterface) ->
  StoreFrontOrdersHistoryStatistics._init_fields(self)
  self.subTotalMoney = Money.new()
  self.shippingCostMoney = Money.new()
  self.taxesMoney = Money.new()
  self.totalMoney = Money.new()
  orderHistoryEntityInterface = OrderHistoryEntityFactory.getInstance()
  orderHistoryInterfaceVector = orderHistoryEntityInterface\getStoreOrders(storeFrontInterface)
  numberOfOrders = 0
  orderHistoryInterface = nil
  size = orderHistoryInterfaceVector\size()
  for index = 0, size - 1
    orderHistoryInterface = orderHistoryInterfaceVector\get(index)
    numberOfOrders = numberOfOrders + 1
    self.subTotalMoney\add(orderHistoryInterface\getSubTotal())
    self.shippingCostMoney\add(orderHistoryInterface\getShippingCost())
    self.taxesMoney\add(orderHistoryInterface\getTaxes())
    self.totalMoney\add(orderHistoryInterface\getTotal())
  self.numberOfOrdersLong = numberOfOrders
  return self
StoreFrontOrdersHistoryStatistics.new = (...) ->
  self = setmetatable({}, StoreFrontOrdersHistoryStatistics)
  StoreFrontOrdersHistoryStatistics._jinit(self, ...)
  return self
StoreFrontOrdersHistoryStatistics.getNumberOfOrders = =>
  return self.numberOfOrdersLong
StoreFrontOrdersHistoryStatistics.getSubTotal = =>
  return self.subTotalMoney
StoreFrontOrdersHistoryStatistics.getShippingCost = =>
  return self.shippingCostMoney
StoreFrontOrdersHistoryStatistics.getTaxes = =>
  return self.taxesMoney
StoreFrontOrdersHistoryStatistics.getTotal = =>
  return self.totalMoney
StoreFrontOrdersHistoryStatistics.toHashMap = =>
  hashMap = StdUtil.getInstance()\createHashMap()
  storeFrontOrdersHistoryStatisticsData = StoreFrontOrdersHistoryStatisticsData.getInstance()
  hashMap\put(storeFrontOrdersHistoryStatisticsData.NUMBEROFORDERS, tostring(self\getNumberOfOrders()))
  hashMap\put(storeFrontOrdersHistoryStatisticsData.SUBTOTAL, tostring(self\getSubTotal()))
  hashMap\put(storeFrontOrdersHistoryStatisticsData.SHIPPINGCOST, tostring(self\getShippingCost()))
  hashMap\put(storeFrontOrdersHistoryStatisticsData.TAXES, tostring(self\getTaxes()))
  hashMap\put(storeFrontOrdersHistoryStatisticsData.TOTAL, tostring(self\getTotal()))
  return hashMap
StoreFrontOrdersHistoryStatistics.toVector = =>
  return nil
StoreFrontOrdersHistoryStatistics.getKey = =>
  return nil
return StoreFrontOrdersHistoryStatistics

