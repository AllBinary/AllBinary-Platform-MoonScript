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
-- package org.allbinary.business.context.modules.storefront
StoreFrontView = {}
package.loaded['org.allbinary.business.context.modules.storefront.StoreFrontView'] = StoreFrontView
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
BasketData = java_lazy('org.allbinary.business.user.commerce.inventory.basket.BasketData')
DomNodeInterface = java_lazy('org.allbinary.data.tree.dom.DomNodeInterface')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
StoreFrontData = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontData')
StoreFrontInterface = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontInterface')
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
StoreFrontView.__index = StoreFrontView
StoreFrontView.className = 'StoreFrontView'
StoreFrontView.javaClassName = 'org.allbinary.business.context.modules.storefront.StoreFrontView'
StoreFrontView.java_implements = ' DomNodeInterface '
StoreFrontView.java_interfaces = ->
  return {DomNodeInterface}
StoreFrontView._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.storeFrontInterface == nil
    self.storeFrontInterface = nil
  return
StoreFrontView._jinit = (self, storeFrontInterface) ->
  StoreFrontView._init_fields(self)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    commonStrings = CommonStrings.getInstance()
    self.logUtil\putF(require('allbinary_java').to_string('Constructing: StoreFrontView for: ') .. require('allbinary_java').to_string(storeFrontInterface\getName()), self, commonStrings.GET_INSTANCE)
  self.storeFrontInterface = storeFrontInterface
  return self
StoreFrontView.new = (...) ->
  self = setmetatable({}, StoreFrontView)
  StoreFrontView._jinit(self, ...)
  return self
StoreFrontView.toXmlNode = (document) =>
  hashMap = self.storeFrontInterface\toHashMap()
  storeFrontData = StoreFrontData.getInstance()
  hashMap\put(storeFrontData.CURRENTHOMEHOSTNAME, self.storeFrontInterface\getCurrentHomeHostName())
  hashMap\put(storeFrontData.CURRENTHOMEHOSTNAMEPATH, self.storeFrontInterface\getCurrentHomeHostNamePath())
  hashMap\put(storeFrontData.CURRENTHOSTNAME, self.storeFrontInterface\getCurrentHostName())
  hashMap\put(storeFrontData.CURRENTHOSTNAMEPATH, self.storeFrontInterface\getCurrentHostNamePath())
  hashMap\put(BasketData.NAME, self.storeFrontInterface\getBasketName())
  node = ModDomHelper.createNameValueNodes(document, storeFrontData.NAME, hashMap)
  return node
return StoreFrontView

