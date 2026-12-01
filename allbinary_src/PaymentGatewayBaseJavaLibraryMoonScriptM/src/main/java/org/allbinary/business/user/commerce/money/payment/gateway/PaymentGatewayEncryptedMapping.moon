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
PaymentGatewayEncryptedMapping = {}
package.loaded['org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayEncryptedMapping'] = PaymentGatewayEncryptedMapping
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
TableMappingInterface = java_lazy('org.allbinary.data.tables.TableMappingInterface')
PaymentGatewayInterface = java_lazy('org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface')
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
PaymentGatewayEncryptedMapping.__index = PaymentGatewayEncryptedMapping
PaymentGatewayEncryptedMapping.className = 'PaymentGatewayEncryptedMapping'
PaymentGatewayEncryptedMapping.javaClassName = 'org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayEncryptedMapping'
PaymentGatewayEncryptedMapping.java_implements = ' TableMappingInterface '
PaymentGatewayEncryptedMapping.java_interfaces = ->
  return {TableMappingInterface}
PaymentGatewayEncryptedMapping._init_fields = =>
  if self.paymentGatewayInterface == nil
    self.paymentGatewayInterface = nil
  return
PaymentGatewayEncryptedMapping._jinit = (self, paymentGatewayInterface) ->
  PaymentGatewayEncryptedMapping._init_fields(self)
  self.paymentGatewayInterface = paymentGatewayInterface
  return self
PaymentGatewayEncryptedMapping.new = (...) ->
  self = setmetatable({}, PaymentGatewayEncryptedMapping)
  PaymentGatewayEncryptedMapping._jinit(self, ...)
  return self
PaymentGatewayEncryptedMapping.toHashMap = =>
  return self.paymentGatewayInterface\toHashMap(true)
PaymentGatewayEncryptedMapping.toVector = =>
  return self.paymentGatewayInterface\toVector(true)
PaymentGatewayEncryptedMapping.getKey = =>
  return self.paymentGatewayInterface\getKey()
return PaymentGatewayEncryptedMapping

