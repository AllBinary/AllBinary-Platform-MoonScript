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
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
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
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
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
java_super_found = setmetatable({}, {__mode: 'k'})
local java_super
java_super = (class_jm, name, count) ->
  byName = java_super_found[class_jm]
  byCount = byName and byName[name]
  found = byCount and byCount[count]
  if found != nil
    return found
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method == nil
      method = rawget(current, name)
      if method != nil and method == rawget(current, name .. '__jdispatcher')
        method = nil
    if method != nil
      found = method
      break
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  if found == nil
    return class_jm[name]
  if byName == nil
    byName = {}
    java_super_found[class_jm] = byName
  if byCount == nil
    byCount = {}
    byName[name] = byCount
  byCount[count] = found
  return found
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
OrderHistory.__index = OrderHistory
OrderHistory.className = 'OrderHistory'
OrderHistory.javaClassName = 'org.allbinary.business.user.commerce.inventory.order.OrderHistory'
setmetatable(OrderHistory, {__index: Order})
OrderHistory.java_implements = ' OrderHistoryInterface '
OrderHistory.java_interfaces = ->
  return {OrderHistoryInterface}
OrderHistory._init_fields = =>
  if self.userName_pOrderHistory == nil
    self.userName_pOrderHistory = nil
  if self.shippingAddress_pOrderHistory == nil
    self.shippingAddress_pOrderHistory = nil
  if self.billingAddress_pOrderHistory == nil
    self.billingAddress_pOrderHistory = nil
  if self.payment_pOrderHistory == nil
    self.payment_pOrderHistory = nil
  if self.shipDate_pOrderHistory == nil
    self.shipDate_pOrderHistory = nil
  if self.orderDate_pOrderHistory == nil
    self.orderDate_pOrderHistory = nil
  if self.transDate_pOrderHistory == nil
    self.transDate_pOrderHistory = nil
  if self.cancelDate_pOrderHistory == nil
    self.cancelDate_pOrderHistory = nil
  if self.status_pOrderHistory == nil
    self.status_pOrderHistory = nil
  if self.subTotal_pOrderHistory == nil
    self.subTotal_pOrderHistory = nil
  if self.shippingCost_pOrderHistory == nil
    self.shippingCost_pOrderHistory = nil
  if self.taxes_pOrderHistory == nil
    self.taxes_pOrderHistory = nil
  if self.total_pOrderHistory == nil
    self.total_pOrderHistory = nil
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
  self.userName_pOrderHistory = orderHistory\getUserName()
  self.shippingAddress_pOrderHistory = orderHistory\getShippingAddress()
  self.billingAddress_pOrderHistory = orderHistory\getBillingAddress()
  self.payment_pOrderHistory = orderHistory\getPaymentInfo()
  self.shipDate_pOrderHistory = orderHistory\getShipDate()
  self.orderDate_pOrderHistory = orderHistory\getOrderDate()
  self.transDate_pOrderHistory = orderHistory\getTransDate()
  self.cancelDate_pOrderHistory = orderHistory\getCancelDate()
  self.status_pOrderHistory = orderHistory\getStatus()
  self.subTotal_pOrderHistory = orderHistory\getSubTotal()
  self.shippingCost_pOrderHistory = orderHistory\getShippingCost()
  self.taxes_pOrderHistory = orderHistory\getTaxes()
  self.total_pOrderHistory = orderHistory\getTotal()
  java_super(Order, 'setUserComments', 1)(self, orderHistory\getUserComments())
  java_super(Order, 'setUserCancelComments', 1)(self, orderHistory\getUserCancelComments())
  java_super(Order, 'setStoreComments', 1)(self, orderHistory\getStoreComments())
  java_super(Order, 'setStoreCancelComments', 1)(self, orderHistory\getStoreCancelComments())
  return self
