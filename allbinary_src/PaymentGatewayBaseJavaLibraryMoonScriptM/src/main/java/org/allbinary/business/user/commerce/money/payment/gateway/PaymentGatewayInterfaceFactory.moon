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
PaymentGatewayInterfaceFactory = {}
package.loaded['org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterfaceFactory'] = PaymentGatewayInterfaceFactory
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
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
BasicPaymentType = java_lazy('org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType')
BasicPaymentTypeUtil = java_lazy('org.allbinary.business.user.commerce.money.payment.types.BasicPaymentTypeUtil')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
RequestParams = java_lazy('org.allbinary.logic.communication.http.request.RequestParams')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
PaymentGatewayInterfaceFactoryInterface = require('org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterfaceFactoryInterface')
PaymentGatewayData = java_lazy('org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData')
PaymentGatewayInterface = java_lazy('org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface')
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
PaymentGatewayInterfaceFactory.__index = PaymentGatewayInterfaceFactory
PaymentGatewayInterfaceFactory.className = 'PaymentGatewayInterfaceFactory'
PaymentGatewayInterfaceFactory.javaClassName = 'org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterfaceFactory'
PaymentGatewayInterfaceFactory.java_implements = ' PaymentGatewayInterfaceFactoryInterface '
PaymentGatewayInterfaceFactory.java_interfaces = ->
  return {PaymentGatewayInterfaceFactoryInterface}
PaymentGatewayInterfaceFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
PaymentGatewayInterfaceFactory._jinit = (self) ->
  PaymentGatewayInterfaceFactory._init_fields(self)
  return self
PaymentGatewayInterfaceFactory.new = (...) ->
  self = setmetatable({}, PaymentGatewayInterfaceFactory)
  PaymentGatewayInterfaceFactory._jinit(self, ...)
  return self
PaymentGatewayInterfaceFactory.getInstance_j1_1 = (httpServletRequest) =>
  commonStrings = CommonStrings.getInstance()
  jm_fn_3 = ->
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PAYMENT)
      self.logUtil\putF('Getting', self, commonStrings.GET_INSTANCE)
    do
      return '__jreturn', self\getInstance(RequestParams.new(httpServletRequest)\toHashMap())
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PAYMENTERROR)
      self.logUtil\put(commonStrings.EXCEPTION, self, 'getInstance(HttpServletRequest)', e)
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
PaymentGatewayInterfaceFactory.getInstance_j1_2 = (paymentType) =>
  hashMap = StdUtil.getInstance()\createHashMap()
  hashMap\put(tostring(PaymentGatewayData.NAME), paymentType\getName())
  return self\getInstance(hashMap)
PaymentGatewayInterfaceFactory.getInstance_j1_3 = (hashMap) =>
  commonStrings = CommonStrings.getInstance()
  jm_fn_4 = ->
    gatewayName = hashMap\get(tostring(PaymentGatewayData.NAME))
    paymentType = BasicPaymentTypeUtil.getInstance()\get(gatewayName)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PAYMENT)
      self.logUtil\putF(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('Getting PaymentGatewayInterface for PaymentType: ') .. require('allbinary_java').to_string(paymentType\getName())) .. require('allbinary_java').to_string(' with: ')) .. require('allbinary_java').to_string(hashMap), self, commonStrings.GET_INSTANCE)
    paymentGatewayInterfaceFactoryInterface = paymentType\getPaymentGatewayInterfaceFactoryInterface()
    do
      return '__jreturn', paymentGatewayInterfaceFactoryInterface\getInstance(hashMap)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PAYMENTERROR)
      self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.GET_INSTANCE, e)
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
PaymentGatewayInterfaceFactory.getInstance = (...) =>
  count = select('#', ...)
  if count == 1
    return self\getInstance_j1(...)
  error('No method getInstance takes ' .. count .. ' arguments')
  return
PaymentGatewayInterfaceFactory.getInstance__jdispatcher = PaymentGatewayInterfaceFactory.getInstance
PaymentGatewayInterfaceFactory.getInstance_j1 = (...) =>
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'HttpServletRequest'))
    return PaymentGatewayInterfaceFactory.getInstance_j1_1(self, ...)
  if true and (java_a1 == nil or java_is(java_a1, 'BasicPaymentType'))
    return PaymentGatewayInterfaceFactory.getInstance_j1_2(self, ...)
  return PaymentGatewayInterfaceFactory.getInstance_j1_3(self, ...)
return PaymentGatewayInterfaceFactory

