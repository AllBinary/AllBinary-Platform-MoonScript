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
PaymentType = {}
package.loaded['org.allbinary.business.user.commerce.money.payment.types.PaymentType'] = PaymentType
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
HashMap = java_lazy('java.util.HashMap')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
PaymentGatewayData = java_lazy('org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData')
PaymentProcessorInterfaceFactoryInterface = java_lazy('org.allbinary.business.user.commerce.money.payment.gateway.processor.PaymentProcessorInterfaceFactoryInterface')
PaymentTransactionInterfaceFactoryInterface = java_lazy('org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterfaceFactoryInterface')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
BasicPaymentType = java_lazy('org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType')
PaymentTypeUtil = java_lazy('org.allbinary.business.user.commerce.money.payment.types.PaymentTypeUtil')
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
PaymentType.__index = PaymentType
PaymentType.className = 'PaymentType'
PaymentType.javaClassName = 'org.allbinary.business.user.commerce.money.payment.types.PaymentType'
PaymentType._init_fields = =>
  if self.basicPaymentType_pPaymentType == nil
    self.basicPaymentType_pPaymentType = nil
  if self.paymentTransactionInterfaceFactoryInterface_pPaymentType == nil
    self.paymentTransactionInterfaceFactoryInterface_pPaymentType = nil
  if self.paymentProcessorInterfaceFactoryInterface_pPaymentType == nil
    self.paymentProcessorInterfaceFactoryInterface_pPaymentType = nil
  return
PaymentType._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 1
    return PaymentType._new1(self, ...)
  elseif count == 3
    return PaymentType._new3(self, ...)
  error('No constructor of PaymentType takes ' .. count .. ' arguments')
  return
PaymentType.new = (...) ->
  self = setmetatable({}, PaymentType)
  PaymentType._jinit(self, ...)
  return self
PaymentType._new1 = (self, basicPaymentType) ->
  PaymentType._init_fields(self)
  self.basicPaymentType_pPaymentType = basicPaymentType
  self.paymentTransactionInterfaceFactoryInterface_pPaymentType = nil
  self.paymentProcessorInterfaceFactoryInterface_pPaymentType = nil
  PaymentTypeUtil.getInstance()\add(self)
  return self
PaymentType._new3 = (self, basicPaymentType, paymentTransactionInterfaceFactoryInterface, paymentProcessorInterfaceFactoryInterface) ->
  PaymentType._init_fields(self)
  self.basicPaymentType_pPaymentType = basicPaymentType
  self.paymentTransactionInterfaceFactoryInterface_pPaymentType = paymentTransactionInterfaceFactoryInterface
  self.paymentProcessorInterfaceFactoryInterface_pPaymentType = paymentProcessorInterfaceFactoryInterface
  PaymentTypeUtil.getInstance()\add(self)
  return self
PaymentType.getPaymentTransactionInterfaceFactoryInterface = =>
  if rawequal(self.paymentTransactionInterfaceFactoryInterface_pPaymentType, nil)
    error(require('java.lang.Exception').new('PaymentTransactionInterfaceFactoryInterface is Null'), 0)
  return self.paymentTransactionInterfaceFactoryInterface_pPaymentType
PaymentType.getPaymentProcessorInterfaceFactoryInterface = =>
  if rawequal(self.paymentProcessorInterfaceFactoryInterface_pPaymentType, nil)
    error(require('java.lang.Exception').new('PaymentProcessorInterfaceFactoryInterface is Null'), 0)
  return self.paymentProcessorInterfaceFactoryInterface_pPaymentType
PaymentType.toVector = =>
  vector = BasicArrayListD.new()
  vector\addAllList(self\getBasicPaymentType()\toVector())
  if not rawequal(self.paymentTransactionInterfaceFactoryInterface_pPaymentType, nil)
    vector\add((require('allbinary_java').get_class(self.paymentTransactionInterfaceFactoryInterface_pPaymentType).javaClassName or require('allbinary_java').get_class(self.paymentTransactionInterfaceFactoryInterface_pPaymentType).className))
  if not rawequal(self.paymentProcessorInterfaceFactoryInterface_pPaymentType, nil)
    vector\add((require('allbinary_java').get_class(self.paymentProcessorInterfaceFactoryInterface_pPaymentType).javaClassName or require('allbinary_java').get_class(self.paymentProcessorInterfaceFactoryInterface_pPaymentType).className))
  return vector
PaymentType.toHashMap = =>
  hashMap = StdUtil.getInstance()\createHashMap()
  hashMap\putAll(self\getBasicPaymentType()\toHashMap())
  if not rawequal(self.paymentTransactionInterfaceFactoryInterface_pPaymentType, nil)
    hashMap\put(require('allbinary_java').to_string(PaymentGatewayData.PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE), (require('allbinary_java').get_class(self.paymentTransactionInterfaceFactoryInterface_pPaymentType).javaClassName or require('allbinary_java').get_class(self.paymentTransactionInterfaceFactoryInterface_pPaymentType).className))
  if not rawequal(self.paymentProcessorInterfaceFactoryInterface_pPaymentType, nil)
    hashMap\put(require('allbinary_java').to_string(PaymentGatewayData.PAYMENTPROCESSORINTERFACEFACTORYINTERFACE), (require('allbinary_java').get_class(self.paymentProcessorInterfaceFactoryInterface_pPaymentType).javaClassName or require('allbinary_java').get_class(self.paymentProcessorInterfaceFactoryInterface_pPaymentType).className))
  return hashMap
PaymentType.getBasicPaymentType = =>
  return self.basicPaymentType_pPaymentType
return PaymentType

