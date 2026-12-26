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

