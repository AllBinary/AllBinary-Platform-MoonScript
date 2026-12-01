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
-- package org.allbinary.business.context.modules.storefront.statistics.advertisements
StoreFrontAdvertisementsStatisticsView = {}
package.loaded['org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatisticsView'] = StoreFrontAdvertisementsStatisticsView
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
StoreFrontAdvertisementsStatisticsData = java_lazy('org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatisticsData')
StoreFrontAdvertisementsStatisticsInterface = java_lazy('org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatisticsInterface')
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
StoreFrontAdvertisementsStatisticsView.__index = StoreFrontAdvertisementsStatisticsView
StoreFrontAdvertisementsStatisticsView.className = 'StoreFrontAdvertisementsStatisticsView'
StoreFrontAdvertisementsStatisticsView.javaClassName = 'org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatisticsView'
StoreFrontAdvertisementsStatisticsView.java_implements = ' DomNodeInterface '
StoreFrontAdvertisementsStatisticsView.java_interfaces = ->
  return {DomNodeInterface}
StoreFrontAdvertisementsStatisticsView._init_fields = =>
  if self.storeFrontAdvertisementsStatisticsInterface == nil
    self.storeFrontAdvertisementsStatisticsInterface = nil
  return
StoreFrontAdvertisementsStatisticsView._jinit = (self, storeFrontAdvertisementsStatisticsInterface) ->
  StoreFrontAdvertisementsStatisticsView._init_fields(self)
  self.storeFrontAdvertisementsStatisticsInterface = storeFrontAdvertisementsStatisticsInterface
  return self
StoreFrontAdvertisementsStatisticsView.new = (...) ->
  self = setmetatable({}, StoreFrontAdvertisementsStatisticsView)
  StoreFrontAdvertisementsStatisticsView._jinit(self, ...)
  return self
StoreFrontAdvertisementsStatisticsView.toXmlNode = (document) =>
  hashMap = self.storeFrontAdvertisementsStatisticsInterface\toHashMap()
  node = ModDomHelper.createNameValueNodes(document, StoreFrontAdvertisementsStatisticsData.getInstance().NAME, hashMap)
  return node
return StoreFrontAdvertisementsStatisticsView

