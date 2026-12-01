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
WaypointLayerInterface = {}
package.loaded['org.allbinary.game.layer.waypoint.WaypointLayerInterface'] = WaypointLayerInterface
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
CaptionAnimationHelperBase = java_lazy('org.allbinary.animation.caption.CaptionAnimationHelperBase')
WaypointBehaviorBase = java_lazy('org.allbinary.game.layer.WaypointBehaviorBase')
TrackingEvent = java_lazy('org.allbinary.game.tracking.TrackingEvent')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
GeographicMapCellHistory = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellHistory')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
Waypoint2LogHelper = java_lazy('org.allbinary.game.layer.waypoint.Waypoint2LogHelper')
WaypointLogHelper = java_lazy('org.allbinary.game.layer.waypoint.WaypointLogHelper')
WaypointRunnableLogHelper = java_lazy('org.allbinary.game.layer.waypoint.WaypointRunnableLogHelper')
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
WaypointLayerInterface.__index = WaypointLayerInterface
WaypointLayerInterface.className = 'WaypointLayerInterface'
WaypointLayerInterface.javaClassName = 'org.allbinary.game.layer.waypoint.WaypointLayerInterface'
WaypointLayerInterface.init = (geographicMapCellHistory, geographicMapCellPositionBasicArrayList) =>
  error('abstract method init')
  return
WaypointLayerInterface.getMoveOutOfBuildAreaPath = (geographicMapCellPosition) =>
  error('abstract method getMoveOutOfBuildAreaPath')
  return
WaypointLayerInterface.setClosestGeographicMapCellHistory = (pathsList) =>
  error('abstract method setClosestGeographicMapCellHistory')
  return
WaypointLayerInterface.teleportTo = (geographicMapCellPosition) =>
  error('abstract method teleportTo')
  return
WaypointLayerInterface.setLoad = (resource) =>
  error('abstract method setLoad')
  return
WaypointLayerInterface.getSurroundingGeographicMapCellPositionList = =>
  error('abstract method getSurroundingGeographicMapCellPositionList')
  return
WaypointLayerInterface.isSelected = =>
  error('abstract method isSelected')
  return
WaypointLayerInterface.shouldAddWaypointFromBuilding = =>
  error('abstract method shouldAddWaypointFromBuilding')
  return
WaypointLayerInterface.isShowMoreCaptionStates = =>
  error('abstract method isShowMoreCaptionStates')
  return
WaypointLayerInterface.trackTo = (reason) =>
  error('abstract method trackTo')
  return
WaypointLayerInterface.trackToDXY = (dx, dy) =>
  error('abstract method trackToDXY')
  return
WaypointLayerInterface.buildingChase = (allbinaryLayer, cellPosition) =>
  error('abstract method buildingChase')
  return
WaypointLayerInterface.getTrackingEvent = =>
  error('abstract method getTrackingEvent')
  return
WaypointLayerInterface.allStop = =>
  error('abstract method allStop')
  return
WaypointLayerInterface.isWaypointListEmptyOrOnlyTargets = =>
  error('abstract method isWaypointListEmptyOrOnlyTargets')
  return
WaypointLayerInterface.getCurrentGeographicMapCellPosition = =>
  error('abstract method getCurrentGeographicMapCellPosition')
  return
WaypointLayerInterface.getTopLeftGeographicMapCellPosition = =>
  error('abstract method getTopLeftGeographicMapCellPosition')
  return
WaypointLayerInterface.getCaptionAnimationHelper = =>
  error('abstract method getCaptionAnimationHelper')
  return
WaypointLayerInterface.getWaypointBehavior = =>
  error('abstract method getWaypointBehavior')
  return
WaypointLayerInterface.getWaypointLogHelper = =>
  error('abstract method getWaypointLogHelper')
  return
WaypointLayerInterface.getWaypoint2LogHelper = =>
  error('abstract method getWaypoint2LogHelper')
  return
WaypointLayerInterface.getWaypointRunnableLogHelper = =>
  error('abstract method getWaypointRunnableLogHelper')
  return
return WaypointLayerInterface

