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
WaypointBehaviorBase.__index = WaypointBehaviorBase
WaypointBehaviorBase.className = 'WaypointBehaviorBase'
WaypointBehaviorBase.javaClassName = 'org.allbinary.game.layer.WaypointBehaviorBase'
WaypointBehaviorBase.java_implements = ' TickableInterface '
WaypointBehaviorBase.java_interfaces = ->
  return {TickableInterface}
WaypointBehaviorBase._init_fields = =>
  if self.ownedWaypointList == nil
    self.ownedWaypointList = nil
  self.waypointOverridesAttacking = true
  self.waypoint = WaypointBase.NULL_WAYPOINT_BASE
  self.steeringVisitorList = BasicArrayListD.new()
  return
WaypointBehaviorBase._jinit = (self) ->
  WaypointBehaviorBase._init_fields(self)
  self.ownedWaypointList = BasicArrayListS.new(1)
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
  return self.ownedWaypointList
WaypointBehaviorBase.getWaypoint = =>
  return self.waypoint
WaypointBehaviorBase.setWaypoint = (waypoint) =>
  self.waypoint = waypoint
  return
WaypointBehaviorBase.getSteeringVisitorList = =>
  return self.steeringVisitorList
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

