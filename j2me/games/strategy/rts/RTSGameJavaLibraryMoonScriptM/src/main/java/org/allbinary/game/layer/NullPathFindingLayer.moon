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

