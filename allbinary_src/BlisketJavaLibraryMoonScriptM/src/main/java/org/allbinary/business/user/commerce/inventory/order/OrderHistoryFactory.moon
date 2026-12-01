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
OrderHistoryFactory = {}
package.loaded['org.allbinary.business.user.commerce.inventory.order.OrderHistoryFactory'] = OrderHistoryFactory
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
OrderHistoryEntity = java_lazy('org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntity')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
OrderHistory = java_lazy('org.allbinary.business.user.commerce.inventory.order.OrderHistory')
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
OrderHistoryFactory.__index = OrderHistoryFactory
OrderHistoryFactory.className = 'OrderHistoryFactory'
OrderHistoryFactory.javaClassName = 'org.allbinary.business.user.commerce.inventory.order.OrderHistoryFactory'
OrderHistoryFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
OrderHistoryFactory._jinit = (self) ->
  OrderHistoryFactory._init_fields(self)
  return self
OrderHistoryFactory.new = (...) ->
  self = setmetatable({}, OrderHistoryFactory)
  OrderHistoryFactory._jinit(self, ...)
  return self
OrderHistoryFactory.getInstance = (id) ->
  logUtil = LogUtil.getInstance()
  jm_fn_3 = ->
    orderHistoryEntityInterface = OrderHistoryEntity.new()
    do
      return '__jreturn', orderHistoryEntityInterface\getOrder(id)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().FACTORYERROR)
      logUtil\put(commonStrings.EXCEPTION, 'OrderHistoryFactory', commonStrings.GET_INSTANCE, e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
return OrderHistoryFactory

