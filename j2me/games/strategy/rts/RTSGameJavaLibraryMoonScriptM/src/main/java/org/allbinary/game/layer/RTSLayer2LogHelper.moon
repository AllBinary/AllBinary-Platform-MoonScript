-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2022 AllBinary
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
RTSLayer2LogHelper = {}
package.loaded['org.allbinary.game.layer.RTSLayer2LogHelper'] = RTSLayer2LogHelper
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
PathFindingLayerInterface = java_lazy('org.allbinary.game.layer.PathFindingLayerInterface')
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
RTSLayer2LogHelper.__index = RTSLayer2LogHelper
RTSLayer2LogHelper.className = 'RTSLayer2LogHelper'
RTSLayer2LogHelper.javaClassName = 'org.allbinary.game.layer.RTSLayer2LogHelper'
RTSLayer2LogHelper._jinit = (self) ->
  return self
RTSLayer2LogHelper.new = ->
  return RTSLayer2LogHelper._jinit(setmetatable({}, RTSLayer2LogHelper))
RTSLayer2LogHelper.getInstance = ->
  return RTSLayer2LogHelper.instance_f
RTSLayer2LogHelper.steeringUp = (pathFindingLayerInterface) =>
  return
RTSLayer2LogHelper.steeringFireOrStop = (pathFindingLayerInterface) =>
  return
RTSLayer2LogHelper.buildingAbove = (pathFindingLayerInterface) =>
  return
RTSLayer2LogHelper.buildingChaseLeft = (pathFindingLayerInterface, angle) =>
  return
RTSLayer2LogHelper.buildingChaseRight = (pathFindingLayerInterface, angle) =>
  return
RTSLayer2LogHelper.buildingDown = (pathFindingLayerInterface) =>
  return
RTSLayer2LogHelper.buildingChaseDown = (pathFindingLayerInterface, angle) =>
  return
RTSLayer2LogHelper.buildingChaseUp = (pathFindingLayerInterface, angle) =>
  return
RTSLayer2LogHelper.buildingLeft = =>
  return
RTSLayer2LogHelper.buildingRight = =>
  return
RTSLayer2LogHelper.instance_f = RTSLayer2LogHelper.new()
return RTSLayer2LogHelper

