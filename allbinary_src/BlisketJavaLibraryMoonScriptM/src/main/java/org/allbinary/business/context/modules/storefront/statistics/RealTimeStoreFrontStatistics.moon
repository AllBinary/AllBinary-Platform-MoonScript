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
-- package org.allbinary.business.context.modules.storefront.statistics
RealTimeStoreFrontStatistics = {}
package.loaded['org.allbinary.business.context.modules.storefront.statistics.RealTimeStoreFrontStatistics'] = RealTimeStoreFrontStatistics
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
StoreFrontInterface = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontInterface')
StoreFrontAdvertisementsStatistics = java_lazy('org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatistics')
StoreFrontAdvertisementsStatisticsInterface = java_lazy('org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatisticsInterface')
StoreFrontInventoryStatistics = java_lazy('org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatistics')
StoreFrontInventoryStatisticsInterface = java_lazy('org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsInterface')
StoreFrontOrdersHistoryStatistics = java_lazy('org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatistics')
StoreFrontOrdersHistoryStatisticsInterface = java_lazy('org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsInterface')
StoreFrontUsersStatistics = java_lazy('org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatistics')
StoreFrontUsersStatisticsInterface = java_lazy('org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsInterface')
StoreFrontStatisticsInterface = require('org.allbinary.business.context.modules.storefront.statistics.StoreFrontStatisticsInterface')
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
RealTimeStoreFrontStatistics.__index = RealTimeStoreFrontStatistics
RealTimeStoreFrontStatistics.className = 'RealTimeStoreFrontStatistics'
RealTimeStoreFrontStatistics.javaClassName = 'org.allbinary.business.context.modules.storefront.statistics.RealTimeStoreFrontStatistics'
RealTimeStoreFrontStatistics.java_implements = ' StoreFrontStatisticsInterface '
RealTimeStoreFrontStatistics.java_interfaces = ->
  return {StoreFrontStatisticsInterface}
RealTimeStoreFrontStatistics._init_fields = =>
  if self.storeFrontAdvertisementsStatisticsInterface == nil
    self.storeFrontAdvertisementsStatisticsInterface = nil
  if self.storeFrontUsersStatisticsInterface == nil
    self.storeFrontUsersStatisticsInterface = nil
  if self.storeFrontInventoryStatisticsInterface == nil
    self.storeFrontInventoryStatisticsInterface = nil
  if self.storeFrontOrderHistoryStatisticsInterface == nil
    self.storeFrontOrderHistoryStatisticsInterface = nil
  return
RealTimeStoreFrontStatistics._jinit = (self, storeFrontInterface) ->
  RealTimeStoreFrontStatistics._init_fields(self)
  self.storeFrontAdvertisementsStatisticsInterface = StoreFrontAdvertisementsStatistics.new(storeFrontInterface)
  self.storeFrontUsersStatisticsInterface = StoreFrontUsersStatistics.new(storeFrontInterface)
  self.storeFrontInventoryStatisticsInterface = StoreFrontInventoryStatistics.new(storeFrontInterface)
  self.storeFrontOrderHistoryStatisticsInterface = StoreFrontOrdersHistoryStatistics.new(storeFrontInterface)
  return self
RealTimeStoreFrontStatistics.new = (...) ->
  self = setmetatable({}, RealTimeStoreFrontStatistics)
  RealTimeStoreFrontStatistics._jinit(self, ...)
  return self
RealTimeStoreFrontStatistics.getAdvertisements = =>
  return self.storeFrontAdvertisementsStatisticsInterface
RealTimeStoreFrontStatistics.getUsers = =>
  return self.storeFrontUsersStatisticsInterface
RealTimeStoreFrontStatistics.getInventory = =>
  return self.storeFrontInventoryStatisticsInterface
RealTimeStoreFrontStatistics.getOrders = =>
  return self.storeFrontOrderHistoryStatisticsInterface
return RealTimeStoreFrontStatistics