OrderHistory._new2_2 = (self, basketInterface, orderHistoryHashMap) ->
  java_super_init(Order, self, orderHistoryHashMap\get(StoreFrontData.getInstance().NAME), basketInterface, orderHistoryHashMap\get(OrderData.ID), orderHistoryHashMap\get(ShippingMethodData.NAME), orderHistoryHashMap\get(EntryData.getInstance().SPECIAL), orderHistoryHashMap\get(PaymentData.METHOD))
  OrderHistory._init_fields(self)
  self.shippingAddress_pOrderHistory = StreetAddress.new(orderHistoryHashMap\get(ShippingAddressData.NAME), orderHistoryHashMap\get(ShippingAddressData.STREET), orderHistoryHashMap\get(ShippingAddressData.CITY), orderHistoryHashMap\get(ShippingAddressData.STATE), orderHistoryHashMap\get(ShippingAddressData.CODE), orderHistoryHashMap\get(ShippingAddressData.COUNTRY))
  self.billingAddress_pOrderHistory = StreetAddress.new(orderHistoryHashMap\get(BillingAddressData.NAME), orderHistoryHashMap\get(BillingAddressData.STREET), orderHistoryHashMap\get(BillingAddressData.CITY), orderHistoryHashMap\get(BillingAddressData.STATE), orderHistoryHashMap\get(BillingAddressData.CODE), orderHistoryHashMap\get(BillingAddressData.COUNTRY))
  self.payment_pOrderHistory = Payment.new(orderHistoryHashMap)
  self.userName_pOrderHistory = orderHistoryHashMap\get(UserData.USERNAME)
  self.orderDate_pOrderHistory = orderHistoryHashMap\get(OrderHistoryData.ORDERDATE)
  self.shipDate_pOrderHistory = orderHistoryHashMap\get(OrderHistoryData.SHIPPEDDATE)
  self.transDate_pOrderHistory = orderHistoryHashMap\get(OrderHistoryData.TRANSDATE)
  self.cancelDate_pOrderHistory = orderHistoryHashMap\get(OrderHistoryData.CANCELDATE)
  self.status_pOrderHistory = orderHistoryHashMap\get(OrderHistoryData.STATUS)
  self.subTotal_pOrderHistory = Money.new(orderHistoryHashMap\get(OrderHistoryData.SUBTOTAL))
  self.total_pOrderHistory = Money.new(orderHistoryHashMap\get(OrderHistoryData.TOTAL))
  self.shippingCost_pOrderHistory = Money.new(orderHistoryHashMap\get(OrderHistoryData.SHIPPINGCOST))
  self.taxes_pOrderHistory = Money.new(orderHistoryHashMap\get(OrderHistoryData.TAX))
  java_super(Order, 'setUserComments', 1)(self, orderHistoryHashMap\get(OrderData.CUSTOMERCOMMENT))
  java_super(Order, 'setUserCancelComments', 1)(self, orderHistoryHashMap\get(OrderData.CUSTOMERCANCELCOMMENT))
  java_super(Order, 'setStoreComments', 1)(self, orderHistoryHashMap\get(OrderData.STORECOMMENT))
  java_super(Order, 'setStoreCancelComments', 1)(self, orderHistoryHashMap\get(OrderData.STORECANCELCOMMENT))
  return self
OrderHistory.setUserName = (value) =>
  self.userName_pOrderHistory = value
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(OrderHistory, 'setUserName', 1, jm_fn_3, 'ClassOrInterfaceType:String')
OrderHistory.setDefaultShippingAddress = (shippingAddress) =>
  self.shippingAddress_pOrderHistory = shippingAddress
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'StreetAddress'))
  java_overload(OrderHistory, 'setDefaultShippingAddress', 1, jm_fn_4, 'ClassOrInterfaceType:StreetAddress')
OrderHistory.setBillingAddress = (billingAddress) =>
  self.billingAddress_pOrderHistory = billingAddress
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'StreetAddress'))
  java_overload(OrderHistory, 'setBillingAddress', 1, jm_fn_5, 'ClassOrInterfaceType:StreetAddress')
