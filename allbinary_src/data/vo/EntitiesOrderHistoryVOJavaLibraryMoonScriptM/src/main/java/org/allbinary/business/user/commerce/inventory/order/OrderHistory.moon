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
OrderHistory = {}
package.loaded['org.allbinary.business.user.commerce.inventory.order.OrderHistory'] = OrderHistory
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
Date = java_lazy('java.util.Date')
HashMap = java_lazy('java.util.HashMap')
Set = java_lazy('java.util.Set')
StoreFrontData = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontData')
EntryData = java_lazy('org.allbinary.business.entry.EntryData')
UserData = java_lazy('org.allbinary.business.user.UserData')
BillingAddressData = java_lazy('org.allbinary.business.user.address.BillingAddressData')
ShippingAddressData = java_lazy('org.allbinary.business.user.address.ShippingAddressData')
StreetAddress = java_lazy('org.allbinary.business.user.address.StreetAddress')
BasketInterface = java_lazy('org.allbinary.business.user.commerce.inventory.basket.BasketInterface')
Money = java_lazy('org.allbinary.business.user.commerce.money.Money')
MoneyException = java_lazy('org.allbinary.business.user.commerce.money.MoneyException')
Payment = java_lazy('org.allbinary.business.user.commerce.money.payment.Payment')
PaymentData = java_lazy('org.allbinary.business.user.commerce.money.payment.PaymentData')
ShippingMethodData = java_lazy('org.allbinary.business.user.commerce.shipping.ShippingMethodData')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
Order = require('org.allbinary.business.user.commerce.inventory.order.Order')
OrderHistoryInterface = require('org.allbinary.business.user.commerce.inventory.order.OrderHistoryInterface')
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
local java_super_init
java_super_init = (base, self, ...) ->
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  typed = (self, ...) ->
    if test == nil or test(...)
      return override(self, ...)
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return override(self, ...)
    return inherited(self, ...)
  class_jm[mangled] = typed
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
local java_super
java_super = (class_jm, name, count) ->
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method != nil
      return method
    method = rawget(current, name)
    if method != nil and method != rawget(current, name .. '__jdispatcher')
      return method
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  return class_jm[name]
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
OrderHistory.__index = OrderHistory
OrderHistory.className = 'OrderHistory'
OrderHistory.javaClassName = 'org.allbinary.business.user.commerce.inventory.order.OrderHistory'
setmetatable(OrderHistory, {__index: Order})
OrderHistory.java_implements = ' OrderHistoryInterface '
OrderHistory.java_interfaces = ->
  return {OrderHistoryInterface}
OrderHistory._init_fields = =>
  if self.userName == nil
    self.userName = nil
  if self.shippingAddress == nil
    self.shippingAddress = nil
  if self.billingAddress == nil
    self.billingAddress = nil
  if self.payment == nil
    self.payment = nil
  if self.shipDate == nil
    self.shipDate = nil
  if self.orderDate == nil
    self.orderDate = nil
  if self.transDate == nil
    self.transDate = nil
  if self.cancelDate == nil
    self.cancelDate = nil
  if self.status == nil
    self.status = nil
  if self.subTotal == nil
    self.subTotal = nil
  if self.shippingCost == nil
    self.shippingCost = nil
  if self.taxes == nil
    self.taxes = nil
  if self.total == nil
    self.total = nil
  return
OrderHistory._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 1
    return OrderHistory._new1(self, ...)
  elseif count == 2
    return OrderHistory._new2(self, ...)
  error('No constructor of OrderHistory takes ' .. count .. ' arguments')
  return
OrderHistory.new = (...) ->
  self = setmetatable({}, OrderHistory)
  OrderHistory._jinit(self, ...)
  return self
OrderHistory._new2 = (self, ...) ->
  java_a1, java_a2 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'BasketInterface')) and (java_a2 == nil or java_is(java_a2, 'OrderHistory'))
    return OrderHistory._new2_1(self, ...)
  return OrderHistory._new2_2(self, ...)
