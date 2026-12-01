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
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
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
  self.MAKEPAYMENT = tostring(stringBuffer)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(paymentMethodString)
  stringBuffer\append('Checkout')
  stringBuffer\append(PaymentGatewayPageData.EXTENSION)
  self.CHECKOUT = tostring(stringBuffer)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(paymentMethodString)
  stringBuffer\append('Shipping')
  stringBuffer\append(PaymentGatewayPageData.EXTENSION)
  self.SHIPPING = tostring(stringBuffer)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(paymentMethodString)
  stringBuffer\append('ShippingAddress')
  stringBuffer\append(PaymentGatewayPageData.EXTENSION)
  self.SHIPPINGADDRESS = tostring(stringBuffer)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(paymentMethodString)
  stringBuffer\append('ShippingAddressAction')
  stringBuffer\append(PaymentGatewayPageData.EXTENSION)
  self.SHIPPINGADDRESSACTION = tostring(stringBuffer)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(paymentMethodString)
  stringBuffer\append('BillingAddress')
  stringBuffer\append(PaymentGatewayPageData.EXTENSION)
  self.BILLINGADDRESS = tostring(stringBuffer)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(paymentMethodString)
  stringBuffer\append('Payment')
  stringBuffer\append(PaymentGatewayPageData.EXTENSION)
  self.PAYMENT = tostring(stringBuffer)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(paymentMethodString)
  stringBuffer\append('Authorize')
  stringBuffer\append(PaymentGatewayPageData.EXTENSION)
  self.AUTHORIZE = tostring(stringBuffer)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(paymentMethodString)
  stringBuffer\append('PaymentFinish')
  stringBuffer\append(PaymentGatewayPageData.EXTENSION)
  self.FINISH = tostring(stringBuffer)
  return self
PaymentGatewayPageData.new = (...) ->
  self = setmetatable({}, PaymentGatewayPageData)
  PaymentGatewayPageData._jinit(self, ...)
  return self
PaymentGatewayPageData.EXTENSION = '.jsp'
PaymentGatewayPageData.NAME = StringUtil.getInstance().EMPTY_STRING
PaymentGatewayPageData.FORWARDMAKEPAYMENT = 'MakePayment.jsp'
PaymentGatewayPageData.PAYMENTOPTIONS = require('allbinary_java').to_string('PaymentOptions') .. require('allbinary_java').to_string(PaymentGatewayPageData.EXTENSION)
PaymentGatewayPageData.STARTCHECKOUT = require('allbinary_java').to_string('StartCheckout') .. require('allbinary_java').to_string(PaymentGatewayPageData.EXTENSION)
return PaymentGatewayPageData

