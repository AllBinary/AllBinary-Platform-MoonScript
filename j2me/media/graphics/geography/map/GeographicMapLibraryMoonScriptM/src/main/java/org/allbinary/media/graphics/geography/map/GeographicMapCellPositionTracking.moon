-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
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
-- package org.allbinary.media.graphics.geography.map
GeographicMapCellPositionTracking = {}
package.loaded['org.allbinary.media.graphics.geography.map.GeographicMapCellPositionTracking'] = GeographicMapCellPositionTracking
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
AllBinaryGameCanvasInterface = java_lazy('org.allbinary.game.displayable.canvas.AllBinaryGameCanvasInterface')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
BasicGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMap')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
GeographicMapCellType = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellType')
GeographicMapCompositeInterface = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface')
SimpleGeographicMapCellPositionFactory = java_lazy('org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory')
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
GeographicMapCellPositionTracking.__index = GeographicMapCellPositionTracking
GeographicMapCellPositionTracking.className = 'GeographicMapCellPositionTracking'
GeographicMapCellPositionTracking.javaClassName = 'org.allbinary.media.graphics.geography.map.GeographicMapCellPositionTracking'
GeographicMapCellPositionTracking._init_fields = =>
  self.currentGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  self.previousGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  self.newGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  self.currentCellType = GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE
  return
GeographicMapCellPositionTracking._jinit = (self) ->
  GeographicMapCellPositionTracking._init_fields(self)
  return self
GeographicMapCellPositionTracking.new = (...) ->
  self = setmetatable({}, GeographicMapCellPositionTracking)
  GeographicMapCellPositionTracking._jinit(self, ...)
  return self
GeographicMapCellPositionTracking.getCurrentOverCellType = (geographicMap) =>
  geographicMapCellPosition = self.currentGeographicMapCellPosition
  if not rawequal(geographicMapCellPosition, self.previousGeographicMapCellPosition)
    self.currentCellType = geographicMap\getCellTypeAt(geographicMapCellPosition)
  return self.currentCellType
GeographicMapCellPositionTracking.updateStart = (gameCanvasInterface, layer) =>
  if not rawequal(gameCanvasInterface, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    geographicMapCompositeInterface = gameCanvasInterface\getLayerManager()
    geographicMapInterface = geographicMapCompositeInterface\getGeographicMapInterface()[1]
    self.newGeographicMapCellPosition = geographicMapInterface\getCellPositionAtXY(layer\getXP() + layer\getHalfWidth(), layer\getYP() + layer\getHalfHeight())
    if not rawequal(self.newGeographicMapCellPosition, self.currentGeographicMapCellPosition)
      self.currentGeographicMapCellPosition = self.newGeographicMapCellPosition
      return true
  return false
GeographicMapCellPositionTracking.updateEnd = =>
  if not rawequal(self.currentGeographicMapCellPosition, self.previousGeographicMapCellPosition)
    self.previousGeographicMapCellPosition = self.currentGeographicMapCellPosition
    return true
  return false
GeographicMapCellPositionTracking.getPreviousGeographicMapCellPosition = =>
  return self.previousGeographicMapCellPosition
GeographicMapCellPositionTracking.getCurrentGeographicMapCellPosition = =>
  return self.currentGeographicMapCellPosition
return GeographicMapCellPositionTracking

