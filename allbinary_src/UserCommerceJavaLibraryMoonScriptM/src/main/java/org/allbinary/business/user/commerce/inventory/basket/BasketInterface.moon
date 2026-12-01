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
-- package org.allbinary.business.user.commerce.inventory.basket
BasketInterface = {}
package.loaded['org.allbinary.business.user.commerce.inventory.basket.BasketInterface'] = BasketInterface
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
HashMap = java_lazy('java.util.HashMap')
Set = java_lazy('java.util.Set')
Money = java_lazy('org.allbinary.business.user.commerce.money.Money')
MoneyException = java_lazy('org.allbinary.business.user.commerce.money.MoneyException')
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
BasketInterface.__index = BasketInterface
BasketInterface.className = 'BasketInterface'
BasketInterface.javaClassName = 'org.allbinary.business.user.commerce.inventory.basket.BasketInterface'
BasketInterface.addItem = (id, num) =>
  error('abstract method addItem')
  return
BasketInterface.removeItem = (id) =>
  error('abstract method removeItem')
  return
BasketInterface.adjustItem = (id, num) =>
  error('abstract method adjustItem')
  return
BasketInterface.getTotalWeight = =>
  error('abstract method getTotalWeight')
  return
BasketInterface.getNumberOfItems = =>
  error('abstract method getNumberOfItems')
  return
BasketInterface.getIds = =>
  error('abstract method getIds')
  return
BasketInterface.getItems = =>
  error('abstract method getItems')
  return
BasketInterface.getNumberOf = (product) =>
  error('abstract method getNumberOf')
  return
BasketInterface.getSubTotal = =>
  error('abstract method getSubTotal')
  return
return BasketInterface

