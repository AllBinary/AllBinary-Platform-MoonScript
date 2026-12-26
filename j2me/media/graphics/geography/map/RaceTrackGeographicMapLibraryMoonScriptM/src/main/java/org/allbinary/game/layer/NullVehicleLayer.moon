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
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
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
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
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

