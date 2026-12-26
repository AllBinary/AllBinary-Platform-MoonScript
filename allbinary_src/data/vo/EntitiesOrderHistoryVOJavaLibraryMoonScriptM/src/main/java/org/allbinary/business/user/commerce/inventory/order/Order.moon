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
Order.__index = Order
Order.className = 'Order'
Order.javaClassName = 'org.allbinary.business.user.commerce.inventory.order.Order'
Order.java_implements = ' OrderInterface Serializable '
Order.java_interfaces = ->
  return {OrderInterface, Serializable}
Order._init_fields = =>
  if self.basket_pOrder == nil
    self.basket_pOrder = nil
  if self.paymentMethod_pOrder == nil
    self.paymentMethod_pOrder = nil
  if self.shippingType_pOrder == nil
    self.shippingType_pOrder = nil
  if self.storeName_pOrder == nil
    self.storeName_pOrder = nil
  if self.special_pOrder == nil
    self.special_pOrder = nil
  if self.id_pOrder == nil
    self.id_pOrder = nil
  if self.userComment_pOrder == nil
    self.userComment_pOrder = nil
  if self.userCancelComment_pOrder == nil
    self.userCancelComment_pOrder = nil
  if self.storeComment_pOrder == nil
    self.storeComment_pOrder = nil
  if self.storeCancelComment_pOrder == nil
    self.storeCancelComment_pOrder = nil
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
  self.basket_pOrder = basket
  self.id_pOrder = nil
  self.shippingType_pOrder = StringUtil.getInstance().EMPTY_STRING
  return self
Order._new6 = (self, storeName, basket, id, shippingType, special, paymentMethod) ->
  Order._init_fields(self)
  self.storeName_pOrder = storeName
  self.basket_pOrder = basket
  self.id_pOrder = id
  self.shippingType_pOrder = shippingType
  self.special_pOrder = special
  self.paymentMethod_pOrder = paymentMethod
  return self
Order.isIdValid = =>
  if rawequal(self\getId(), nil) or rawequal(((self\getId() < StringUtil.getInstance().EMPTY_STRING and (-1)) or (self\getId() > StringUtil.getInstance().EMPTY_STRING and 1) or 0), 0) or (#self\getId()) > OrderHistoryData.MAXIDLEN or (not (StringValidationUtil.getInstance()\isNumber(self\getId())))
    return false
  return true
Order.isValid = =>
  return true
Order.getIdValidationInfo = =>
  EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING
  if rawequal(self\getId(), nil) or rawequal(((self\getId() < EMPTY_STRING and (-1)) or (self\getId() > EMPTY_STRING and 1) or 0), 0) or (#self\getId()) > OrderHistoryData.MAXIDLEN or (not (StringValidationUtil.getInstance()\isNumber(self\getId())))
    return 'Please enter a valid order Id < ' .. require('allbinary_java').to_string(OrderHistoryData.MAXIDLEN) .. ' digits in length.<br>'
  return EMPTY_STRING
Order.setShippingMethod = (shippingType) =>
  self.shippingType_pOrder = shippingType
  return
Order.setPaymentMethod = (value) =>
  self.paymentMethod_pOrder = value
  return
Order.setSpecial = (special) =>
  self.special_pOrder = special
  return
Order.setId = (value) =>
  self.id_pOrder = value
  return
Order.setStoreName = (value) =>
  self.storeName_pOrder = value
  return
Order.setUserComments = (value) =>
  self.userComment_pOrder = value
  return
Order.setUserCancelComments = (value) =>
  self.userCancelComment_pOrder = value
  return
Order.setStoreComments = (value) =>
  self.storeComment_pOrder = value
  return
Order.setStoreCancelComments = (value) =>
  self.storeCancelComment_pOrder = value
  return
Order.getBasket = =>
  return self.basket_pOrder
Order.getShippingMethod = =>
  return self.shippingType_pOrder
Order.getPaymentMethod = =>
  return self.paymentMethod_pOrder
Order.getSpecial = =>
  return self.special_pOrder
Order.getId = =>
  return self.id_pOrder
Order.getStoreName = =>
  return self.storeName_pOrder
Order.getUserComments = =>
  return self.userComment_pOrder
Order.getUserCancelComments = =>
  return self.userCancelComment_pOrder
Order.getStoreComments = =>
  return self.storeComment_pOrder
Order.getStoreCancelComments = =>
  return self.storeCancelComment_pOrder
Order.reviewOrder = (paymentMethod) =>
  return 'Create your own Order.reviewOrder'
Order.viewOrder = (paymentMethod) =>
  return 'Create your own Order.viewOrder'
Order.emailOrder = (userName, paymentMethod, storeFrontInterface) =>
  return 'Create your own Order.emailOrder'
Order.toHashMapOrder = =>
  hashMap = StdUtil.getInstance()\createHashMap()
  hashMap\put(PaymentData.METHOD, self.paymentMethod_pOrder)
  hashMap\put(ShippingMethodData.NAME, self.shippingType_pOrder)
  hashMap\put(StoreFrontData.getInstance().NAME, self.storeName_pOrder)
  hashMap\put(EntryData.getInstance().SPECIAL, self.special_pOrder)
  hashMap\put(OrderData.ID, self.id_pOrder)
  hashMap\put(OrderData.CUSTOMERCOMMENT, self.userComment_pOrder)
  hashMap\put(OrderData.CUSTOMERCANCELCOMMENT, self.userCancelComment_pOrder)
  hashMap\put(OrderData.STORECOMMENT, self.storeComment_pOrder)
  hashMap\put(OrderData.STORECANCELCOMMENT, self.storeCancelComment_pOrder)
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

