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
-- package org.allbinary.data.tables.user.commerce.money.payment
PaymentEntityInterface = {}
package.loaded['org.allbinary.data.tables.user.commerce.money.payment.PaymentEntityInterface'] = PaymentEntityInterface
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
PaymentInterface = java_lazy('org.allbinary.business.user.commerce.money.payment.PaymentInterface')
BasicDataTableInterface = require('org.allbinary.data.tables.BasicDataTableInterface')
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
PaymentEntityInterface.__index = PaymentEntityInterface
PaymentEntityInterface.className = 'PaymentEntityInterface'
PaymentEntityInterface.javaClassName = 'org.allbinary.data.tables.user.commerce.money.payment.PaymentEntityInterface'
setmetatable(PaymentEntityInterface, {__index: BasicDataTableInterface})
PaymentEntityInterface.java_interfaces = ->
  return {BasicDataTableInterface}
PaymentEntityInterface.getLastId = (userName) =>
  error('abstract method getLastId')
  return
PaymentEntityInterface.setDefault = (userName, index) =>
  error('abstract method setDefault')
  return
PaymentEntityInterface.getDefault = (userName) =>
  error('abstract method getDefault')
  return
PaymentEntityInterface.get = (userName) =>
  error('abstract method get')
  return
PaymentEntityInterface.add = (userName, paymentInterface) =>
  error('abstract method add')
  return
PaymentEntityInterface.remove = (userName, index) =>
  error('abstract method remove')
  return
PaymentEntityInterface.insert = (values) =>
  error('abstract method insert')
  return
return PaymentEntityInterface

