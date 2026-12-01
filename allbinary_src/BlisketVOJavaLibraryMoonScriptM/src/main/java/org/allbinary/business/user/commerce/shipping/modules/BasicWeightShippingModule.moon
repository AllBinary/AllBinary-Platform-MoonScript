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
-- package org.allbinary.business.user.commerce.shipping.modules
BasicWeightShippingModule = {}
package.loaded['org.allbinary.business.user.commerce.shipping.modules.BasicWeightShippingModule'] = BasicWeightShippingModule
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
OrderInterface = java_lazy('org.allbinary.business.user.commerce.inventory.order.OrderInterface')
Money = java_lazy('org.allbinary.business.user.commerce.money.Money')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
ShippingInterface = require('org.allbinary.business.user.commerce.shipping.modules.ShippingInterface')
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
BasicWeightShippingModule.__index = BasicWeightShippingModule
BasicWeightShippingModule.className = 'BasicWeightShippingModule'
BasicWeightShippingModule.javaClassName = 'org.allbinary.business.user.commerce.shipping.modules.BasicWeightShippingModule'
BasicWeightShippingModule.java_implements = ' ShippingInterface '
BasicWeightShippingModule.java_interfaces = ->
  return {ShippingInterface}
BasicWeightShippingModule._init_fields = =>
  self.commonStrings = CommonStrings.getInstance()
  self.name_f = 'Basic Shipping (5 to 7 working days)'
  self.description = 'We will soon provide a variety of shipping methods.'
  return
BasicWeightShippingModule._jinit = (self) ->
  BasicWeightShippingModule._init_fields(self)
  return self
BasicWeightShippingModule.new = (...) ->
  self = setmetatable({}, BasicWeightShippingModule)
  BasicWeightShippingModule._jinit(self, ...)
  return self
BasicWeightShippingModule.getCost = (order) =>
  basket = order\getBasket()
  money = Money.new()
  money\add(basket\getTotalWeight())
  money\multiply(1)
  money\add('3.50')
  return money
BasicWeightShippingModule.getDescription = =>
  return self.description
BasicWeightShippingModule.getName = =>
  return self.name_f
return BasicWeightShippingModule

