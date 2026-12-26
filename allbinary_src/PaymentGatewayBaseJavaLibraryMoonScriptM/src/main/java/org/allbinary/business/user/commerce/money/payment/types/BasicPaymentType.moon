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
BasicPaymentType.__index = BasicPaymentType
BasicPaymentType.className = 'BasicPaymentType'
BasicPaymentType.javaClassName = 'org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType'
BasicPaymentType._init_fields = =>
  if self.name_f_pBasicPaymentType == nil
    self.name_f_pBasicPaymentType = nil
  if self.value_pBasicPaymentType == nil
    self.value_pBasicPaymentType = nil
  if self.paymentGatewayInterfaceFactoryInterface_pBasicPaymentType == nil
    self.paymentGatewayInterfaceFactoryInterface_pBasicPaymentType = nil
  if self.paymentGatewayDomNodeFactoryInterface_pBasicPaymentType == nil
    self.paymentGatewayDomNodeFactoryInterface_pBasicPaymentType = nil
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
  self.paymentGatewayInterfaceFactoryInterface_pBasicPaymentType = paymentGatewayInterfaceFactoryInterface
  self.paymentGatewayDomNodeFactoryInterface_pBasicPaymentType = paymentGatewayDomNodeFactoryInterface
  return self
BasicPaymentType.init = (paymentMethod) =>
  hashMap = StdUtil.getInstance()\createHashMap()
  UNDERSCORE = '_'
  hashMap\put(CommonSeps.getInstance().SPACE, UNDERSCORE)
  hashMap\put(AbPathData.getInstance().EXTENSION_SEP, UNDERSCORE)
  hashMap\put('-', UNDERSCORE)
  replace = Replace.new(hashMap)
  self.name_f_pBasicPaymentType = replace\all(paymentMethod)
  self.value_pBasicPaymentType = paymentMethod
  BasicPaymentTypeUtil.getInstance()\add(self)
  return
BasicPaymentType.getName = =>
  return self.name_f_pBasicPaymentType
BasicPaymentType.getValue = =>
  return self.value_pBasicPaymentType
BasicPaymentType.getPaymentGatewayInterfaceFactoryInterface = =>
  if rawequal(self.paymentGatewayInterfaceFactoryInterface_pBasicPaymentType, nil)
    error(require('java.lang.Exception').new('PaymentGatewayInterfaceFactoryInterface is Null'), 0)
  return self.paymentGatewayInterfaceFactoryInterface_pBasicPaymentType
BasicPaymentType.getPaymentGatewayDomNodeFactoryInterface = =>
  if rawequal(self.paymentGatewayDomNodeFactoryInterface_pBasicPaymentType, nil)
    error(require('java.lang.Exception').new('PaymentGatewayDomNodeFactoryInterface is Null'), 0)
  return self.paymentGatewayDomNodeFactoryInterface_pBasicPaymentType
BasicPaymentType.getKey = =>
  return self\getName()
BasicPaymentType.toVector = =>
  vector = BasicArrayListD.new()
  vector\add(self.name_f_pBasicPaymentType)
  vector\add(self.value_pBasicPaymentType)
  return vector
BasicPaymentType.toHashMap = =>
  hashMap = StdUtil.getInstance()\createHashMap()
  hashMap\put(require('allbinary_java').to_string(PaymentGatewayData.NAME), self.name_f_pBasicPaymentType)
  hashMap\put(require('allbinary_java').to_string(PaymentGatewayData.VALUE), self.value_pBasicPaymentType)
  return hashMap
BasicPaymentType.toString = =>
  return self.name_f_pBasicPaymentType
BasicPaymentType.__tostring = (self) ->
  return self\toString()
return BasicPaymentType

