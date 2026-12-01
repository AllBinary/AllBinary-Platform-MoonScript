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
BasicPaymentTypeUtil = {}
package.loaded['org.allbinary.business.user.commerce.money.payment.types.BasicPaymentTypeUtil'] = BasicPaymentTypeUtil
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
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
BasicPaymentType = java_lazy('org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType')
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
BasicPaymentTypeUtil.__index = BasicPaymentTypeUtil
BasicPaymentTypeUtil.className = 'BasicPaymentTypeUtil'
BasicPaymentTypeUtil.javaClassName = 'org.allbinary.business.user.commerce.money.payment.types.BasicPaymentTypeUtil'
BasicPaymentTypeUtil._init_fields = =>
  self.paymentTypeVector = BasicArrayListD.new()
  return
BasicPaymentTypeUtil.getInstance = ->
  return BasicPaymentTypeUtil.instance_f
BasicPaymentTypeUtil._jinit = (self) ->
  BasicPaymentTypeUtil._init_fields(self)
  return self
BasicPaymentTypeUtil.new = (...) ->
  self = setmetatable({}, BasicPaymentTypeUtil)
  BasicPaymentTypeUtil._jinit(self, ...)
  return self
BasicPaymentTypeUtil.add = (paymentType) =>
  self.paymentTypeVector\add(paymentType)
  return
BasicPaymentTypeUtil.get = (paymentTypeString) =>
  size = self.paymentTypeVector\size()
  for i = 0, size - 1
    paymentType = self.paymentTypeVector\get(i)
    if rawequal(paymentType\getName()\compareTo(paymentTypeString), 0)
      return paymentType
  error(require('java.lang.Exception').new(require('allbinary_java').to_string('Unknown PaymentType: ') .. require('allbinary_java').to_string(paymentTypeString)), 0)
  return
BasicPaymentTypeUtil.isContain = (paymentType) =>
  return self.paymentTypeVector\contains(paymentType)
BasicPaymentTypeUtil.difference = (a_PaymentTypeVector) =>
  diff = BasicArrayListD.new()
  size = self.paymentTypeVector\size()
  for i = 0, size - 1
    paymentType = self.paymentTypeVector\get(i)
    if not (a_PaymentTypeVector\contains(paymentType))
      diff\add(paymentType)
  return diff
BasicPaymentTypeUtil.instance_f = BasicPaymentTypeUtil.new()
do
  nil
return BasicPaymentTypeUtil