OrderHistory.setPaymentInfo = (payment) =>
  self.payment_pOrderHistory = payment
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Payment'))
  java_overload(OrderHistory, 'setPaymentInfo', 1, jm_fn_6, 'ClassOrInterfaceType:Payment')
OrderHistory.setShipDate = (value) =>
  self.shipDate_pOrderHistory = value
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(OrderHistory, 'setShipDate', 1, jm_fn_7, 'ClassOrInterfaceType:String')
OrderHistory.setOrderDate = (value) =>
  self.orderDate_pOrderHistory = value
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(OrderHistory, 'setOrderDate', 1, jm_fn_8, 'ClassOrInterfaceType:String')
OrderHistory.setTransDate = (value) =>
  self.transDate_pOrderHistory = value
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(OrderHistory, 'setTransDate', 1, jm_fn_9, 'ClassOrInterfaceType:String')
OrderHistory.setCancelDate = (value) =>
  self.cancelDate_pOrderHistory = value
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(OrderHistory, 'setCancelDate', 1, jm_fn_10, 'ClassOrInterfaceType:String')
OrderHistory.setStatus = (value) =>
  self.status_pOrderHistory = value
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(OrderHistory, 'setStatus', 1, jm_fn_11, 'ClassOrInterfaceType:String')
OrderHistory.setSubTotal = (value) =>
  self.subTotal_pOrderHistory = value
  return
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Money'))
  java_overload(OrderHistory, 'setSubTotal', 1, jm_fn_12, 'ClassOrInterfaceType:Money')
OrderHistory.setShippingCost = (value) =>
  self.shippingCost_pOrderHistory = value
  return
do
  jm_fn_13 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Money'))
  java_overload(OrderHistory, 'setShippingCost', 1, jm_fn_13, 'ClassOrInterfaceType:Money')
OrderHistory.setTaxes = (value) =>
  self.taxes_pOrderHistory = value
  return
do
  jm_fn_14 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Money'))
  java_overload(OrderHistory, 'setTaxes', 1, jm_fn_14, 'ClassOrInterfaceType:Money')
OrderHistory.setTotal = (value) =>
  self.total_pOrderHistory = value
  return
do
  jm_fn_15 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Money'))
  java_overload(OrderHistory, 'setTotal', 1, jm_fn_15, 'ClassOrInterfaceType:Money')
OrderHistory.getUserName = =>
  return self.userName_pOrderHistory
java_overload(OrderHistory, 'getUserName', 0, nil, '')
OrderHistory.getShippingAddress = =>
  return self.shippingAddress_pOrderHistory
java_overload(OrderHistory, 'getShippingAddress', 0, nil, '')
OrderHistory.getBillingAddress = =>
  return self.billingAddress_pOrderHistory
java_overload(OrderHistory, 'getBillingAddress', 0, nil, '')
OrderHistory.getPaymentInfo = =>
  return self.payment_pOrderHistory
java_overload(OrderHistory, 'getPaymentInfo', 0, nil, '')
OrderHistory.getShipDate = =>
  return self.shipDate_pOrderHistory
java_overload(OrderHistory, 'getShipDate', 0, nil, '')
OrderHistory.getOrderDate = =>
  return self.orderDate_pOrderHistory
java_overload(OrderHistory, 'getOrderDate', 0, nil, '')
OrderHistory.getTransDate = =>
  return self.transDate_pOrderHistory
java_overload(OrderHistory, 'getTransDate', 0, nil, '')
OrderHistory.getCancelDate = =>
  return self.cancelDate_pOrderHistory
java_overload(OrderHistory, 'getCancelDate', 0, nil, '')
OrderHistory.getStatus = =>
  return self.status_pOrderHistory
java_overload(OrderHistory, 'getStatus', 0, nil, '')
OrderHistory.getSubTotal = =>
  return self.subTotal_pOrderHistory
java_overload(OrderHistory, 'getSubTotal', 0, nil, '')
OrderHistory.getShippingCost = =>
  return self.shippingCost_pOrderHistory
java_overload(OrderHistory, 'getShippingCost', 0, nil, '')
OrderHistory.getTaxes = =>
  return self.taxes_pOrderHistory
