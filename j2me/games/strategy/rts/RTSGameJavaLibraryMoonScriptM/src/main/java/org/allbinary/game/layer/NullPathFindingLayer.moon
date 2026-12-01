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
NullPathFindingLayer = {}
package.loaded['org.allbinary.game.layer.NullPathFindingLayer'] = NullPathFindingLayer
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
Group = java_lazy('org.allbinary.game.identification.Group')
Waypoint2LogHelper = java_lazy('org.allbinary.game.layer.waypoint.Waypoint2LogHelper')
WaypointLogHelper = java_lazy('org.allbinary.game.layer.waypoint.WaypointLogHelper')
WaypointRunnableLogHelper = java_lazy('org.allbinary.game.layer.waypoint.WaypointRunnableLogHelper')
TrackingEvent = java_lazy('org.allbinary.game.tracking.TrackingEvent')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
GeographicMapCellHistory = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellHistory')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
PathFindingLayerInterface = require('org.allbinary.game.layer.PathFindingLayerInterface')
GeographicMapCellPositionAreaBase = java_lazy('org.allbinary.game.layer.GeographicMapCellPositionAreaBase')
RTSLayer2LogHelper = java_lazy('org.allbinary.game.layer.RTSLayer2LogHelper')
SelectionHudPaintable = java_lazy('org.allbinary.game.layer.SelectionHudPaintable')
WaypointBehaviorBase = java_lazy('org.allbinary.game.layer.WaypointBehaviorBase')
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
NullPathFindingLayer.__index = NullPathFindingLayer
NullPathFindingLayer.className = 'NullPathFindingLayer'
NullPathFindingLayer.javaClassName = 'org.allbinary.game.layer.NullPathFindingLayer'
NullPathFindingLayer.java_implements = ' PathFindingLayerInterface '
NullPathFindingLayer.java_interfaces = ->
  return {PathFindingLayerInterface}
NullPathFindingLayer._jinit = (self) ->
  return self
NullPathFindingLayer.new = ->
  return NullPathFindingLayer._jinit(setmetatable({}, NullPathFindingLayer))
NullPathFindingLayer.getName = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullPathFindingLayer.getEndGeographicMapCellPositionList = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullPathFindingLayer.shouldHandleStartSameAsEnd = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullPathFindingLayer.getGeographicMapCellPositionArea = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullPathFindingLayer.getHudPaintable = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullPathFindingLayer.handleCost = (ownerLayer) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullPathFindingLayer.getParentLayer = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullPathFindingLayer.getRTSLayer2LogHelper = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullPathFindingLayer.setTarget = (targetGameLayer) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullPathFindingLayer.init = (geographicMapCellHistory, geographicMapCellPositionBasicArrayList) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullPathFindingLayer.getMoveOutOfBuildAreaPath = (geographicMapCellPosition) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullPathFindingLayer.setClosestGeographicMapCellHistory = (pathsList) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullPathFindingLayer.teleportTo = (geographicMapCellPosition) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullPathFindingLayer.setLoad = (resource) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullPathFindingLayer.getSurroundingGeographicMapCellPositionList = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullPathFindingLayer.isSelected = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullPathFindingLayer.shouldAddWaypointFromBuilding = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullPathFindingLayer.isShowMoreCaptionStates = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullPathFindingLayer.trackTo = (reason) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullPathFindingLayer.trackToDXY = (dx, dy) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullPathFindingLayer.buildingChase = (allbinaryLayer, cellPosition) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullPathFindingLayer.getTrackingEvent = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullPathFindingLayer.allStop = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullPathFindingLayer.isWaypointListEmptyOrOnlyTargets = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullPathFindingLayer.getCurrentGeographicMapCellPosition = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullPathFindingLayer.getTopLeftGeographicMapCellPosition = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullPathFindingLayer.getCaptionAnimationHelper = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullPathFindingLayer.getWaypointBehavior = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullPathFindingLayer.getWaypointLogHelper = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullPathFindingLayer.getWaypoint2LogHelper = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullPathFindingLayer.getWaypointRunnableLogHelper = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullPathFindingLayer.getGroupInterface = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullPathFindingLayer.isDestroyed = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullPathFindingLayer.getSourceId = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullPathFindingLayer.NULL_PATH_FINDING_LAYER = NullPathFindingLayer.new()
return NullPathFindingLayer

