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
-- package org.allbinary.media.graphics.geography.map.racetrack
RaceTrackData = {}
package.loaded['org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData'] = RaceTrackData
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
Image = java_lazy('javax.microedition.lcdui.Image')
NullImage = java_lazy('javax.microedition.lcdui.NullImage')
CellPosition = java_lazy('org.allbinary.graphics.CellPosition')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
RaceTrackData.__index = RaceTrackData
RaceTrackData.className = 'RaceTrackData'
RaceTrackData.javaClassName = 'org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData'
RaceTrackData._init_fields = =>
  self.tileSetImage = NullImage.NULL_IMAGE
  self.miniTileSetImage = NullImage.NULL_IMAGE
  self.cellWidth = 0
  self.cellHeight = 0
  self.miniCellWidth = 0
  self.miniCellHeight = 0
  self.mapArray = NullUtil.getInstance().NULL_INT_ARRAY_ARRAY
  self.cellTypeIdToGeographicMapCellTypeArray = NullUtil.getInstance().NULL_INT_ARRAY
  self.NO_OVER_PASSES_ARRAY = java_new_array(nil, 0)
  self.overPassGeographicMapCellPositionArray = self.NO_OVER_PASSES_ARRAY
  if self.id == nil
    self.id = nil
  return
RaceTrackData._jinit = (self, id, cellWidth, cellHeight, miniCellWidth, miniCellHeight, cellTypeIdToGeographicMapCellTypeArray, mapArray) ->
  RaceTrackData._init_fields(self)
  self.id = id
  self.cellWidth = cellWidth
  self.cellHeight = cellHeight
  self.miniCellWidth = miniCellWidth
  self.miniCellHeight = miniCellHeight
  self.mapArray = mapArray
  self.cellTypeIdToGeographicMapCellTypeArray = cellTypeIdToGeographicMapCellTypeArray
  return self
RaceTrackData.new = (...) ->
  self = setmetatable({}, RaceTrackData)
  RaceTrackData._jinit(self, ...)
  return self
RaceTrackData.setMapArray = (mapArray) =>
  self.mapArray = mapArray
  return
RaceTrackData.getMapArray = =>
  return self.mapArray
RaceTrackData.setCellTypeIdToGeographicMapCellTypeArray = (cellTypeIdToGeographicMapCellTypeArray) =>
  self.cellTypeIdToGeographicMapCellTypeArray = cellTypeIdToGeographicMapCellTypeArray
  return
RaceTrackData.getCellTypeIdToGeographicMapCellTypeArray = =>
  return self.cellTypeIdToGeographicMapCellTypeArray
RaceTrackData.setCellWidth = (cellWidth) =>
  self.cellWidth = cellWidth
  return
RaceTrackData.getCellWidth = =>
  return self.cellWidth
RaceTrackData.setCellHeight = (cellHeight) =>
  self.cellHeight = cellHeight
  return
RaceTrackData.getCellHeight = =>
  return self.cellHeight
RaceTrackData.getOverPassGeographicMapCellPositionArray = =>
  return self.overPassGeographicMapCellPositionArray
RaceTrackData.setOverPassGeographicMapCellPositionArray = (overPassGeographicMapCellPositionArray) =>
  self.overPassGeographicMapCellPositionArray = overPassGeographicMapCellPositionArray
  return
RaceTrackData.getTileSetImage = =>
  return self.tileSetImage
RaceTrackData.setTileSetImage = (tileSetImage) =>
  self.tileSetImage = tileSetImage
  return
RaceTrackData.getMiniTileSetImage = =>
  return self.miniTileSetImage
RaceTrackData.setMiniTileSetImage = (miniTileSetImage) =>
  self.miniTileSetImage = miniTileSetImage
  return
RaceTrackData.getMiniCellWidth = =>
  return self.miniCellWidth
RaceTrackData.setMiniCellWidth = (miniCellWidth) =>
  self.miniCellWidth = miniCellWidth
  return
RaceTrackData.getMiniCellHeight = =>
  return self.miniCellHeight
RaceTrackData.setMiniCellHeight = (miniCellHeight) =>
  self.miniCellHeight = miniCellHeight
  return
RaceTrackData.setId = (id) =>
  self.id = id
  return
RaceTrackData.getId = =>
  return self.id
return RaceTrackData

