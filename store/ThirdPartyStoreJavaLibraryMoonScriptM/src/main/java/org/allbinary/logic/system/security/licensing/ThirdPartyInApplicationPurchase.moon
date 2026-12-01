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
ThirdPartyInApplicationPurchase = {}
package.loaded['org.allbinary.logic.system.security.licensing.ThirdPartyInApplicationPurchase'] = ThirdPartyInApplicationPurchase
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
ThirdPartyInApplicationPurchaseInterface = require('org.allbinary.logic.system.security.licensing.ThirdPartyInApplicationPurchaseInterface')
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
ThirdPartyInApplicationPurchase.__index = ThirdPartyInApplicationPurchase
ThirdPartyInApplicationPurchase.className = 'ThirdPartyInApplicationPurchase'
ThirdPartyInApplicationPurchase.javaClassName = 'org.allbinary.logic.system.security.licensing.ThirdPartyInApplicationPurchase'
ThirdPartyInApplicationPurchase.java_implements = ' ThirdPartyInApplicationPurchaseInterface '
ThirdPartyInApplicationPurchase.java_interfaces = ->
  return {ThirdPartyInApplicationPurchaseInterface}
ThirdPartyInApplicationPurchase._jinit = (self) ->
  return self
ThirdPartyInApplicationPurchase.new = ->
  return ThirdPartyInApplicationPurchase._jinit(setmetatable({}, ThirdPartyInApplicationPurchase))
ThirdPartyInApplicationPurchase.isPurchased = (lockableFeature) =>
  return false
ThirdPartyInApplicationPurchase.onCreate = (anyType, stateObject) =>
  return
ThirdPartyInApplicationPurchase.onDestroy = =>
  return
ThirdPartyInApplicationPurchase.onStart = =>
  return
ThirdPartyInApplicationPurchase.onActivityResult = (requestCode, resultCode, dataObject) =>
  return
ThirdPartyInApplicationPurchase.onSaveInstanceState = (anyType) =>
  return
ThirdPartyInApplicationPurchase.onStop = =>
  return
ThirdPartyInApplicationPurchase.requestPurchase = (lockableFeature) =>
  return
ThirdPartyInApplicationPurchase.requestReceipts = =>
  return
ThirdPartyInApplicationPurchase.add = (lockableFeature) =>
  return
ThirdPartyInApplicationPurchase.getUserName = =>
  return StringUtil.getInstance().EMPTY_STRING
ThirdPartyInApplicationPurchase.isEnabled = =>
  return false
ThirdPartyInApplicationPurchase.requestProducts = =>
  return
return ThirdPartyInApplicationPurchase

