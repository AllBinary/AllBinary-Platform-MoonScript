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
-- package org.allbinary.game.layer
VehicleLayerInterface = {}
package.loaded['org.allbinary.game.layer.VehicleLayerInterface'] = VehicleLayerInterface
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
RotationAnimation = java_lazy('org.allbinary.animation.RotationAnimation')
LayerInterface = require('org.allbinary.layer.LayerInterface')
BasicDecimal = java_lazy('org.allbinary.logic.math.BasicDecimal')
GeographicMapCellHistory = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellHistory')
GeographicMapCellPositionTracking = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPositionTracking')
VehiclePropertiesCompositeInterface = require('org.allbinary.game.layer.VehiclePropertiesCompositeInterface')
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
VehicleLayerInterface.__index = VehicleLayerInterface
VehicleLayerInterface.className = 'VehicleLayerInterface'
VehicleLayerInterface.javaClassName = 'org.allbinary.game.layer.VehicleLayerInterface'
setmetatable(VehicleLayerInterface, {__index: LayerInterface})
VehicleLayerInterface.java_interfaces = ->
  return {LayerInterface, VehiclePropertiesCompositeInterface}
VehicleLayerInterface.getGameKeyEventList = =>
  error('abstract method getGameKeyEventList')
  return
VehicleLayerInterface.getSpeedBasicDecimal = =>
  error('abstract method getSpeedBasicDecimal')
  return
VehicleLayerInterface.isReadyForExplosion = =>
  error('abstract method isReadyForExplosion')
  return
VehicleLayerInterface.getRotationAnimationInterface = =>
  error('abstract method getRotationAnimationInterface')
  return
VehicleLayerInterface.setRotationAnimationInterface = (animationInterface) =>
  error('abstract method setRotationAnimationInterface')
  return
VehicleLayerInterface.isDestroyed = =>
  error('abstract method isDestroyed')
  return
VehicleLayerInterface.isFinish = =>
  error('abstract method isFinish')
  return
VehicleLayerInterface.getFinalPosition = =>
  error('abstract method getFinalPosition')
  return
VehicleLayerInterface.handleFinish = =>
  error('abstract method handleFinish')
  return
VehicleLayerInterface.getGeographicMapCellPositionTracking = =>
  error('abstract method getGeographicMapCellPositionTracking')
  return
VehicleLayerInterface.getGeographicMapCellHistoryArray = =>
  error('abstract method getGeographicMapCellHistoryArray')
  return
VehicleLayerInterface.setGeographicMapCellHistoryArray = (geographicMapCellHistory) =>
  error('abstract method setGeographicMapCellHistoryArray')
  return
return VehicleLayerInterface

