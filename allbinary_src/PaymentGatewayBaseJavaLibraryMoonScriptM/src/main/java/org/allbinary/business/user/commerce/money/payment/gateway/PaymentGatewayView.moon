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
PaymentGatewayView = {}
package.loaded['org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayView'] = PaymentGatewayView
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
DomNodeInterface = java_lazy('org.allbinary.data.tree.dom.DomNodeInterface')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
PaymentGatewayData = java_lazy('org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData')
PaymentGatewayInterface = java_lazy('org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface')
PaymentGatewayMapping = java_lazy('org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayMapping')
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
PaymentGatewayView.__index = PaymentGatewayView
PaymentGatewayView.className = 'PaymentGatewayView'
PaymentGatewayView.javaClassName = 'org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayView'
PaymentGatewayView.java_implements = ' DomNodeInterface '
PaymentGatewayView.java_interfaces = ->
  return {DomNodeInterface}
PaymentGatewayView._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.paymentGatewayInterface == nil
    self.paymentGatewayInterface = nil
  return
PaymentGatewayView._jinit = (self, paymentGatewayInterface) ->
  PaymentGatewayView._init_fields(self)
  self.paymentGatewayInterface = paymentGatewayInterface
  return self
PaymentGatewayView.new = (...) ->
  self = setmetatable({}, PaymentGatewayView)
  PaymentGatewayView._jinit(self, ...)
  return self
PaymentGatewayView.getPaymentGatewayInterface = =>
  return self.paymentGatewayInterface
PaymentGatewayView.toHashMap = =>
  hashMap = StdUtil.getInstance()\createHashMap()
  return hashMap
PaymentGatewayView.toXmlNode = (document) =>
  jm_fn_3 = ->
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF(self.commonStrings.START, self, 'toXmlNode')
    hashMap = PaymentGatewayMapping.new(self.paymentGatewayInterface)\toHashMap()
    hashMap\putAll(self\toHashMap())
    paymentGatewayNode = ModDomHelper.createNodeWithValueNodes(document, tostring(PaymentGatewayData.NAME), hashMap)
    do
      return '__jreturn', paymentGatewayNode
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().XSLLOGGINGERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'toXmlNode', e)
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
return PaymentGatewayView

