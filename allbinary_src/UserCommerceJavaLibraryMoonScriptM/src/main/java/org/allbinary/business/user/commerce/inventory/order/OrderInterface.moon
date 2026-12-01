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
OrderInterface = {}
package.loaded['org.allbinary.business.user.commerce.inventory.order.OrderInterface'] = OrderInterface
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
BasketInterface = java_lazy('org.allbinary.business.user.commerce.inventory.basket.BasketInterface')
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
OrderInterface.__index = OrderInterface
OrderInterface.className = 'OrderInterface'
OrderInterface.javaClassName = 'org.allbinary.business.user.commerce.inventory.order.OrderInterface'
OrderInterface.setShippingMethod = (shippingType) =>
  error('abstract method setShippingMethod')
  return
OrderInterface.setPaymentMethod = (value) =>
  error('abstract method setPaymentMethod')
  return
OrderInterface.setSpecial = (special) =>
  error('abstract method setSpecial')
  return
OrderInterface.setStoreName = (value) =>
  error('abstract method setStoreName')
  return
OrderInterface.setUserComments = (value) =>
  error('abstract method setUserComments')
  return
OrderInterface.setUserCancelComments = (value) =>
  error('abstract method setUserCancelComments')
  return
OrderInterface.setStoreComments = (value) =>
  error('abstract method setStoreComments')
  return
OrderInterface.setStoreCancelComments = (value) =>
  error('abstract method setStoreCancelComments')
  return
OrderInterface.getBasket = =>
  error('abstract method getBasket')
  return
OrderInterface.getShippingMethod = =>
  error('abstract method getShippingMethod')
  return
OrderInterface.getPaymentMethod = =>
  error('abstract method getPaymentMethod')
  return
OrderInterface.getSpecial = =>
  error('abstract method getSpecial')
  return
OrderInterface.getId = =>
  error('abstract method getId')
  return
OrderInterface.getStoreName = =>
  error('abstract method getStoreName')
  return
OrderInterface.getUserComments = =>
  error('abstract method getUserComments')
  return
OrderInterface.getUserCancelComments = =>
  error('abstract method getUserCancelComments')
  return
OrderInterface.getStoreComments = =>
  error('abstract method getStoreComments')
  return
OrderInterface.getStoreCancelComments = =>
  error('abstract method getStoreCancelComments')
  return
return OrderInterface

