-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2003 AllBinary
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
-- package org.allbinary.game.layer
RTSInterface = {}
package.loaded['org.allbinary.game.layer.RTSInterface'] = RTSInterface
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
RTSInterface.__index = RTSInterface
RTSInterface.className = 'RTSInterface'
RTSInterface.javaClassName = 'org.allbinary.game.layer.RTSInterface'
RTSInterface.isSelfUpgradeable = =>
  error('abstract method isSelfUpgradeable')
  return
RTSInterface.isCompleted = =>
  error('abstract method isCompleted')
  return
RTSInterface.getPercentComplete = =>
  error('abstract method getPercentComplete')
  return
RTSInterface.getLevel = =>
  error('abstract method getLevel')
  return
RTSInterface.getMaxLevel = =>
  error('abstract method getMaxLevel')
  return
RTSInterface.getCost = =>
  error('abstract method getCost')
  return
RTSInterface.downgrade = =>
  error('abstract method downgrade')
  return
RTSInterface.getDowngradeCost = =>
  error('abstract method getDowngradeCost')
  return
RTSInterface.isDowngradeable = =>
  error('abstract method isDowngradeable')
  return
RTSInterface.getUpgradeCost = =>
  error('abstract method getUpgradeCost')
  return
RTSInterface.isUpgradeable = =>
  error('abstract method isUpgradeable')
  return
RTSInterface.upgrade = =>
  error('abstract method upgrade')
  return
return RTSInterface

