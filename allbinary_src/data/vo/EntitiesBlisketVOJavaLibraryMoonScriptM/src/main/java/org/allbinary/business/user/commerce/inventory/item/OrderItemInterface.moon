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
-- package org.allbinary.business.user.commerce.inventory.item
OrderItemInterface = {}
package.loaded['org.allbinary.business.user.commerce.inventory.item.OrderItemInterface'] = OrderItemInterface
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
StreetAddress = java_lazy('org.allbinary.business.user.address.StreetAddress')
ItemInterface = require('org.allbinary.business.user.commerce.inventory.item.ItemInterface')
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
OrderItemInterface.__index = OrderItemInterface
OrderItemInterface.className = 'OrderItemInterface'
OrderItemInterface.javaClassName = 'org.allbinary.business.user.commerce.inventory.item.OrderItemInterface'
setmetatable(OrderItemInterface, {__index: ItemInterface})
OrderItemInterface.java_interfaces = ->
  return {ItemInterface}
OrderItemInterface.setGroup = (value) =>
  error('abstract method setGroup')
  return
OrderItemInterface.setTax = (value) =>
  error('abstract method setTax')
  return
OrderItemInterface.setShippingType = (value) =>
  error('abstract method setShippingType')
  return
OrderItemInterface.setShippingCost = (value) =>
  error('abstract method setShippingCost')
  return
OrderItemInterface.setShippingAddress = (value) =>
  error('abstract method setShippingAddress')
  return
OrderItemInterface.setSpecial = (value) =>
  error('abstract method setSpecial')
  return
OrderItemInterface.getGroup = =>
  error('abstract method getGroup')
  return
OrderItemInterface.getTax = =>
  error('abstract method getTax')
  return
OrderItemInterface.getShippingType = =>
  error('abstract method getShippingType')
  return
OrderItemInterface.getShippingCost = =>
  error('abstract method getShippingCost')
  return
OrderItemInterface.getShippingAddress = =>
  error('abstract method getShippingAddress')
  return
OrderItemInterface.getSpecial = =>
  error('abstract method getSpecial')
  return
return OrderItemInterface

