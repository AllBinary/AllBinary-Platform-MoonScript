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
-- package org.allbinary.data.tables.user.commerce.money.payment.transaction
TransactionEntityInterface = {}
package.loaded['org.allbinary.data.tables.user.commerce.money.payment.transaction.TransactionEntityInterface'] = TransactionEntityInterface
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
PaymentTransactionInterface = java_lazy('org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterface')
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
TransactionEntityInterface.__index = TransactionEntityInterface
TransactionEntityInterface.className = 'TransactionEntityInterface'
TransactionEntityInterface.javaClassName = 'org.allbinary.data.tables.user.commerce.money.payment.transaction.TransactionEntityInterface'
setmetatable(TransactionEntityInterface, {__index: BasicDataTableInterface})
TransactionEntityInterface.java_interfaces = ->
  return {BasicDataTableInterface}
TransactionEntityInterface.remove = (userName, orderNumber) =>
  error('abstract method remove')
  return
TransactionEntityInterface.add = (userName, orderNumber, paymentTransactionInterface) =>
  error('abstract method add')
  return
return TransactionEntityInterface

