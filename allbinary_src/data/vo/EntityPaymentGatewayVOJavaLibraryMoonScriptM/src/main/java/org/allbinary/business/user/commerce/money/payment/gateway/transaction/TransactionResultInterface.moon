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
-- package org.allbinary.business.user.commerce.money.payment.gateway.transaction
TransactionResultInterface = {}
package.loaded['org.allbinary.business.user.commerce.money.payment.gateway.transaction.TransactionResultInterface'] = TransactionResultInterface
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
TransactionResultInterface.__index = TransactionResultInterface
TransactionResultInterface.className = 'TransactionResultInterface'
TransactionResultInterface.javaClassName = 'org.allbinary.business.user.commerce.money.payment.gateway.transaction.TransactionResultInterface'
TransactionResultInterface.toString = =>
  error('abstract method toString')
  return
TransactionResultInterface.__tostring = (self) ->
  return self\toString()
TransactionResultInterface.getValues = =>
  error('abstract method getValues')
  return
TransactionResultInterface.getResult = =>
  error('abstract method getResult')
  return
TransactionResultInterface.getPnRef = =>
  error('abstract method getPnRef')
  return
TransactionResultInterface.getRespMsg = =>
  error('abstract method getRespMsg')
  return
TransactionResultInterface.getAvsAddr = =>
  error('abstract method getAvsAddr')
  return
TransactionResultInterface.getAvsZip = =>
  error('abstract method getAvsZip')
  return
TransactionResultInterface.getOrigResult = =>
  error('abstract method getOrigResult')
  return
TransactionResultInterface.getStatus = =>
  error('abstract method getStatus')
  return
TransactionResultInterface.getFraudCode = =>
  error('abstract method getFraudCode')
  return
TransactionResultInterface.getFraudMsg = =>
  error('abstract method getFraudMsg')
  return
TransactionResultInterface.getErrCode = =>
  error('abstract method getErrCode')
  return
TransactionResultInterface.getScore = =>
  error('abstract method getScore')
  return
TransactionResultInterface.getReason1 = =>
  error('abstract method getReason1')
  return
TransactionResultInterface.getReason2 = =>
  error('abstract method getReason2')
  return
TransactionResultInterface.getReason3 = =>
  error('abstract method getReason3')
  return
TransactionResultInterface.getException1 = =>
  error('abstract method getException1')
  return
TransactionResultInterface.getException2 = =>
  error('abstract method getException2')
  return
TransactionResultInterface.getException3 = =>
  error('abstract method getException3')
  return
TransactionResultInterface.getException4 = =>
  error('abstract method getException4')
  return
TransactionResultInterface.getException5 = =>
  error('abstract method getException5')
  return
TransactionResultInterface.getException6 = =>
  error('abstract method getException6')
  return
TransactionResultInterface.getException7 = =>
  error('abstract method getException7')
  return
return TransactionResultInterface