java_overload(OrderHistory, 'getTaxes', 0, nil, '')
OrderHistory.getTotal = =>
  return self.total_pOrderHistory
java_overload(OrderHistory, 'getTotal', 0, nil, '')
OrderHistory.toHashMap = =>
  hashMap = StdUtil.getInstance()\createHashMap()
  hashMap\put(UserData.USERNAME, self.userName_pOrderHistory)
  hashMap\put(OrderHistoryData.ORDERDATE, self.orderDate_pOrderHistory)
  hashMap\put(OrderHistoryData.SHIPPEDDATE, self.shipDate_pOrderHistory)
  hashMap\put(OrderHistoryData.TRANSDATE, self.transDate_pOrderHistory)
  hashMap\put(OrderHistoryData.CANCELDATE, self.cancelDate_pOrderHistory)
  hashMap\put(OrderHistoryData.ORDERDATEFORMATTED, require('allbinary_java').to_string(Date.new(require('allbinary_java').number_value(self.orderDate_pOrderHistory, 'longValue'))))
  hashMap\put(OrderHistoryData.SHIPPEDDATEFORMATTED, require('allbinary_java').to_string(Date.new(require('allbinary_java').number_value(self.shipDate_pOrderHistory, 'longValue'))))
  hashMap\put(OrderHistoryData.TRANSDATEFORMATTED, require('allbinary_java').to_string(Date.new(require('allbinary_java').number_value(self.transDate_pOrderHistory, 'longValue'))))
  hashMap\put(OrderHistoryData.CANCELDATEFORMATTED, require('allbinary_java').to_string(Date.new(require('allbinary_java').number_value(self.cancelDate_pOrderHistory, 'longValue'))))
  hashMap\put(OrderHistoryData.STATUS, self.status_pOrderHistory)
  hashMap\put(OrderHistoryData.SUBTOTAL, require('allbinary_java').to_string(self.subTotal_pOrderHistory))
  hashMap\put(OrderHistoryData.TOTAL, require('allbinary_java').to_string(self.total_pOrderHistory))
  hashMap\put(OrderHistoryData.SHIPPINGCOST, require('allbinary_java').to_string(self.shippingCost_pOrderHistory))
  hashMap\put(OrderHistoryData.TAX, require('allbinary_java').to_string(self.taxes_pOrderHistory))
  return hashMap
java_overload(OrderHistory, 'toHashMap', 0, nil, '')
OrderHistory.toXmlNode = (document) =>
  hashMap = self\toHashMap()
  keySet = hashMap\keySet()
  keyArray = keySet\toArray()
  size = (keyArray.n or (#keyArray))
  node = document\createElement(OrderHistoryData.ORDERHISTORY)
  node\appendChild(java_super(Order, 'toXmlNode', 1)(self, document))
  billingAddressNode = document\createElement(BillingAddressData.BILLINGADDRESS)
  billingAddressNode\appendChild(self.billingAddress_pOrderHistory\toXmlNode(document))
  shippingAddressNode = document\createElement(ShippingAddressData.SHIPPINGADDRESS)
  shippingAddressNode\appendChild(self.shippingAddress_pOrderHistory\toXmlNode(document))
  node\appendChild(billingAddressNode)
  node\appendChild(shippingAddressNode)
  node\appendChild(self.payment_pOrderHistory\toXmlNode(document))
  for i = 0, size - 1
    name = keyArray[i + 1]
    value = hashMap\get(name)
    value = StringUtil.getInstance()\getNonNull(value)
    node\appendChild(ModDomHelper.createNameValueNodes(document, name, value))
  return node
do
  jm_fn_16 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(OrderHistory, 'toXmlNode', 1, jm_fn_16, 'ClassOrInterfaceType:Document')
OrderHistory.getPaymentMethod = =>
  return java_super(Order, 'getPaymentMethod', 0)(self)
java_overload(OrderHistory, 'getPaymentMethod', 0, nil, '')
return OrderHistory

