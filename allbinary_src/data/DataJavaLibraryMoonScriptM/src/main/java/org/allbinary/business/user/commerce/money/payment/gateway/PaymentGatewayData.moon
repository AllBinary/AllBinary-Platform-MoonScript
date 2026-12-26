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
PaymentGatewayData = {}
package.loaded['org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData'] = PaymentGatewayData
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
PaymentGatewayData.__index = PaymentGatewayData
PaymentGatewayData.className = 'PaymentGatewayData'
PaymentGatewayData.javaClassName = 'org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData'
PaymentGatewayData._init_fields = =>
  if self.key_pPaymentGatewayData == nil
    self.key_pPaymentGatewayData = nil
  return
PaymentGatewayData._jinit = (self, value) ->
  PaymentGatewayData._init_fields(self)
  self.key_pPaymentGatewayData = value
  return self
PaymentGatewayData.new = (...) ->
  self = setmetatable({}, PaymentGatewayData)
  PaymentGatewayData._jinit(self, ...)
  return self
PaymentGatewayData.toString = =>
  return self.key_pPaymentGatewayData
PaymentGatewayData.__tostring = (self) ->
  return self\toString()
PaymentGatewayData.CRYPTNUM = 5
PaymentGatewayData.ID = PaymentGatewayData.new('PAYMENTGATEWAY_ID')
PaymentGatewayData.NAME = PaymentGatewayData.new('PAYMENTGATEWAY_NAME')
PaymentGatewayData.VALUE = PaymentGatewayData.new('PAYMENTGATEWAY_VALUE')
PaymentGatewayData.PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE = PaymentGatewayData.new('PAYMENTGATEWAY_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE')
PaymentGatewayData.PAYMENTPROCESSORINTERFACEFACTORYINTERFACE = PaymentGatewayData.new('PAYMENTGATEWAY_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE')
PaymentGatewayData.MODE = PaymentGatewayData.new('MODE')
PaymentGatewayData.SERVERPROTOCOL = PaymentGatewayData.new('SERVERPROTOCOL')
PaymentGatewayData.SERVER = PaymentGatewayData.new('SERVER')
PaymentGatewayData.SERVERPORT = PaymentGatewayData.new('SERVERPORT')
PaymentGatewayData.SERVERPATH = PaymentGatewayData.new('SERVERPATH')
PaymentGatewayData.TESTPROTOCOL = PaymentGatewayData.new('TESTSERVERPROTOCOL')
PaymentGatewayData.TESTSERVER = PaymentGatewayData.new('TESTSERVER')
PaymentGatewayData.TESTPORT = PaymentGatewayData.new('TESTPORT')
PaymentGatewayData.TESTPATH = PaymentGatewayData.new('TESTSERVERPATH')
PaymentGatewayData.TIMEOUT = PaymentGatewayData.new('TIMEOUT')
PaymentGatewayData.PROXYPROTOCOL = PaymentGatewayData.new('PROXYPROTOCOL')
PaymentGatewayData.PROXYSERVER = PaymentGatewayData.new('PROXYSERVER')
PaymentGatewayData.PROXYPATH = PaymentGatewayData.new('PROXYPATH')
PaymentGatewayData.PROXYUSERNAME = PaymentGatewayData.new('PROXYUSERNAME')
PaymentGatewayData.PROXYPASSWORD = PaymentGatewayData.new('PROXYPASSWORD')
PaymentGatewayData.PROXYPORT = PaymentGatewayData.new('PROXYPORT')
PaymentGatewayData.PROXYTIMEOUT = PaymentGatewayData.new('PROXYTIMEOUT')
PaymentGatewayData.SPECIAL1 = PaymentGatewayData.new('SPECIAL1')
PaymentGatewayData.SPECIAL2 = PaymentGatewayData.new('SPECIAL2')
PaymentGatewayData.SPECIAL3 = PaymentGatewayData.new('SPECIAL3')
PaymentGatewayData.SPECIAL4 = PaymentGatewayData.new('SPECIAL4')
PaymentGatewayData.SPECIAL5 = PaymentGatewayData.new('SPECIAL5')
PaymentGatewayData.SPECIAL6 = PaymentGatewayData.new('SPECIAL6')
PaymentGatewayData.SPECIAL7 = PaymentGatewayData.new('SPECIAL7')
PaymentGatewayData.SPECIAL8 = PaymentGatewayData.new('SPECIAL8')
PaymentGatewayData.SPECIAL9 = PaymentGatewayData.new('SPECIAL9')
return PaymentGatewayData

