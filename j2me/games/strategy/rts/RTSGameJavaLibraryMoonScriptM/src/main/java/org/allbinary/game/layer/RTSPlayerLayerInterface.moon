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
RTSPlayerLayerInterface = {}
package.loaded['org.allbinary.game.layer.RTSPlayerLayerInterface'] = RTSPlayerLayerInterface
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
GameNotificationHudCompositeInterface = require('org.allbinary.game.ag.layer.hud.basic.notification.GameNotificationHudCompositeInterface')
BuildMenuCompositeInterface = require('org.allbinary.game.input.BuildMenuCompositeInterface')
RTSFormInput = java_lazy('org.allbinary.game.input.form.RTSFormInput')
Capital = java_lazy('org.allbinary.game.layer.capital.Capital')
DestroyedEventListenerInterface = require('org.allbinary.game.combat.destroy.event.DestroyedEventListenerInterface')
PlayerGameInputCompositeInterface = require('org.allbinary.game.input.PlayerGameInputCompositeInterface')
TickableInterface = require('org.allbinary.game.tick.TickableInterface')
Sound = java_lazy('org.allbinary.media.audio.Sound')
PathFindingLayerInterface = require('org.allbinary.game.layer.PathFindingLayerInterface')
PlayerOwnedRTSLayers = java_lazy('org.allbinary.game.layer.PlayerOwnedRTSLayers')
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
RTSPlayerLayerInterface.__index = RTSPlayerLayerInterface
RTSPlayerLayerInterface.className = 'RTSPlayerLayerInterface'
RTSPlayerLayerInterface.javaClassName = 'org.allbinary.game.layer.RTSPlayerLayerInterface'
setmetatable(RTSPlayerLayerInterface, {__index: GameNotificationHudCompositeInterface})
RTSPlayerLayerInterface.java_interfaces = ->
  return {GameNotificationHudCompositeInterface, BuildMenuCompositeInterface, PlayerGameInputCompositeInterface, DestroyedEventListenerInterface, TickableInterface, PathFindingLayerInterface}
RTSPlayerLayerInterface.getCapital = =>
  error('abstract method getCapital')
  return
RTSPlayerLayerInterface.getRTSFormInput = =>
  error('abstract method getRTSFormInput')
  return
RTSPlayerLayerInterface.add = (sound) =>
  error('abstract method add')
  return
RTSPlayerLayerInterface.getPlayerOwnedRTSLayers = =>
  error('abstract method getPlayerOwnedRTSLayers')
  return
RTSPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface = =>
  error('abstract method implmentsArtificialIntelligenceCompositeInterface')
  return
return RTSPlayerLayerInterface

