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
BillingAddressData = {}
package.loaded['org.allbinary.business.user.address.BillingAddressData'] = BillingAddressData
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
BillingAddressData.__index = BillingAddressData
BillingAddressData.className = 'BillingAddressData'
BillingAddressData.javaClassName = 'org.allbinary.business.user.address.BillingAddressData'
BillingAddressData._jinit = (self) ->
  return self
BillingAddressData.new = (...) ->
  self = setmetatable({}, BillingAddressData)
  BillingAddressData._jinit(self, ...)
  return self
BillingAddressData.MAX = 255
BillingAddressData.MIN = 0
BillingAddressData.MULTIPLE = 'BILLINGADDRESSES'
BillingAddressData.STATES = 'BILLINGADDRESS_STATES'
BillingAddressData.SETTOSHIPPINGADDRESS = 'Set To Shipping Address'
BillingAddressData.SELECT = 'Select Billing Address'
BillingAddressData.SETTOSHIPPINGADDRESSNAME = 'SETTOSHIPPINGADDRESS'
BillingAddressData.BILLINGADDRESSES = 'BILLINGADDRESSES'
BillingAddressData.BILLINGADDRESS = 'BILLINGADDRESS'
BillingAddressData.ID = 'BILLINGADDRESS_ID'
BillingAddressData.ADDRESS = 'BILLINGADDRESS_ADDRESS'
BillingAddressData.NAME = 'BILLINGADDRESS_NAME'
BillingAddressData.STREET = 'BILLINGADDRESS_STREET'
BillingAddressData.CITY = 'BILLINGADDRESS_CITY'
BillingAddressData.STATE = 'BILLINGADDRESS_STATE'
BillingAddressData.CODE = 'BILLINGADDRESS_CODE'
BillingAddressData.COUNTRY = 'BILLINGADDRESS_COUNTRY'
return BillingAddressData

