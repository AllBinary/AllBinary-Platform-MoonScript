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
-- package org.allbinary.business.user.commerce.money.payment.types
BasicPaymentType = {}
package.loaded['org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType'] = BasicPaymentType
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
PaymentGatewayData = java_lazy('org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData')
PaymentGatewayInterfaceFactoryInterface = java_lazy('org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterfaceFactoryInterface')
PaymentGatewayDomNodeFactoryInterface = java_lazy('org.allbinary.business.user.commerce.money.payment.gateway.modules.gateway.PaymentGatewayDomNodeFactoryInterface')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
Replace = java_lazy('org.allbinary.logic.string.regex.replace.Replace')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
BasicPaymentTypeUtil = java_lazy('org.allbinary.business.user.commerce.money.payment.types.BasicPaymentTypeUtil')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
BasicPaymentType.__index = BasicPaymentType
BasicPaymentType.className = 'BasicPaymentType'
BasicPaymentType.javaClassName = 'org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType'
BasicPaymentType._init_fields = =>
  if self.name_f == nil
    self.name_f = nil
  if self.value == nil
    self.value = nil
  if self.paymentGatewayInterfaceFactoryInterface == nil
    self.paymentGatewayInterfaceFactoryInterface = nil
  if self.paymentGatewayDomNodeFactoryInterface == nil
    self.paymentGatewayDomNodeFactoryInterface = nil
  return
BasicPaymentType._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 1
    return BasicPaymentType._new1(self, ...)
  elseif count == 3
    return BasicPaymentType._new3(self, ...)
  error('No constructor of BasicPaymentType takes ' .. count .. ' arguments')
  return
BasicPaymentType.new = (...) ->
  self = setmetatable({}, BasicPaymentType)
  BasicPaymentType._jinit(self, ...)
  return self
BasicPaymentType._new1 = (self, paymentMethod) ->
  BasicPaymentType._init_fields(self)
  self\init(paymentMethod)
  return self
BasicPaymentType._new3 = (self, paymentMethod, paymentGatewayInterfaceFactoryInterface, paymentGatewayDomNodeFactoryInterface) ->
  BasicPaymentType._init_fields(self)
  self\init(paymentMethod)
  self.paymentGatewayInterfaceFactoryInterface = paymentGatewayInterfaceFactoryInterface
  self.paymentGatewayDomNodeFactoryInterface = paymentGatewayDomNodeFactoryInterface
  return self
BasicPaymentType.init = (paymentMethod) =>
  hashMap = StdUtil.getInstance()\createHashMap()
  UNDERSCORE = '_'
  hashMap\put(CommonSeps.getInstance().SPACE, UNDERSCORE)
  hashMap\put(AbPathData.getInstance().EXTENSION_SEP, UNDERSCORE)
  hashMap\put('-', UNDERSCORE)
  replace = Replace.new(hashMap)
  self.name_f = replace\all(paymentMethod)
  self.value = paymentMethod
  BasicPaymentTypeUtil.getInstance()\add(self)
  return
BasicPaymentType.getName = =>
  return self.name_f
BasicPaymentType.getValue = =>
  return self.value
BasicPaymentType.getPaymentGatewayInterfaceFactoryInterface = =>
  if rawequal(self.paymentGatewayInterfaceFactoryInterface, nil)
    error(require('java.lang.Exception').new('PaymentGatewayInterfaceFactoryInterface is Null'), 0)
  return self.paymentGatewayInterfaceFactoryInterface
BasicPaymentType.getPaymentGatewayDomNodeFactoryInterface = =>
  if rawequal(self.paymentGatewayDomNodeFactoryInterface, nil)
    error(require('java.lang.Exception').new('PaymentGatewayDomNodeFactoryInterface is Null'), 0)
  return self.paymentGatewayDomNodeFactoryInterface
BasicPaymentType.getKey = =>
  return self\getName()
BasicPaymentType.toVector = =>
  vector = BasicArrayListD.new()
  vector\add(self.name_f)
  vector\add(self.value)
  return vector
BasicPaymentType.toHashMap = =>
  hashMap = StdUtil.getInstance()\createHashMap()
  hashMap\put(tostring(PaymentGatewayData.NAME), self.name_f)
  hashMap\put(tostring(PaymentGatewayData.VALUE), self.value)
  return hashMap
BasicPaymentType.toString = =>
  return self.name_f
BasicPaymentType.__tostring = (self) ->
  return self\toString()
return BasicPaymentType