OrderHistory._new1 = (self, basketInterface) ->
  java_super_init(Order, self, basketInterface)
  OrderHistory._init_fields(self)
  return self
OrderHistory._new2_1 = (self, basketInterface, orderHistory) ->
  java_super_init(Order, self, orderHistory\getStoreName(), basketInterface, orderHistory\getId(), orderHistory\getShippingMethod(), orderHistory\getSpecial(), orderHistory\getPaymentMethod())
  OrderHistory._init_fields(self)
  self.userName = orderHistory\getUserName()
  self.shippingAddress = orderHistory\getShippingAddress()
  self.billingAddress = orderHistory\getBillingAddress()
  self.payment = orderHistory\getPaymentInfo()
  self.shipDate = orderHistory\getShipDate()
  self.orderDate = orderHistory\getOrderDate()
  self.transDate = orderHistory\getTransDate()
  self.cancelDate = orderHistory\getCancelDate()
  self.status = orderHistory\getStatus()
  self.subTotal = orderHistory\getSubTotal()
  self.shippingCost = orderHistory\getShippingCost()
  self.taxes = orderHistory\getTaxes()
  self.total = orderHistory\getTotal()
  java_super(Order, 'setUserComments', 1)(self, orderHistory\getUserComments())
  java_super(Order, 'setUserCancelComments', 1)(self, orderHistory\getUserCancelComments())
  java_super(Order, 'setStoreComments', 1)(self, orderHistory\getStoreComments())
  java_super(Order, 'setStoreCancelComments', 1)(self, orderHistory\getStoreCancelComments())
  return self
OrderHistory._new2_2 = (self, basketInterface, orderHistoryHashMap) ->
  java_super_init(Order, self, orderHistoryHashMap\get(StoreFrontData.getInstance().NAME), basketInterface, orderHistoryHashMap\get(OrderData.ID), orderHistoryHashMap\get(ShippingMethodData.NAME), orderHistoryHashMap\get(EntryData.getInstance().SPECIAL), orderHistoryHashMap\get(PaymentData.METHOD))
  OrderHistory._init_fields(self)
  self.shippingAddress = StreetAddress.new(orderHistoryHashMap\get(ShippingAddressData.NAME), orderHistoryHashMap\get(ShippingAddressData.STREET), orderHistoryHashMap\get(ShippingAddressData.CITY), orderHistoryHashMap\get(ShippingAddressData.STATE), orderHistoryHashMap\get(ShippingAddressData.CODE), orderHistoryHashMap\get(ShippingAddressData.COUNTRY))
  self.billingAddress = StreetAddress.new(orderHistoryHashMap\get(BillingAddressData.NAME), orderHistoryHashMap\get(BillingAddressData.STREET), orderHistoryHashMap\get(BillingAddressData.CITY), orderHistoryHashMap\get(BillingAddressData.STATE), orderHistoryHashMap\get(BillingAddressData.CODE), orderHistoryHashMap\get(BillingAddressData.COUNTRY))
  self.payment = Payment.new(orderHistoryHashMap)
  self.userName = orderHistoryHashMap\get(UserData.USERNAME)
  self.orderDate = orderHistoryHashMap\get(OrderHistoryData.ORDERDATE)
  self.shipDate = orderHistoryHashMap\get(OrderHistoryData.SHIPPEDDATE)
  self.transDate = orderHistoryHashMap\get(OrderHistoryData.TRANSDATE)
  self.cancelDate = orderHistoryHashMap\get(OrderHistoryData.CANCELDATE)
  self.status = orderHistoryHashMap\get(OrderHistoryData.STATUS)
  self.subTotal = Money.new(orderHistoryHashMap\get(OrderHistoryData.SUBTOTAL))
  self.total = Money.new(orderHistoryHashMap\get(OrderHistoryData.TOTAL))
  self.shippingCost = Money.new(orderHistoryHashMap\get(OrderHistoryData.SHIPPINGCOST))
  self.taxes = Money.new(orderHistoryHashMap\get(OrderHistoryData.TAX))
  java_super(Order, 'setUserComments', 1)(self, orderHistoryHashMap\get(OrderData.CUSTOMERCOMMENT))
  java_super(Order, 'setUserCancelComments', 1)(self, orderHistoryHashMap\get(OrderData.CUSTOMERCANCELCOMMENT))
  java_super(Order, 'setStoreComments', 1)(self, orderHistoryHashMap\get(OrderData.STORECOMMENT))
  java_super(Order, 'setStoreCancelComments', 1)(self, orderHistoryHashMap\get(OrderData.STORECANCELCOMMENT))
  return self
