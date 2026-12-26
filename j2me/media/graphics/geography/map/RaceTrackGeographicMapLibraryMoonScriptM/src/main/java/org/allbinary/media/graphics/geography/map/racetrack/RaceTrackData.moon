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
Image = java_lazy('javax.microedition.lcdui.Image')
NullImage = java_lazy('javax.microedition.lcdui.NullImage')
CellPosition = java_lazy('org.allbinary.graphics.CellPosition')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
RaceTrackData.__index = RaceTrackData
RaceTrackData.className = 'RaceTrackData'
RaceTrackData.javaClassName = 'org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData'
RaceTrackData._init_fields = =>
  self.tileSetImage_pRaceTrackData = NullImage.NULL_IMAGE
  self.miniTileSetImage_pRaceTrackData = NullImage.NULL_IMAGE
  self.cellWidth_pRaceTrackData = 0
  self.cellHeight_pRaceTrackData = 0
  self.miniCellWidth_pRaceTrackData = 0
  self.miniCellHeight_pRaceTrackData = 0
  self.mapArray_pRaceTrackData = NullUtil.getInstance().NULL_INT_ARRAY_ARRAY
  self.cellTypeIdToGeographicMapCellTypeArray_pRaceTrackData = NullUtil.getInstance().NULL_INT_ARRAY
  self.NO_OVER_PASSES_ARRAY_pRaceTrackData = java_new_array(nil, 0)
  self.overPassGeographicMapCellPositionArray_pRaceTrackData = self.NO_OVER_PASSES_ARRAY_pRaceTrackData
  if self.id_pRaceTrackData == nil
    self.id_pRaceTrackData = nil
  return
RaceTrackData._jinit = (self, id, cellWidth, cellHeight, miniCellWidth, miniCellHeight, cellTypeIdToGeographicMapCellTypeArray, mapArray) ->
  RaceTrackData._init_fields(self)
  self.id_pRaceTrackData = id
  self.cellWidth_pRaceTrackData = cellWidth
  self.cellHeight_pRaceTrackData = cellHeight
  self.miniCellWidth_pRaceTrackData = miniCellWidth
  self.miniCellHeight_pRaceTrackData = miniCellHeight
  self.mapArray_pRaceTrackData = mapArray
  self.cellTypeIdToGeographicMapCellTypeArray_pRaceTrackData = cellTypeIdToGeographicMapCellTypeArray
  return self
RaceTrackData.new = (...) ->
  self = setmetatable({}, RaceTrackData)
  RaceTrackData._jinit(self, ...)
  return self
RaceTrackData.setMapArray = (mapArray) =>
  self.mapArray_pRaceTrackData = mapArray
  return
RaceTrackData.getMapArray = =>
  return self.mapArray_pRaceTrackData
RaceTrackData.setCellTypeIdToGeographicMapCellTypeArray = (cellTypeIdToGeographicMapCellTypeArray) =>
  self.cellTypeIdToGeographicMapCellTypeArray_pRaceTrackData = cellTypeIdToGeographicMapCellTypeArray
  return
RaceTrackData.getCellTypeIdToGeographicMapCellTypeArray = =>
  return self.cellTypeIdToGeographicMapCellTypeArray_pRaceTrackData
RaceTrackData.setCellWidth = (cellWidth) =>
  self.cellWidth_pRaceTrackData = cellWidth
  return
RaceTrackData.getCellWidth = =>
  return self.cellWidth_pRaceTrackData
RaceTrackData.setCellHeight = (cellHeight) =>
  self.cellHeight_pRaceTrackData = cellHeight
  return
RaceTrackData.getCellHeight = =>
  return self.cellHeight_pRaceTrackData
RaceTrackData.getOverPassGeographicMapCellPositionArray = =>
  return self.overPassGeographicMapCellPositionArray_pRaceTrackData
RaceTrackData.setOverPassGeographicMapCellPositionArray = (overPassGeographicMapCellPositionArray) =>
  self.overPassGeographicMapCellPositionArray_pRaceTrackData = overPassGeographicMapCellPositionArray
  return
RaceTrackData.getTileSetImage = =>
  return self.tileSetImage_pRaceTrackData
RaceTrackData.setTileSetImage = (tileSetImage) =>
  self.tileSetImage_pRaceTrackData = tileSetImage
  return
RaceTrackData.getMiniTileSetImage = =>
  return self.miniTileSetImage_pRaceTrackData
RaceTrackData.setMiniTileSetImage = (miniTileSetImage) =>
  self.miniTileSetImage_pRaceTrackData = miniTileSetImage
  return
RaceTrackData.getMiniCellWidth = =>
  return self.miniCellWidth_pRaceTrackData
RaceTrackData.setMiniCellWidth = (miniCellWidth) =>
  self.miniCellWidth_pRaceTrackData = miniCellWidth
  return
RaceTrackData.getMiniCellHeight = =>
  return self.miniCellHeight_pRaceTrackData
RaceTrackData.setMiniCellHeight = (miniCellHeight) =>
  self.miniCellHeight_pRaceTrackData = miniCellHeight
  return
RaceTrackData.setId = (id) =>
  self.id_pRaceTrackData = id
  return
RaceTrackData.getId = =>
  return self.id_pRaceTrackData
return RaceTrackData

