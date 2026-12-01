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
ShippingMethods.__index = ShippingMethods
ShippingMethods.className = 'ShippingMethods'
ShippingMethods.javaClassName = 'org.allbinary.business.user.commerce.shipping.ShippingMethods'
ShippingMethods.java_implements = ' ShippingMethodsInterface '
ShippingMethods.java_interfaces = ->
  return {ShippingMethodsInterface}
ShippingMethods._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.shippingVector == nil
    self.shippingVector = nil
  if self.defaultShippingMethodInterface == nil
    self.defaultShippingMethodInterface = nil
  return
ShippingMethods._jinit = (self, abeClientInformation, storeFrontInterface) ->
  ShippingMethods._init_fields(self)
  self.defaultShippingMethodInterface = ShippingMethodsFactory.new(abeClientInformation, storeFrontInterface)\getDefaultInstance()
  self.shippingVector = ShippingMethodsFactory.new(abeClientInformation, storeFrontInterface)\getInstance()
  return self
ShippingMethods.new = (...) ->
  self = setmetatable({}, ShippingMethods)
  ShippingMethods._jinit(self, ...)
  return self
ShippingMethods.get = =>
  return self.shippingVector
ShippingMethods.getShippingInterface = (name) =>
  shipping = nil
  size = self.shippingVector\size()
  for index = 0, size - 1
    shipping = self.shippingVector\get(index)
    if rawequal(((name < shipping\getName() and (-1)) or (name > shipping\getName() and 1) or 0), 0)
      return shipping
  error = require('allbinary_java').to_string('Error Finding Shipping: ') .. require('allbinary_java').to_string(name)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SHIPPINGERROR)
    self.logUtil\putF(self.commonStrings.EXCEPTION, self, 'getShippingInterface(String name)')
  error(require('java.lang.Exception').new(error), 0)
  return
ShippingMethods.getDefault = =>
  return self.defaultShippingMethodInterface
return ShippingMethods

