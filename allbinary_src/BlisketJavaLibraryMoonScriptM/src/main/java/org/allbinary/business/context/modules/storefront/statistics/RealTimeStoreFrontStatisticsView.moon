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
RealTimeStoreFrontStatisticsView = {}
package.loaded['org.allbinary.business.context.modules.storefront.statistics.RealTimeStoreFrontStatisticsView'] = RealTimeStoreFrontStatisticsView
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
StoreFrontAdvertisementsStatisticsInterface = java_lazy('org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatisticsInterface')
StoreFrontAdvertisementsStatisticsView = java_lazy('org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatisticsView')
StoreFrontInventoryStatisticsInterface = java_lazy('org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsInterface')
StoreFrontInventoryStatisticsView = java_lazy('org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsView')
StoreFrontOrdersHistoryStatisticsInterface = java_lazy('org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsInterface')
StoreFrontOrdersHistoryStatisticsView = java_lazy('org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsView')
StoreFrontUsersStatisticsInterface = java_lazy('org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsInterface')
StoreFrontUsersStatisticsView = java_lazy('org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsView')
UserRole = java_lazy('org.allbinary.business.user.role.UserRole')
UserRoleFactory = java_lazy('org.allbinary.business.user.role.UserRoleFactory')
DomNodeInterface = java_lazy('org.allbinary.data.tree.dom.DomNodeInterface')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
StoreFrontStatisticsData = java_lazy('org.allbinary.business.context.modules.storefront.statistics.StoreFrontStatisticsData')
StoreFrontStatisticsInterface = java_lazy('org.allbinary.business.context.modules.storefront.statistics.StoreFrontStatisticsInterface')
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
RealTimeStoreFrontStatisticsView.__index = RealTimeStoreFrontStatisticsView
RealTimeStoreFrontStatisticsView.className = 'RealTimeStoreFrontStatisticsView'
RealTimeStoreFrontStatisticsView.javaClassName = 'org.allbinary.business.context.modules.storefront.statistics.RealTimeStoreFrontStatisticsView'
RealTimeStoreFrontStatisticsView.java_implements = ' DomNodeInterface '
RealTimeStoreFrontStatisticsView.java_interfaces = ->
  return {DomNodeInterface}
RealTimeStoreFrontStatisticsView._init_fields = =>
  if self.storeFrontStatisticsInterface == nil
    self.storeFrontStatisticsInterface = nil
  if self.userRole == nil
    self.userRole = nil
  return
RealTimeStoreFrontStatisticsView._jinit = (self, storeFrontStatisticsInterface, userRole) ->
  RealTimeStoreFrontStatisticsView._init_fields(self)
  self.storeFrontStatisticsInterface = storeFrontStatisticsInterface
  self.userRole = userRole
  return self
RealTimeStoreFrontStatisticsView.new = (...) ->
  self = setmetatable({}, RealTimeStoreFrontStatisticsView)
  RealTimeStoreFrontStatisticsView._jinit(self, ...)
  return self
RealTimeStoreFrontStatisticsView.toXmlNode = (document) =>
  node = document\createElement(StoreFrontStatisticsData.getInstance().NAME)
  storeFrontAdvertisementsStatisticsInterface = self.storeFrontStatisticsInterface\getAdvertisements()
  storeFrontAdvertisementsStatisticsDomNodeInterface = StoreFrontAdvertisementsStatisticsView.new(storeFrontAdvertisementsStatisticsInterface)
  node\appendChild(storeFrontAdvertisementsStatisticsDomNodeInterface\toXmlNode(document))
  storeFrontInventoryStatisticsInterface = self.storeFrontStatisticsInterface\getInventory()
  storeFrontInventoryStatisticsDomNodeInterface = StoreFrontInventoryStatisticsView.new(storeFrontInventoryStatisticsInterface)
  node\appendChild(storeFrontInventoryStatisticsDomNodeInterface\toXmlNode(document))
  storeFrontOrdersHistoryStatisticsInterface = self.storeFrontStatisticsInterface\getOrders()
  storeFrontOrdersHistoryStatisticsDomNodeInterface = StoreFrontOrdersHistoryStatisticsView.new(storeFrontOrdersHistoryStatisticsInterface)
  node\appendChild(storeFrontOrdersHistoryStatisticsDomNodeInterface\toXmlNode(document))
  if rawequal(self.userRole, UserRoleFactory.getInstance().ADMINISTRATOR)
    storeFrontUsersStatisticsInterface = self.storeFrontStatisticsInterface\getUsers()
    storeFrontUsersStatisticsDomNodeInterface = StoreFrontUsersStatisticsView.new(storeFrontUsersStatisticsInterface)
    node\appendChild(storeFrontUsersStatisticsDomNodeInterface\toXmlNode(document))
  return node
return RealTimeStoreFrontStatisticsView