OrderHistory.setUserName = (value) =>
  self.userName = value
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(OrderHistory, 'setUserName', 1, jm_fn_3)
OrderHistory.setDefaultShippingAddress = (shippingAddress) =>
  self.shippingAddress = shippingAddress
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'StreetAddress'))
  java_overload(OrderHistory, 'setDefaultShippingAddress', 1, jm_fn_4)
OrderHistory.setBillingAddress = (billingAddress) =>
  self.billingAddress = billingAddress
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'StreetAddress'))
  java_overload(OrderHistory, 'setBillingAddress', 1, jm_fn_5)
OrderHistory.setPaymentInfo = (payment) =>
  self.payment = payment
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Payment'))
  java_overload(OrderHistory, 'setPaymentInfo', 1, jm_fn_6)
OrderHistory.setShipDate = (value) =>
  self.shipDate = value
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(OrderHistory, 'setShipDate', 1, jm_fn_7)
OrderHistory.setOrderDate = (value) =>
  self.orderDate = value
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(OrderHistory, 'setOrderDate', 1, jm_fn_8)
OrderHistory.setTransDate = (value) =>
  self.transDate = value
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(OrderHistory, 'setTransDate', 1, jm_fn_9)
OrderHistory.setCancelDate = (value) =>
  self.cancelDate = value
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(OrderHistory, 'setCancelDate', 1, jm_fn_10)
OrderHistory.setStatus = (value) =>
  self.status = value
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(OrderHistory, 'setStatus', 1, jm_fn_11)
OrderHistory.setSubTotal = (value) =>
  self.subTotal = value
  return
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Money'))
  java_overload(OrderHistory, 'setSubTotal', 1, jm_fn_12)
OrderHistory.setShippingCost = (value) =>
  self.shippingCost = value
  return
do
  jm_fn_13 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Money'))
  java_overload(OrderHistory, 'setShippingCost', 1, jm_fn_13)
OrderHistory.setTaxes = (value) =>
  self.taxes = value
  return
do
  jm_fn_14 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Money'))
  java_overload(OrderHistory, 'setTaxes', 1, jm_fn_14)
OrderHistory.setTotal = (value) =>
  self.total = value
  return
do
  jm_fn_15 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Money'))
  java_overload(OrderHistory, 'setTotal', 1, jm_fn_15)
OrderHistory.getUserName = =>
  return self.userName
java_overload(OrderHistory, 'getUserName', 0)
OrderHistory.getShippingAddress = =>
  return self.shippingAddress
java_overload(OrderHistory, 'getShippingAddress', 0)
OrderHistory.getBillingAddress = =>
  return self.billingAddress
java_overload(OrderHistory, 'getBillingAddress', 0)
OrderHistory.getPaymentInfo = =>
  return self.payment
java_overload(OrderHistory, 'getPaymentInfo', 0)
OrderHistory.getShipDate = =>
  return self.shipDate
java_overload(OrderHistory, 'getShipDate', 0)
OrderHistory.getOrderDate = =>
  return self.orderDate
java_overload(OrderHistory, 'getOrderDate', 0)
OrderHistory.getTransDate = =>
  return self.transDate
