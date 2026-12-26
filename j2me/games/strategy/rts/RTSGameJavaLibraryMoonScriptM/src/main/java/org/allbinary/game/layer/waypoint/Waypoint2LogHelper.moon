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
PathFindingLayerInterface = java_lazy('org.allbinary.game.layer.PathFindingLayerInterface')
WaypointBehaviorBase = java_lazy('org.allbinary.game.layer.WaypointBehaviorBase')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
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

