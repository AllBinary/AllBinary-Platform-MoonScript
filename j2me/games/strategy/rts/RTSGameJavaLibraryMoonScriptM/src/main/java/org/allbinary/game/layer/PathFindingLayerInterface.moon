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
PathFindingLayerInterface = {}
package.loaded['org.allbinary.game.layer.PathFindingLayerInterface'] = PathFindingLayerInterface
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
DestroyableInterface = require('org.allbinary.game.combat.destroy.DestroyableInterface')
GroupInterfaceCompositeInterface = require('org.allbinary.game.identification.GroupInterfaceCompositeInterface')
GameKeyEventSourceInterface = require('org.allbinary.game.input.GameKeyEventSourceInterface')
WaypointLayerInterface = require('org.allbinary.game.layer.waypoint.WaypointLayerInterface')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
GeographicMapCellPositionAreaBase = java_lazy('org.allbinary.game.layer.GeographicMapCellPositionAreaBase')
RTSLayer2LogHelper = java_lazy('org.allbinary.game.layer.RTSLayer2LogHelper')
SelectionHudPaintable = java_lazy('org.allbinary.game.layer.SelectionHudPaintable')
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
PathFindingLayerInterface.__index = PathFindingLayerInterface
PathFindingLayerInterface.className = 'PathFindingLayerInterface'
PathFindingLayerInterface.javaClassName = 'org.allbinary.game.layer.PathFindingLayerInterface'
setmetatable(PathFindingLayerInterface, {__index: WaypointLayerInterface})
PathFindingLayerInterface.java_interfaces = ->
  return {WaypointLayerInterface, GameKeyEventSourceInterface, GroupInterfaceCompositeInterface, DestroyableInterface}
PathFindingLayerInterface.getEndGeographicMapCellPositionList = =>
  error('abstract method getEndGeographicMapCellPositionList')
  return
PathFindingLayerInterface.shouldHandleStartSameAsEnd = =>
  error('abstract method shouldHandleStartSameAsEnd')
  return
PathFindingLayerInterface.getGeographicMapCellPositionArea = =>
  error('abstract method getGeographicMapCellPositionArea')
  return
PathFindingLayerInterface.getHudPaintable = =>
  error('abstract method getHudPaintable')
  return
PathFindingLayerInterface.handleCost = (ownerLayer) =>
  error('abstract method handleCost')
  return
PathFindingLayerInterface.getParentLayer = =>
  error('abstract method getParentLayer')
  return
PathFindingLayerInterface.getRTSLayer2LogHelper = =>
  error('abstract method getRTSLayer2LogHelper')
  return
PathFindingLayerInterface.setTarget = (targetGameLayer) =>
  error('abstract method setTarget')
  return
return PathFindingLayerInterface

