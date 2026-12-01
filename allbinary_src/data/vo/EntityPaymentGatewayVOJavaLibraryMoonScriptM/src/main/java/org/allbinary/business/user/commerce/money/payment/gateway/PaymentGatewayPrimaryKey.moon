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
PaymentGatewayPrimaryKey = {}
package.loaded['org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayPrimaryKey'] = PaymentGatewayPrimaryKey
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
StoreFront = java_lazy('org.allbinary.business.context.modules.storefront.StoreFront')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
Serializable = java_lazy('java.io.Serializable')
PaymentGateway = java_lazy('org.allbinary.business.user.commerce.money.payment.gateway.PaymentGateway')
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
PaymentGatewayPrimaryKey.__index = PaymentGatewayPrimaryKey
PaymentGatewayPrimaryKey.className = 'PaymentGatewayPrimaryKey'
PaymentGatewayPrimaryKey.javaClassName = 'org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayPrimaryKey'
PaymentGatewayPrimaryKey.java_implements = ' Serializable '
PaymentGatewayPrimaryKey.java_interfaces = ->
  return {Serializable}
PaymentGatewayPrimaryKey._init_fields = =>
  if self.storeName == nil
    self.storeName = nil
  if self.name_f == nil
    self.name_f = nil
  return
PaymentGatewayPrimaryKey._jinit = (self, storeName, gatewayName) ->
  PaymentGatewayPrimaryKey._init_fields(self)
  self\setStoreName(storeName)
  self\setName(gatewayName)
  return self
PaymentGatewayPrimaryKey.new = (...) ->
  self = setmetatable({}, PaymentGatewayPrimaryKey)
  PaymentGatewayPrimaryKey._jinit(self, ...)
  return self
PaymentGatewayPrimaryKey.getStoreName = =>
  return self.storeName
PaymentGatewayPrimaryKey.setStoreName = (storeName) =>
  self.storeName = storeName
  return
PaymentGatewayPrimaryKey.getName = =>
  return self.name_f
PaymentGatewayPrimaryKey.setName = (name) =>
  self.name_f = name
  return
PaymentGatewayPrimaryKey.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(PaymentGatewayPrimaryKey.javaClassName)
  stringBuffer\append(StoreFront.javaClassName)
  stringBuffer\append(' =')
  stringBuffer\append(self\getStoreName())
  stringBuffer\append(CommonSeps.getInstance().SPACE)
  stringBuffer\append(PaymentGateway.javaClassName)
  stringBuffer\append('=')
  stringBuffer\append(self\getName())
  return tostring(stringBuffer)
PaymentGatewayPrimaryKey.__tostring = (self) ->
  return self\toString()
return PaymentGatewayPrimaryKey

