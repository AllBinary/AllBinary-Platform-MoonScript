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
-- package org.allbinary.game.layer
RTSLayerLogHelper = {}
package.loaded['org.allbinary.game.layer.RTSLayerLogHelper'] = RTSLayerLogHelper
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
AngleInfo = java_lazy('org.allbinary.math.AngleInfo')
NamedAngle = java_lazy('org.allbinary.math.NamedAngle')
GeographicMapCellHistory = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellHistory')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
PathFindingLayerInterface = java_lazy('org.allbinary.game.layer.PathFindingLayerInterface')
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
RTSLayerLogHelper.__index = RTSLayerLogHelper
RTSLayerLogHelper.className = 'RTSLayerLogHelper'
RTSLayerLogHelper.javaClassName = 'org.allbinary.game.layer.RTSLayerLogHelper'
RTSLayerLogHelper._jinit = (self) ->
  return self
RTSLayerLogHelper.new = ->
  return RTSLayerLogHelper._jinit(setmetatable({}, RTSLayerLogHelper))
RTSLayerLogHelper.getInstance = ->
  return RTSLayerLogHelper.instance_f
RTSLayerLogHelper.setClosestGeographicMapCellHistory = (associatedAdvancedRTSGameLayer, pathsList) =>
  return
RTSLayerLogHelper.trackTo = (associatedAdvancedRTSGameLayer, nextUnvisitedPathGeographicMapCellPosition, dx, dy, reason) =>
  return
RTSLayerLogHelper.turnTo = (associatedAdvancedRTSGameLayer, dx, dy, angleInfo, angle, movementAngle, evading, targetAngle) =>
  return
RTSLayerLogHelper.doneMoving = (associatedAdvancedRTSGameLayer) =>
  return
RTSLayerLogHelper.closeEnough = (associatedAdvancedRTSGameLayer) =>
  return
RTSLayerLogHelper.movingLeft = (associatedAdvancedRTSGameLayer) =>
  return
RTSLayerLogHelper.movingRight = (associatedAdvancedRTSGameLayer) =>
  return
RTSLayerLogHelper.movingUp = (associatedAdvancedRTSGameLayer) =>
  return
RTSLayerLogHelper.movingDown = (associatedAdvancedRTSGameLayer) =>
  return
RTSLayerLogHelper.currentMoveEnded = (associatedAdvancedRTSGameLayer) =>
  return
RTSLayerLogHelper.evade = (associatedAdvancedRTSGameLayer) =>
  return
RTSLayerLogHelper.rotateLeft = (associatedAdvancedRTSGameLayer) =>
  return
RTSLayerLogHelper.rotateRight = (associatedAdvancedRTSGameLayer) =>
  return
RTSLayerLogHelper.handle = (associatedAdvancedRTSGameLayer, movementAngle) =>
  return
RTSLayerLogHelper.noRotation = (associatedAdvancedRTSGameLayer) =>
  return
RTSLayerLogHelper.notOnPath = (associatedAdvancedRTSGameLayer, geographicMapCellHistory, currentGeographicMapCellPosition, pathList) =>
  return
RTSLayerLogHelper.instance_f = RTSLayerLogHelper.new()
return RTSLayerLogHelper

