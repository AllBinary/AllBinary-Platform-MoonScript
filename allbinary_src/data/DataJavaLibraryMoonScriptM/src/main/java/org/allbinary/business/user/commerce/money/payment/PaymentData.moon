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
-- package org.allbinary.business.user.commerce.money.payment
PaymentData = {}
package.loaded['org.allbinary.business.user.commerce.money.payment.PaymentData'] = PaymentData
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
PaymentData.__index = PaymentData
PaymentData.className = 'PaymentData'
PaymentData.javaClassName = 'org.allbinary.business.user.commerce.money.payment.PaymentData'
PaymentData._jinit = (self) ->
  return self
PaymentData.new = ->
  return PaymentData._jinit(setmetatable({}, PaymentData))
PaymentData.MIN = 4
PaymentData.MAX = 19
PaymentData.ADDNEW = 'Add New Payment'
PaymentData.VIEW = 'View Payment'
PaymentData.SELECT = 'Select Payment'
PaymentData.CHANGE = 'Change Payment'
PaymentData.PAYMENT = 'PAYMENT'
PaymentData.METHOD = 'PAYMENT_METHOD'
PaymentData.ID = 'PAYMENT_ID'
PaymentData.NUMBER = 'PAYMENT_NUMBER'
PaymentData.NAME = 'PAYMENT_NAME'
PaymentData.TYPE = 'PAYMENT_TYPE'
PaymentData.EXPIRATION = 'PAYMENT_EXPIRATION'
PaymentData.TENDERTYPE = 'PAYMENT_TENDERTYPE'
PaymentData.TRANSACTIONTYPE = 'PAYMENT_TRANSACTIONTYPE'
PaymentData.ABA = 'PAYMENT_ABA'
PaymentData.ACCOUNT = 'PAYMENT_ACCOUNT'
PaymentData.ACCOUNTTYPE = 'PAYMENT_ACCOUNTTYPE'
PaymentData.AUTHORIZATIONCODE = 'PAYMENT_AUTHORIZATIONCODE'
PaymentData.CHECKNUMBER = 'PAYMENT_CHECKNUMBER'
PaymentData.CHECKTYPE = 'PAYMENT_CHECKTYPE'
PaymentData.DRIVERSLICENSE = 'PAYMENT_DRIVERSLICENSE'
PaymentData.MAGNETICINKCHECKREADER = 'PAYMENT_MAGNETICINKCHECKREADER'
return PaymentData

