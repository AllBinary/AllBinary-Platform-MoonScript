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
StreetAddress = java_lazy('org.allbinary.business.user.address.StreetAddress')
Money = java_lazy('org.allbinary.business.user.commerce.money.Money')
Payment = java_lazy('org.allbinary.business.user.commerce.money.payment.Payment')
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

