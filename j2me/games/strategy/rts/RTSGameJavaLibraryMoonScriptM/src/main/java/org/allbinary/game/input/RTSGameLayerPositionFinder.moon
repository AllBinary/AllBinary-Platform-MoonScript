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
-- package org.allbinary.game.input
RTSGameLayerPositionFinder = {}
package.loaded['org.allbinary.game.input.RTSGameLayerPositionFinder'] = RTSGameLayerPositionFinder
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
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
DropCellPositionHistory = java_lazy('org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory')
LayerPositionFinderInterface = require('org.allbinary.game.input.LayerPositionFinderInterface')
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
RTSGameLayerPositionFinder.__index = RTSGameLayerPositionFinder
RTSGameLayerPositionFinder.className = 'RTSGameLayerPositionFinder'
RTSGameLayerPositionFinder.javaClassName = 'org.allbinary.game.input.RTSGameLayerPositionFinder'
RTSGameLayerPositionFinder.java_implements = ' LayerPositionFinderInterface '
RTSGameLayerPositionFinder.java_interfaces = ->
  return {LayerPositionFinderInterface}
RTSGameLayerPositionFinder.getInstance = ->
  return RTSGameLayerPositionFinder.instance_f
RTSGameLayerPositionFinder._jinit = (self) ->
  return self
RTSGameLayerPositionFinder.new = (...) ->
  self = setmetatable({}, RTSGameLayerPositionFinder)
  RTSGameLayerPositionFinder._jinit(self, ...)
  return self
RTSGameLayerPositionFinder.getLayerInterface = (geographicMapCellPosition) =>
  return DropCellPositionHistory.getInstance()\getLayerInterface(geographicMapCellPosition)
RTSGameLayerPositionFinder.instance_f = RTSGameLayerPositionFinder.new()
return RTSGameLayerPositionFinder

