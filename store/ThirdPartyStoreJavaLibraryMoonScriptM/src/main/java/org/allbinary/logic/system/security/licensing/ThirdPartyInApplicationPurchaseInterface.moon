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
ThirdPartyInApplicationPurchaseInterface = {}
package.loaded['org.allbinary.logic.system.security.licensing.ThirdPartyInApplicationPurchaseInterface'] = ThirdPartyInApplicationPurchaseInterface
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
ThirdPartyInApplicationPurchaseInterface.__index = ThirdPartyInApplicationPurchaseInterface
ThirdPartyInApplicationPurchaseInterface.className = 'ThirdPartyInApplicationPurchaseInterface'
ThirdPartyInApplicationPurchaseInterface.javaClassName = 'org.allbinary.logic.system.security.licensing.ThirdPartyInApplicationPurchaseInterface'
ThirdPartyInApplicationPurchaseInterface.isPurchased = (lockableFeature) =>
  error('abstract method isPurchased')
  return
ThirdPartyInApplicationPurchaseInterface.onCreate = (anyType, stateObject) =>
  error('abstract method onCreate')
  return
ThirdPartyInApplicationPurchaseInterface.onDestroy = =>
  error('abstract method onDestroy')
  return
ThirdPartyInApplicationPurchaseInterface.onStart = =>
  error('abstract method onStart')
  return
ThirdPartyInApplicationPurchaseInterface.onActivityResult = (requestCode, resultCode, dataObject) =>
  error('abstract method onActivityResult')
  return
ThirdPartyInApplicationPurchaseInterface.onSaveInstanceState = (anyType) =>
  error('abstract method onSaveInstanceState')
  return
ThirdPartyInApplicationPurchaseInterface.onStop = =>
  error('abstract method onStop')
  return
ThirdPartyInApplicationPurchaseInterface.requestPurchase = (lockableFeature) =>
  error('abstract method requestPurchase')
  return
ThirdPartyInApplicationPurchaseInterface.requestReceipts = =>
  error('abstract method requestReceipts')
  return
ThirdPartyInApplicationPurchaseInterface.add = (lockableFeature) =>
  error('abstract method add')
  return
ThirdPartyInApplicationPurchaseInterface.getUserName = =>
  error('abstract method getUserName')
  return
ThirdPartyInApplicationPurchaseInterface.isEnabled = =>
  error('abstract method isEnabled')
  return
return ThirdPartyInApplicationPurchaseInterface

