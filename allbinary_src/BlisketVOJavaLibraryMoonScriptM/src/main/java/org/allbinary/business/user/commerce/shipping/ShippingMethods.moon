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
-- package org.allbinary.business.user.commerce.shipping
ShippingMethods = {}
package.loaded['org.allbinary.business.user.commerce.shipping.ShippingMethods'] = ShippingMethods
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
StoreFrontInterface = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontInterface')
ShippingInterface = java_lazy('org.allbinary.business.user.commerce.shipping.modules.ShippingInterface')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
ShippingMethodsInterface = require('org.allbinary.business.user.commerce.shipping.ShippingMethodsInterface')
ShippingMethodsFactory = java_lazy('org.allbinary.business.user.commerce.shipping.ShippingMethodsFactory')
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
ShippingMethods.__index = ShippingMethods
ShippingMethods.className = 'ShippingMethods'
ShippingMethods.javaClassName = 'org.allbinary.business.user.commerce.shipping.ShippingMethods'
ShippingMethods.java_implements = ' ShippingMethodsInterface '
ShippingMethods.java_interfaces = ->
  return {ShippingMethodsInterface}
ShippingMethods._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.shippingVector_pShippingMethods == nil
    self.shippingVector_pShippingMethods = nil
  if self.defaultShippingMethodInterface_pShippingMethods == nil
    self.defaultShippingMethodInterface_pShippingMethods = nil
  return
ShippingMethods._jinit = (self, abeClientInformation, storeFrontInterface) ->
  ShippingMethods._init_fields(self)
  self.defaultShippingMethodInterface_pShippingMethods = ShippingMethodsFactory.new(abeClientInformation, storeFrontInterface)\getDefaultInstance()
  self.shippingVector_pShippingMethods = ShippingMethodsFactory.new(abeClientInformation, storeFrontInterface)\getInstance()
  return self
ShippingMethods.new = (...) ->
  self = setmetatable({}, ShippingMethods)
  ShippingMethods._jinit(self, ...)
  return self
ShippingMethods.get = =>
  return self.shippingVector_pShippingMethods
ShippingMethods.getShippingInterface = (name) =>
  shipping = nil
  size = self.shippingVector_pShippingMethods\size()
  for index = 0, size - 1
    shipping = self.shippingVector_pShippingMethods\get(index)
    if rawequal(((name < shipping\getName() and (-1)) or (name > shipping\getName() and 1) or 0), 0)
      return shipping
  error = 'Error Finding Shipping: ' .. require('allbinary_java').to_string(name)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SHIPPINGERROR)
    self.logUtil\putF(self.commonStrings.EXCEPTION, self, 'getShippingInterface(String name)')
  error(require('java.lang.Exception').new(error), 0)
  return
ShippingMethods.getDefault = =>
  return self.defaultShippingMethodInterface_pShippingMethods
return ShippingMethods

