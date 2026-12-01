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
StoreFrontInventoryStatisticsView = {}
package.loaded['org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsView'] = StoreFrontInventoryStatisticsView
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
DomNodeInterface = java_lazy('org.allbinary.data.tree.dom.DomNodeInterface')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
StoreFrontInventoryStatisticsData = java_lazy('org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsData')
StoreFrontInventoryStatisticsInterface = java_lazy('org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsInterface')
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
StoreFrontInventoryStatisticsView.__index = StoreFrontInventoryStatisticsView
StoreFrontInventoryStatisticsView.className = 'StoreFrontInventoryStatisticsView'
StoreFrontInventoryStatisticsView.javaClassName = 'org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsView'
StoreFrontInventoryStatisticsView.java_implements = ' DomNodeInterface '
StoreFrontInventoryStatisticsView.java_interfaces = ->
  return {DomNodeInterface}
StoreFrontInventoryStatisticsView._init_fields = =>
  if self.storeFrontInventoryStatisticsInterface == nil
    self.storeFrontInventoryStatisticsInterface = nil
  return
StoreFrontInventoryStatisticsView._jinit = (self, storeFrontInventoryStatisticsInterface) ->
  StoreFrontInventoryStatisticsView._init_fields(self)
  self.storeFrontInventoryStatisticsInterface = storeFrontInventoryStatisticsInterface
  return self
StoreFrontInventoryStatisticsView.new = (...) ->
  self = setmetatable({}, StoreFrontInventoryStatisticsView)
  StoreFrontInventoryStatisticsView._jinit(self, ...)
  return self
StoreFrontInventoryStatisticsView.toXmlNode = (document) =>
  hashMap = self.storeFrontInventoryStatisticsInterface\toHashMap()
  node = ModDomHelper.createNameValueNodes(document, StoreFrontInventoryStatisticsData.getInstance().NAME, hashMap)
  return node
return StoreFrontInventoryStatisticsView

