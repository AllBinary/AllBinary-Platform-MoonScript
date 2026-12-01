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
-- package org.allbinary.business.user.commerce.inventory.order
OrderData = {}
package.loaded['org.allbinary.business.user.commerce.inventory.order.OrderData'] = OrderData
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
OrderData.__index = OrderData
OrderData.className = 'OrderData'
OrderData.javaClassName = 'org.allbinary.business.user.commerce.inventory.order.OrderData'
OrderData._jinit = (self) ->
  return self
OrderData.new = ->
  return OrderData._jinit(setmetatable({}, OrderData))
OrderData.ORDERS = 'ORDERS'
OrderData.ORDER = 'ORDER'
OrderData.ID = 'ORDER_ID'
OrderData.CUSTOMERCOMMENT = 'ORDER_CUSTOMER_COMMENT'
OrderData.CUSTOMERCANCELCOMMENT = 'ORDER_CUSTOMER_CANCEL_COMMENT'
OrderData.STORECOMMENT = 'ORDER_STORE_COMMENT'
OrderData.STORECANCELCOMMENT = 'ORDER_STORE_CANCEL_COMMENT'
return OrderData

