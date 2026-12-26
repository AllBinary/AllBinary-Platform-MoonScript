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
-- package org.allbinary.business.user.commerce.money.payment.gateway
PaymentGatewayPageData = {}
package.loaded['org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayPageData'] = PaymentGatewayPageData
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
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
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
PaymentGatewayPageData.__index = PaymentGatewayPageData
PaymentGatewayPageData.className = 'PaymentGatewayPageData'
PaymentGatewayPageData.javaClassName = 'org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayPageData'
PaymentGatewayPageData._init_fields = =>
  if self.MAKEPAYMENT == nil
    self.MAKEPAYMENT = nil
  if self.CHECKOUT == nil
    self.CHECKOUT = nil
  if self.SHIPPING == nil
    self.SHIPPING = nil
  if self.SHIPPINGADDRESS == nil
    self.SHIPPINGADDRESS = nil
  if self.SHIPPINGADDRESSACTION == nil
    self.SHIPPINGADDRESSACTION = nil
  if self.BILLINGADDRESS == nil
    self.BILLINGADDRESS = nil
  if self.PAYMENT == nil
    self.PAYMENT = nil
  if self.AUTHORIZE == nil
    self.AUTHORIZE = nil
  if self.FINISH == nil
    self.FINISH = nil
  return
PaymentGatewayPageData._jinit = (self, location, paymentMethod) ->
  PaymentGatewayPageData._init_fields(self)
  paymentMethodString = require('allbinary_java').to_string(PaymentGatewayPageData.NAME) .. require('allbinary_java').to_string(paymentMethod)
  stringBuffer = StringMaker.new()
  stringBuffer\append(location)
  stringBuffer\append('MakePayment')
  stringBuffer\append(PaymentGatewayPageData.EXTENSION)
  self.MAKEPAYMENT = require('allbinary_java').to_string(stringBuffer)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(paymentMethodString)
  stringBuffer\append('Checkout')
  stringBuffer\append(PaymentGatewayPageData.EXTENSION)
  self.CHECKOUT = require('allbinary_java').to_string(stringBuffer)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(paymentMethodString)
  stringBuffer\append('Shipping')
  stringBuffer\append(PaymentGatewayPageData.EXTENSION)
  self.SHIPPING = require('allbinary_java').to_string(stringBuffer)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(paymentMethodString)
  stringBuffer\append('ShippingAddress')
  stringBuffer\append(PaymentGatewayPageData.EXTENSION)
  self.SHIPPINGADDRESS = require('allbinary_java').to_string(stringBuffer)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(paymentMethodString)
  stringBuffer\append('ShippingAddressAction')
  stringBuffer\append(PaymentGatewayPageData.EXTENSION)
  self.SHIPPINGADDRESSACTION = require('allbinary_java').to_string(stringBuffer)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(paymentMethodString)
  stringBuffer\append('BillingAddress')
  stringBuffer\append(PaymentGatewayPageData.EXTENSION)
  self.BILLINGADDRESS = require('allbinary_java').to_string(stringBuffer)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(paymentMethodString)
  stringBuffer\append('Payment')
  stringBuffer\append(PaymentGatewayPageData.EXTENSION)
  self.PAYMENT = require('allbinary_java').to_string(stringBuffer)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(paymentMethodString)
  stringBuffer\append('Authorize')
  stringBuffer\append(PaymentGatewayPageData.EXTENSION)
  self.AUTHORIZE = require('allbinary_java').to_string(stringBuffer)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(paymentMethodString)
  stringBuffer\append('PaymentFinish')
  stringBuffer\append(PaymentGatewayPageData.EXTENSION)
  self.FINISH = require('allbinary_java').to_string(stringBuffer)
  return self
PaymentGatewayPageData.new = (...) ->
  self = setmetatable({}, PaymentGatewayPageData)
  PaymentGatewayPageData._jinit(self, ...)
  return self
PaymentGatewayPageData.EXTENSION = '.jsp'
PaymentGatewayPageData.NAME = StringUtil.getInstance().EMPTY_STRING
PaymentGatewayPageData.FORWARDMAKEPAYMENT = 'MakePayment.jsp'
PaymentGatewayPageData.PAYMENTOPTIONS = 'PaymentOptions' .. require('allbinary_java').to_string(PaymentGatewayPageData.EXTENSION)
PaymentGatewayPageData.STARTCHECKOUT = 'StartCheckout' .. require('allbinary_java').to_string(PaymentGatewayPageData.EXTENSION)
return PaymentGatewayPageData