java_overload(OrderHistory, 'getTransDate', 0)
OrderHistory.getCancelDate = =>
  return self.cancelDate
java_overload(OrderHistory, 'getCancelDate', 0)
OrderHistory.getStatus = =>
  return self.status
java_overload(OrderHistory, 'getStatus', 0)
OrderHistory.getSubTotal = =>
  return self.subTotal
java_overload(OrderHistory, 'getSubTotal', 0)
OrderHistory.getShippingCost = =>
  return self.shippingCost
java_overload(OrderHistory, 'getShippingCost', 0)
OrderHistory.getTaxes = =>
  return self.taxes
java_overload(OrderHistory, 'getTaxes', 0)
OrderHistory.getTotal = =>
  return self.total
java_overload(OrderHistory, 'getTotal', 0)
OrderHistory.toHashMap = =>
  hashMap = StdUtil.getInstance()\createHashMap()
  hashMap\put(UserData.USERNAME, self.userName)
  hashMap\put(OrderHistoryData.ORDERDATE, self.orderDate)
  hashMap\put(OrderHistoryData.SHIPPEDDATE, self.shipDate)
  hashMap\put(OrderHistoryData.TRANSDATE, self.transDate)
  hashMap\put(OrderHistoryData.CANCELDATE, self.cancelDate)
  hashMap\put(OrderHistoryData.ORDERDATEFORMATTED, tostring(Date.new(require('allbinary_java').number_value(self.orderDate, 'longValue'))))
  hashMap\put(OrderHistoryData.SHIPPEDDATEFORMATTED, tostring(Date.new(require('allbinary_java').number_value(self.shipDate, 'longValue'))))
  hashMap\put(OrderHistoryData.TRANSDATEFORMATTED, tostring(Date.new(require('allbinary_java').number_value(self.transDate, 'longValue'))))
  hashMap\put(OrderHistoryData.CANCELDATEFORMATTED, tostring(Date.new(require('allbinary_java').number_value(self.cancelDate, 'longValue'))))
  hashMap\put(OrderHistoryData.STATUS, self.status)
  hashMap\put(OrderHistoryData.SUBTOTAL, tostring(self.subTotal))
  hashMap\put(OrderHistoryData.TOTAL, tostring(self.total))
  hashMap\put(OrderHistoryData.SHIPPINGCOST, tostring(self.shippingCost))
  hashMap\put(OrderHistoryData.TAX, tostring(self.taxes))
  return hashMap
java_overload(OrderHistory, 'toHashMap', 0)
OrderHistory.toXmlNode = (document) =>
  hashMap = self\toHashMap()
  keySet = hashMap\keySet()
  keyArray = keySet\toArray()
  size = (keyArray.n or (#keyArray))
  node = document\createElement(OrderHistoryData.ORDERHISTORY)
  node\appendChild(java_super(Order, 'toXmlNode', 1)(self, document))
  billingAddressNode = document\createElement(BillingAddressData.BILLINGADDRESS)
  billingAddressNode\appendChild(self.billingAddress\toXmlNode(document))
  shippingAddressNode = document\createElement(ShippingAddressData.SHIPPINGADDRESS)
  shippingAddressNode\appendChild(self.shippingAddress\toXmlNode(document))
  node\appendChild(billingAddressNode)
  node\appendChild(shippingAddressNode)
  node\appendChild(self.payment\toXmlNode(document))
  for i = 0, size - 1
    name = keyArray[i + 1]
    value = hashMap\get(name)
    value = StringUtil.getInstance()\getNonNull(value)
    node\appendChild(ModDomHelper.createNameValueNodes(document, name, value))
  return node
do
  jm_fn_16 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(OrderHistory, 'toXmlNode', 1, jm_fn_16)
OrderHistory.getPaymentMethod = =>
  return java_super(Order, 'getPaymentMethod', 0)(self)
java_overload(OrderHistory, 'getPaymentMethod', 0)
return OrderHistory

