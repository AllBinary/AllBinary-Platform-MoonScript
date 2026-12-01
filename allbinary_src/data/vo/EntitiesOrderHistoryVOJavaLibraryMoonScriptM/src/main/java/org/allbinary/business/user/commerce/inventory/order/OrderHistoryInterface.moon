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
OrderHistoryInterface = {}
package.loaded['org.allbinary.business.user.commerce.inventory.order.OrderHistoryInterface'] = OrderHistoryInterface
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
StreetAddress = java_lazy('org.allbinary.business.user.address.StreetAddress')
Money = java_lazy('org.allbinary.business.user.commerce.money.Money')
Payment = java_lazy('org.allbinary.business.user.commerce.money.payment.Payment')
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
OrderHistoryInterface.__index = OrderHistoryInterface
OrderHistoryInterface.className = 'OrderHistoryInterface'
OrderHistoryInterface.javaClassName = 'org.allbinary.business.user.commerce.inventory.order.OrderHistoryInterface'
OrderHistoryInterface.setUserName = (value) =>
  error('abstract method setUserName')
  return
OrderHistoryInterface.setDefaultShippingAddress = (shippingAddress) =>
  error('abstract method setDefaultShippingAddress')
  return
OrderHistoryInterface.setBillingAddress = (billingAddress) =>
  error('abstract method setBillingAddress')
  return
OrderHistoryInterface.setPaymentInfo = (payment) =>
  error('abstract method setPaymentInfo')
  return
OrderHistoryInterface.setShipDate = (value) =>
  error('abstract method setShipDate')
  return
OrderHistoryInterface.setOrderDate = (value) =>
  error('abstract method setOrderDate')
  return
OrderHistoryInterface.setTransDate = (value) =>
  error('abstract method setTransDate')
  return
OrderHistoryInterface.setCancelDate = (value) =>
  error('abstract method setCancelDate')
  return
OrderHistoryInterface.setStatus = (value) =>
  error('abstract method setStatus')
  return
OrderHistoryInterface.setSubTotal = (value) =>
  error('abstract method setSubTotal')
  return
OrderHistoryInterface.setShippingCost = (value) =>
  error('abstract method setShippingCost')
  return
OrderHistoryInterface.setTaxes = (value) =>
  error('abstract method setTaxes')
  return
OrderHistoryInterface.setTotal = (value) =>
  error('abstract method setTotal')
  return
OrderHistoryInterface.getUserName = =>
  error('abstract method getUserName')
  return
OrderHistoryInterface.getShippingAddress = =>
  error('abstract method getShippingAddress')
  return
OrderHistoryInterface.getBillingAddress = =>
  error('abstract method getBillingAddress')
  return
OrderHistoryInterface.getPaymentInfo = =>
  error('abstract method getPaymentInfo')
  return
OrderHistoryInterface.getShipDate = =>
  error('abstract method getShipDate')
  return
OrderHistoryInterface.getOrderDate = =>
  error('abstract method getOrderDate')
  return
OrderHistoryInterface.getTransDate = =>
  error('abstract method getTransDate')
  return
OrderHistoryInterface.getCancelDate = =>
  error('abstract method getCancelDate')
  return
OrderHistoryInterface.getStatus = =>
  error('abstract method getStatus')
  return
OrderHistoryInterface.getSubTotal = =>
  error('abstract method getSubTotal')
  return
OrderHistoryInterface.getShippingCost = =>
  error('abstract method getShippingCost')
  return
OrderHistoryInterface.getTaxes = =>
  error('abstract method getTaxes')
  return
OrderHistoryInterface.getTotal = =>
  error('abstract method getTotal')
  return
OrderHistoryInterface.getPaymentMethod = =>
  error('abstract method getPaymentMethod')
  return
return OrderHistoryInterface

