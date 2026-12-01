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
-- package org.allbinary.game.layer.waypoint
Waypoint2LogHelper = {}
package.loaded['org.allbinary.game.layer.waypoint.Waypoint2LogHelper'] = Waypoint2LogHelper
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
WaypointBehaviorBase = java_lazy('org.allbinary.game.layer.WaypointBehaviorBase')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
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
Waypoint2LogHelper.__index = Waypoint2LogHelper
Waypoint2LogHelper.className = 'Waypoint2LogHelper'
Waypoint2LogHelper.javaClassName = 'org.allbinary.game.layer.waypoint.Waypoint2LogHelper'
Waypoint2LogHelper._jinit = (self) ->
  return self
Waypoint2LogHelper.new = ->
  return Waypoint2LogHelper._jinit(setmetatable({}, Waypoint2LogHelper))
Waypoint2LogHelper.getInstance = ->
  return Waypoint2LogHelper.instance_f
Waypoint2LogHelper.initRange = (associatedAdvancedRTSGameLayer, closeRange, sensorRange) =>
  return
Waypoint2LogHelper.processPossibleTarget = (associatedAdvancedRTSGameLayer, unitWaypointBehavior2, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed) =>
  return
Waypoint2LogHelper.processSetTarget = (associatedAdvancedRTSGameLayer, unitWaypointBehavior2, layerInterface, anotherTargetDistance) =>
  return
Waypoint2LogHelper.processPossibleTargetCloser = (associatedAdvancedRTSGameLayer, unitWaypointBehavior2, layerInterface, anotherTargetDistance) =>
  return
Waypoint2LogHelper.setTarget = (associatedAdvancedRTSGameLayer, unitWaypointBehavior2, layerInterface, anotherTargetDistance) =>
  return
Waypoint2LogHelper.setTargetPath = (associatedAdvancedRTSGameLayer) =>
  return
Waypoint2LogHelper.setTargetPathIgnoreNewPath = (associatedAdvancedRTSGameLayer, unitWaypointBehavior2) =>
  return
Waypoint2LogHelper.processWaypoint = (associatedAdvancedRTSGameLayer, unitWaypointBehavior2, targetLayer, size) =>
  return
Waypoint2LogHelper.processWaypointTracked = (associatedAdvancedRTSGameLayer, unitWaypointBehavior2) =>
  return
Waypoint2LogHelper.processWaypointTrackedVisit = (associatedAdvancedRTSGameLayer, geographicMapCellPosition) =>
  return
Waypoint2LogHelper.processWaypointTrackedWithoutProgress = (associatedAdvancedRTSGameLayer, reason) =>
  return
Waypoint2LogHelper.wander = (associatedAdvancedRTSGameLayer) =>
  return
Waypoint2LogHelper.targetDestroyed = (associatedAdvancedRTSGameLayer) =>
  return
Waypoint2LogHelper.processTargeting = (associatedAdvancedRTSGameLayer, dx, dy) =>
  return
Waypoint2LogHelper.processTargetingNonWayPoint = (associatedAdvancedRTSGameLayer, dx, dy) =>
  return
Waypoint2LogHelper.removeWaypoint = (associatedAdvancedRTSGameLayer, unitWaypointBehavior2, waypointLayer, reason) =>
  return
Waypoint2LogHelper.removeWaypointList = (associatedAdvancedRTSGameLayer, unitWaypointBehavior2, list) =>
  return
Waypoint2LogHelper.removeWaypointClear = (associatedAdvancedRTSGameLayer) =>
  return
Waypoint2LogHelper.clearTarget = (associatedAdvancedRTSGameLayer) =>
  return
Waypoint2LogHelper.addWaypointFromUser = (associatedAdvancedRTSGameLayer, advancedRTSGameLayer) =>
  return
Waypoint2LogHelper.targetMovedSoRetarget = (associatedAdvancedRTSGameLayer) =>
  return
Waypoint2LogHelper.instance_f = Waypoint2LogHelper.new()
return Waypoint2LogHelper

