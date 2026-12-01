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
-- package org.allbinary.logic.system.security.licensing
InApplicationPurchaseFactory = {}
package.loaded['org.allbinary.logic.system.security.licensing.InApplicationPurchaseFactory'] = InApplicationPurchaseFactory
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
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
LockableFeature = java_lazy('org.allbinary.logic.system.security.licensing.LockableFeature')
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
InApplicationPurchaseFactory.__index = InApplicationPurchaseFactory
InApplicationPurchaseFactory.className = 'InApplicationPurchaseFactory'
InApplicationPurchaseFactory.javaClassName = 'org.allbinary.logic.system.security.licensing.InApplicationPurchaseFactory'
InApplicationPurchaseFactory.getInstance = ->
  return InApplicationPurchaseFactory.instance_f
InApplicationPurchaseFactory._jinit = (self) ->
  return self
InApplicationPurchaseFactory.new = (...) ->
  self = setmetatable({}, InApplicationPurchaseFactory)
  InApplicationPurchaseFactory._jinit(self, ...)
  return self
InApplicationPurchaseFactory.init = (anyType, stateObject) =>
  return
InApplicationPurchaseFactory.onCreate = (anyType, stateObject) =>
  return
InApplicationPurchaseFactory.onStart = =>
  return
InApplicationPurchaseFactory.onResult = (requestCode, resultCode, data) =>
  return
InApplicationPurchaseFactory.onSaveState = (anyType) =>
  return
InApplicationPurchaseFactory.onStop = =>
  return
InApplicationPurchaseFactory.onDestroy = =>
  return
InApplicationPurchaseFactory.purchase = (lockableFeature) =>
  return
InApplicationPurchaseFactory.isPurchased = (lockableFeature) =>
  return false
InApplicationPurchaseFactory.add = (lockableFeature) =>
  return
InApplicationPurchaseFactory.getUserName = =>
  return StringUtil.getInstance().EMPTY_STRING
InApplicationPurchaseFactory.isEnabled = =>
  return false
InApplicationPurchaseFactory.instance_f = InApplicationPurchaseFactory.new()
return InApplicationPurchaseFactory

