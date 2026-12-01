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
-- package org.allbinary.business.user.address
ShippingAddressData = {}
package.loaded['org.allbinary.business.user.address.ShippingAddressData'] = ShippingAddressData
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
ShippingAddressData.__index = ShippingAddressData
ShippingAddressData.className = 'ShippingAddressData'
ShippingAddressData.javaClassName = 'org.allbinary.business.user.address.ShippingAddressData'
ShippingAddressData._jinit = (self) ->
  return self
ShippingAddressData.new = (...) ->
  self = setmetatable({}, ShippingAddressData)
  ShippingAddressData._jinit(self, ...)
  return self
ShippingAddressData.SETTOBILLINGADDRESS = 'Set To Billing Address'
ShippingAddressData.SELECT = 'Select Shipping Address'
ShippingAddressData.SELECTNAME = 'SELECTSHIPPINGADDRESS'
ShippingAddressData.MULTIPLE = 'SHIPPINGADDRESSES'
ShippingAddressData.SHIPPINGADDRESSES = 'SHIPPINGADDRESSES'
ShippingAddressData.SHIPPINGADDRESS = 'SHIPPINGADDRESS'
ShippingAddressData.ID = 'SHIPPINGADDRESS_ID'
ShippingAddressData.ADDRESS = 'SHIPPINGADDRESS_ADDRESS'
ShippingAddressData.NAME = 'SHIPPINGADDRESS_NAME'
ShippingAddressData.STREET = 'SHIPPINGADDRESS_STREET'
ShippingAddressData.CITY = 'SHIPPINGADDRESS_CITY'
ShippingAddressData.STATE = 'SHIPPINGADDRESS_STATE'
ShippingAddressData.CODE = 'SHIPPINGADDRESS_CODE'
ShippingAddressData.COUNTRY = 'SHIPPINGADDRESS_COUNTRY'
ShippingAddressData.TAX = 'SHIPPINGADDRESS_TAX'
return ShippingAddressData

