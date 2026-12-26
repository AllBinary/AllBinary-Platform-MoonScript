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
StoreFrontOrdersHistoryStatistics.__index = StoreFrontOrdersHistoryStatistics
StoreFrontOrdersHistoryStatistics.className = 'StoreFrontOrdersHistoryStatistics'
StoreFrontOrdersHistoryStatistics.javaClassName = 'org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatistics'
StoreFrontOrdersHistoryStatistics.java_implements = ' StoreFrontOrdersHistoryStatisticsInterface '
StoreFrontOrdersHistoryStatistics.java_interfaces = ->
  return {StoreFrontOrdersHistoryStatisticsInterface}
StoreFrontOrdersHistoryStatistics._init_fields = =>
  if self.numberOfOrdersLong_pStoreFrontOrdersHistoryStatistics == nil
    self.numberOfOrdersLong_pStoreFrontOrdersHistoryStatistics = nil
  if self.subTotalMoney_pStoreFrontOrdersHistoryStatistics == nil
    self.subTotalMoney_pStoreFrontOrdersHistoryStatistics = nil
  if self.shippingCostMoney_pStoreFrontOrdersHistoryStatistics == nil
    self.shippingCostMoney_pStoreFrontOrdersHistoryStatistics = nil
  if self.taxesMoney_pStoreFrontOrdersHistoryStatistics == nil
    self.taxesMoney_pStoreFrontOrdersHistoryStatistics = nil
  if self.totalMoney_pStoreFrontOrdersHistoryStatistics == nil
    self.totalMoney_pStoreFrontOrdersHistoryStatistics = nil
  return
StoreFrontOrdersHistoryStatistics._jinit = (self, storeFrontInterface) ->
  StoreFrontOrdersHistoryStatistics._init_fields(self)
  self.subTotalMoney_pStoreFrontOrdersHistoryStatistics = Money.new()
  self.shippingCostMoney_pStoreFrontOrdersHistoryStatistics = Money.new()
  self.taxesMoney_pStoreFrontOrdersHistoryStatistics = Money.new()
  self.totalMoney_pStoreFrontOrdersHistoryStatistics = Money.new()
  orderHistoryEntityInterface = OrderHistoryEntityFactory.getInstance()
  orderHistoryInterfaceVector = orderHistoryEntityInterface\getStoreOrders(storeFrontInterface)
  numberOfOrders = 0
  orderHistoryInterface = nil
  size = orderHistoryInterfaceVector\size()
  for index = 0, size - 1
    orderHistoryInterface = orderHistoryInterfaceVector\get(index)
    numberOfOrders = numberOfOrders + 1
    self.subTotalMoney_pStoreFrontOrdersHistoryStatistics\add(orderHistoryInterface\getSubTotal())
    self.shippingCostMoney_pStoreFrontOrdersHistoryStatistics\add(orderHistoryInterface\getShippingCost())
    self.taxesMoney_pStoreFrontOrdersHistoryStatistics\add(orderHistoryInterface\getTaxes())
    self.totalMoney_pStoreFrontOrdersHistoryStatistics\add(orderHistoryInterface\getTotal())
  self.numberOfOrdersLong_pStoreFrontOrdersHistoryStatistics = numberOfOrders
  return self
StoreFrontOrdersHistoryStatistics.new = (...) ->
  self = setmetatable({}, StoreFrontOrdersHistoryStatistics)
  StoreFrontOrdersHistoryStatistics._jinit(self, ...)
  return self
StoreFrontOrdersHistoryStatistics.getNumberOfOrders = =>
  return self.numberOfOrdersLong_pStoreFrontOrdersHistoryStatistics
StoreFrontOrdersHistoryStatistics.getSubTotal = =>
  return self.subTotalMoney_pStoreFrontOrdersHistoryStatistics
StoreFrontOrdersHistoryStatistics.getShippingCost = =>
  return self.shippingCostMoney_pStoreFrontOrdersHistoryStatistics
StoreFrontOrdersHistoryStatistics.getTaxes = =>
  return self.taxesMoney_pStoreFrontOrdersHistoryStatistics
StoreFrontOrdersHistoryStatistics.getTotal = =>
  return self.totalMoney_pStoreFrontOrdersHistoryStatistics
StoreFrontOrdersHistoryStatistics.toHashMap = =>
  hashMap = StdUtil.getInstance()\createHashMap()
  storeFrontOrdersHistoryStatisticsData = StoreFrontOrdersHistoryStatisticsData.getInstance()
  hashMap\put(storeFrontOrdersHistoryStatisticsData.NUMBEROFORDERS, require('allbinary_java').to_string(self\getNumberOfOrders()))
  hashMap\put(storeFrontOrdersHistoryStatisticsData.SUBTOTAL, require('allbinary_java').to_string(self\getSubTotal()))
  hashMap\put(storeFrontOrdersHistoryStatisticsData.SHIPPINGCOST, require('allbinary_java').to_string(self\getShippingCost()))
  hashMap\put(storeFrontOrdersHistoryStatisticsData.TAXES, require('allbinary_java').to_string(self\getTaxes()))
  hashMap\put(storeFrontOrdersHistoryStatisticsData.TOTAL, require('allbinary_java').to_string(self\getTotal()))
  return hashMap
StoreFrontOrdersHistoryStatistics.toVector = =>
  return nil
StoreFrontOrdersHistoryStatistics.getKey = =>
  return nil
return StoreFrontOrdersHistoryStatistics

