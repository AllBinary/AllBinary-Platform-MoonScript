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
-- package org.allbinary.business.user.commerce.inventory.order
Order = {}
package.loaded['org.allbinary.business.user.commerce.inventory.order.Order'] = Order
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
StoreFrontData = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontData')
StoreFrontInterface = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontInterface')
EntryData = java_lazy('org.allbinary.business.entry.EntryData')
BasketInterface = java_lazy('org.allbinary.business.user.commerce.inventory.basket.BasketInterface')
PaymentData = java_lazy('org.allbinary.business.user.commerce.money.payment.PaymentData')
ShippingMethodData = java_lazy('org.allbinary.business.user.commerce.shipping.ShippingMethodData')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
OrderInterface = require('org.allbinary.business.user.commerce.inventory.order.OrderInterface')
OrderData = java_lazy('org.allbinary.business.user.commerce.inventory.order.OrderData')
OrderHistoryData = java_lazy('org.allbinary.business.user.commerce.inventory.order.OrderHistoryData')
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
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
Order.__index = Order
Order.className = 'Order'
Order.javaClassName = 'org.allbinary.business.user.commerce.inventory.order.Order'
Order.java_implements = ' OrderInterface Serializable '
Order.java_interfaces = ->
  return {OrderInterface, Serializable}
Order._init_fields = =>
  if self.basket == nil
    self.basket = nil
  if self.paymentMethod == nil
    self.paymentMethod = nil
  if self.shippingType == nil
    self.shippingType = nil
  if self.storeName == nil
    self.storeName = nil
  if self.special == nil
    self.special = nil
  if self.id == nil
    self.id = nil
  if self.userComment == nil
    self.userComment = nil
  if self.userCancelComment == nil
    self.userCancelComment = nil
  if self.storeComment == nil
    self.storeComment = nil
  if self.storeCancelComment == nil
    self.storeCancelComment = nil
  return
Order._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 1
    return Order._new1(self, ...)
  elseif count == 6
    return Order._new6(self, ...)
  error('No constructor of Order takes ' .. count .. ' arguments')
  return
Order.new = (...) ->
  self = setmetatable({}, Order)
  Order._jinit(self, ...)
  return self
Order._new1 = (self, basket) ->
  Order._init_fields(self)
  self.basket = basket
  self.id = nil
  self.shippingType = StringUtil.getInstance().EMPTY_STRING
  return self
Order._new6 = (self, storeName, basket, id, shippingType, special, paymentMethod) ->
  Order._init_fields(self)
  self.storeName = storeName
  self.basket = basket
  self.id = id
  self.shippingType = shippingType
  self.special = special
  self.paymentMethod = paymentMethod
  return self
Order.isIdValid = =>
  if rawequal(self\getId(), nil) or rawequal(self\getId()\compareTo(StringUtil.getInstance().EMPTY_STRING), 0) or self\getId()\length() > OrderHistoryData.MAXIDLEN or (not (StringValidationUtil.getInstance()\isNumber(self\getId())))
    return false
  return true
Order.isValid = =>
  return true
Order.getIdValidationInfo = =>
  EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING
  if rawequal(self\getId(), nil) or rawequal(self\getId()\compareTo(EMPTY_STRING), 0) or self\getId()\length() > OrderHistoryData.MAXIDLEN or (not (StringValidationUtil.getInstance()\isNumber(self\getId())))
    return require('allbinary_java').to_string(require('allbinary_java').to_string('Please enter a valid order Id < ') .. require('allbinary_java').to_string(OrderHistoryData.MAXIDLEN)) .. require('allbinary_java').to_string(' digits in length.<br>')
  return EMPTY_STRING
Order.setShippingMethod = (shippingType) =>
  self.shippingType = shippingType
  return
Order.setPaymentMethod = (value) =>
  self.paymentMethod = value
  return
Order.setSpecial = (special) =>
  self.special = special
  return
Order.setId = (value) =>
  self.id = value
  return
Order.setStoreName = (value) =>
  self.storeName = value
  return
Order.setUserComments = (value) =>
  self.userComment = value
  return
Order.setUserCancelComments = (value) =>
  self.userCancelComment = value
  return
Order.setStoreComments = (value) =>
  self.storeComment = value
  return
Order.setStoreCancelComments = (value) =>
  self.storeCancelComment = value
  return
Order.getBasket = =>
  return self.basket
Order.getShippingMethod = =>
  return self.shippingType
Order.getPaymentMethod = =>
  return self.paymentMethod
Order.getSpecial = =>
  return self.special
Order.getId = =>
  return self.id
Order.getStoreName = =>
  return self.storeName
Order.getUserComments = =>
  return self.userComment
Order.getUserCancelComments = =>
  return self.userCancelComment
Order.getStoreComments = =>
  return self.storeComment
Order.getStoreCancelComments = =>
  return self.storeCancelComment
Order.reviewOrder = (paymentMethod) =>
  return 'Create your own Order.reviewOrder'
Order.viewOrder = (paymentMethod) =>
  return 'Create your own Order.viewOrder'
Order.emailOrder = (userName, paymentMethod, storeFrontInterface) =>
  return 'Create your own Order.emailOrder'
Order.toHashMapOrder = =>
  hashMap = StdUtil.getInstance()\createHashMap()
  hashMap\put(PaymentData.METHOD, self.paymentMethod)
  hashMap\put(ShippingMethodData.NAME, self.shippingType)
  hashMap\put(StoreFrontData.getInstance().NAME, self.storeName)
  hashMap\put(EntryData.getInstance().SPECIAL, self.special)
  hashMap\put(OrderData.ID, self.id)
  hashMap\put(OrderData.CUSTOMERCOMMENT, self.userComment)
  hashMap\put(OrderData.CUSTOMERCANCELCOMMENT, self.userCancelComment)
  hashMap\put(OrderData.STORECOMMENT, self.storeComment)
  hashMap\put(OrderData.STORECANCELCOMMENT, self.storeCancelComment)
  return hashMap
Order.toXmlNode = (document) =>
  hashMap = self\toHashMapOrder()
  keySet = hashMap\keySet()
  keyArray = keySet\toArray()
  size = (keyArray.n or (#keyArray))
  node = document\createElement(OrderData.ORDER)
  for i = 0, size - 1
    name = keyArray[i + 1]
    value = hashMap\get(name)
    value = StringUtil.getInstance()\getNonNull(value)
    node\appendChild(ModDomHelper.createNameValueNodes(document, name, value))
  return node
return Order

