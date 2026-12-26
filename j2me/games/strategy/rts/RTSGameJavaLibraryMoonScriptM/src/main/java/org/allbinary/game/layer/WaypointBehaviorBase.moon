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
WaypointBehaviorBase = {}
package.loaded['org.allbinary.game.layer.WaypointBehaviorBase'] = WaypointBehaviorBase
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
CollidableDestroyableDamageableLayer = java_lazy('org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer')
WaypointBase = java_lazy('org.allbinary.game.layer.waypoint.WaypointBase')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
TickableInterface = java_lazy('org.allbinary.game.tick.TickableInterface')
AllBinaryLayerManager = java_lazy('org.allbinary.layer.AllBinaryLayerManager')
GeographicMapCellHistory = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellHistory')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
BasicArrayListS = java_lazy('org.allbinary.util.BasicArrayListS')
PathFindingLayerInterface = java_lazy('org.allbinary.game.layer.PathFindingLayerInterface')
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
WaypointBehaviorBase.__index = WaypointBehaviorBase
WaypointBehaviorBase.className = 'WaypointBehaviorBase'
WaypointBehaviorBase.javaClassName = 'org.allbinary.game.layer.WaypointBehaviorBase'
WaypointBehaviorBase.java_implements = ' TickableInterface '
WaypointBehaviorBase.java_interfaces = ->
  return {TickableInterface}
WaypointBehaviorBase._init_fields = =>
  if self.ownedWaypointList_pWaypointBehaviorBase == nil
    self.ownedWaypointList_pWaypointBehaviorBase = nil
  self.waypointOverridesAttacking = true
  self.waypoint_pWaypointBehaviorBase = WaypointBase.NULL_WAYPOINT_BASE
  self.steeringVisitorList_pWaypointBehaviorBase = BasicArrayListD.new()
  return
WaypointBehaviorBase._jinit = (self) ->
  WaypointBehaviorBase._init_fields(self)
  self.ownedWaypointList_pWaypointBehaviorBase = BasicArrayListS.new(1)
  return self
WaypointBehaviorBase.new = (...) ->
  self = setmetatable({}, WaypointBehaviorBase)
  WaypointBehaviorBase._jinit(self, ...)
  return self
WaypointBehaviorBase.getName = =>
  return (getmetatable(self).javaClassName or getmetatable(self).className)
WaypointBehaviorBase.isRunning = =>
  return false
WaypointBehaviorBase.processTick = (allBinaryLayerManager) =>
  return
WaypointBehaviorBase.getOwnedWaypointList = =>
  return self.ownedWaypointList_pWaypointBehaviorBase
WaypointBehaviorBase.getWaypoint = =>
  return self.waypoint_pWaypointBehaviorBase
WaypointBehaviorBase.setWaypoint = (waypoint) =>
  self.waypoint_pWaypointBehaviorBase = waypoint
  return
WaypointBehaviorBase.getSteeringVisitorList = =>
  return self.steeringVisitorList_pWaypointBehaviorBase
WaypointBehaviorBase.getMovementLogicAsString = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
WaypointBehaviorBase.isWaypointListEmptyOrOnlyTargets = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
WaypointBehaviorBase.isInSensorRange = (layerInterface, targetDistance) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
WaypointBehaviorBase.getCurrentTargetLayerInterface = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
WaypointBehaviorBase.getCurrentTargetingStateString = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
WaypointBehaviorBase.isTrackingWaypoint = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
WaypointBehaviorBase.getCurrentPathGeographicMapCellPosition = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
WaypointBehaviorBase.getCurrentGeographicMapCellHistory = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
WaypointBehaviorBase.isWaypointOverridesAttacking = =>
  return self.waypointOverridesAttacking
WaypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
WaypointBehaviorBase.needToMove = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
WaypointBehaviorBase.setWaypointPathsList = (waypointPathsList) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
WaypointBehaviorBase.getWaypointPathsList = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
WaypointBehaviorBase.setTarget = (layerInterface) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
WaypointBehaviorBase.setTargetWithDistance = (layerInterface, anotherTargetDistance) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
WaypointBehaviorBase.clearTarget = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
WaypointBehaviorBase.updatePathOnTargetMove = (reason) =>
  return
return WaypointBehaviorBase

