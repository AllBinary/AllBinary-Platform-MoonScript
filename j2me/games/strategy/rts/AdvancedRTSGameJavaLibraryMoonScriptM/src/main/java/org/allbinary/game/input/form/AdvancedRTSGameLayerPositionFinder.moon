-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2006 AllBinary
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
-- package org.allbinary.game.input.form
AdvancedRTSGameLayerPositionFinder = {}
package.loaded['org.allbinary.game.input.form.AdvancedRTSGameLayerPositionFinder'] = AdvancedRTSGameLayerPositionFinder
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
LayerPositionFinderInterface = java_lazy('org.allbinary.game.input.LayerPositionFinderInterface')
WaypointCellPositionHistory = java_lazy('org.allbinary.game.layer.waypoint.WaypointCellPositionHistory')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
DropCellPositionHistory = java_lazy('org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory')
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
AdvancedRTSGameLayerPositionFinder.__index = AdvancedRTSGameLayerPositionFinder
AdvancedRTSGameLayerPositionFinder.className = 'AdvancedRTSGameLayerPositionFinder'
AdvancedRTSGameLayerPositionFinder.javaClassName = 'org.allbinary.game.input.form.AdvancedRTSGameLayerPositionFinder'
AdvancedRTSGameLayerPositionFinder.java_implements = ' LayerPositionFinderInterface '
AdvancedRTSGameLayerPositionFinder.java_interfaces = ->
  return {LayerPositionFinderInterface}
AdvancedRTSGameLayerPositionFinder.getInstance = ->
  return AdvancedRTSGameLayerPositionFinder.instance_f
AdvancedRTSGameLayerPositionFinder._jinit = (self) ->
  return self
AdvancedRTSGameLayerPositionFinder.new = (...) ->
  self = setmetatable({}, AdvancedRTSGameLayerPositionFinder)
  AdvancedRTSGameLayerPositionFinder._jinit(self, ...)
  return self
AdvancedRTSGameLayerPositionFinder.getLayerInterface = (geographicMapCellPosition) =>
  layerInterface = DropCellPositionHistory.getInstance()\getLayerInterface(geographicMapCellPosition)
  if rawequal(layerInterface, AllBinaryLayer.NULL_ALLBINARY_LAYER)
    layerInterface = WaypointCellPositionHistory.getInstance()\getLayerInterface(geographicMapCellPosition)
  return layerInterface
AdvancedRTSGameLayerPositionFinder.instance_f = AdvancedRTSGameLayerPositionFinder.new()
return AdvancedRTSGameLayerPositionFinder

