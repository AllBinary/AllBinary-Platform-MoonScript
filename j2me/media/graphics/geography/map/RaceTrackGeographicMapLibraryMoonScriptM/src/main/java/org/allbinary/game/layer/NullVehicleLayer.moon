-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2025 AllBinary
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
NullVehicleLayer = {}
package.loaded['org.allbinary.game.layer.NullVehicleLayer'] = NullVehicleLayer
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
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
RotationAnimation = java_lazy('org.allbinary.animation.RotationAnimation')
Group = java_lazy('org.allbinary.game.identification.Group')
BasicDecimal = java_lazy('org.allbinary.logic.math.BasicDecimal')
GeographicMapCellHistory = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellHistory')
GeographicMapCellPositionTracking = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPositionTracking')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
VehicleLayerInterface = require('org.allbinary.game.layer.VehicleLayerInterface')
VehicleProperties = java_lazy('org.allbinary.game.layer.VehicleProperties')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
NullVehicleLayer.__index = NullVehicleLayer
NullVehicleLayer.className = 'NullVehicleLayer'
NullVehicleLayer.javaClassName = 'org.allbinary.game.layer.NullVehicleLayer'
NullVehicleLayer.java_implements = ' VehicleLayerInterface '
NullVehicleLayer.java_interfaces = ->
  return {VehicleLayerInterface}
NullVehicleLayer._jinit = (self) ->
  return self
NullVehicleLayer.new = ->
  return NullVehicleLayer._jinit(setmetatable({}, NullVehicleLayer))
NullVehicleLayer.getName = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullVehicleLayer.getGroupInterface = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullVehicleLayer.setPosition = (x, y, z) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullVehicleLayer.getHeight = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullVehicleLayer.getWidth = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullVehicleLayer.getHalfHeight = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullVehicleLayer.getHalfWidth = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullVehicleLayer.getXP = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullVehicleLayer.getYP = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullVehicleLayer.getZP = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullVehicleLayer.getX2 = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullVehicleLayer.getY2 = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullVehicleLayer.getZ2 = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullVehicleLayer.isVisible = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullVehicleLayer.moveDXYZ = (dx, dy, dz) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullVehicleLayer.setVisible = (visible) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullVehicleLayer.implmentsTickableInterface = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullVehicleLayer.implmentsCollidableInterface = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullVehicleLayer.implmentsGameInputInterface = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullVehicleLayer.implmentsArtificialIntelligenceCompositeInterface = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullVehicleLayer.getType = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullVehicleLayer.getVehicleProperties = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullVehicleLayer.getGameKeyEventList = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullVehicleLayer.getSpeedBasicDecimal = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullVehicleLayer.isReadyForExplosion = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullVehicleLayer.getRotationAnimationInterface = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullVehicleLayer.setRotationAnimationInterface = (animationInterface) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullVehicleLayer.isDestroyed = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullVehicleLayer.isFinish = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullVehicleLayer.getFinalPosition = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullVehicleLayer.handleFinish = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullVehicleLayer.getGeographicMapCellPositionTracking = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullVehicleLayer.getGeographicMapCellHistoryArray = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullVehicleLayer.setGeographicMapCellHistoryArray = (geographicMapCellHistory) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullVehicleLayer.paint = (graphics) =>
  return
NullVehicleLayer.paintThreed = (graphics) =>
  return
NullVehicleLayer.NULL_VEHICLE_LAYER = NullVehicleLayer.new()
return NullVehicleLayer

