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
SimpleGeographicMap = {}
package.loaded['org.allbinary.media.graphics.geography.map.SimpleGeographicMap'] = SimpleGeographicMap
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
AllBinaryTiledLayer = java_lazy('org.allbinary.game.layer.AllBinaryTiledLayer')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
GeographicMapCellType = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellType')
GeographicMapCellTypeFactory = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory')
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
SimpleGeographicMap.__index = SimpleGeographicMap
SimpleGeographicMap.className = 'SimpleGeographicMap'
SimpleGeographicMap.javaClassName = 'org.allbinary.media.graphics.geography.map.SimpleGeographicMap'
SimpleGeographicMap._init_fields = =>
  self.commonStrings = CommonStrings.getInstance()
  if self.id == nil
    self.id = nil
  if self.name_f == nil
    self.name_f = nil
  if self.cellTypeIdToGeographicMapCellType == nil
    self.cellTypeIdToGeographicMapCellType = nil
  if self.tiledLayer == nil
    self.tiledLayer = nil
  self.foregroundBasicColor = BasicColorFactory.getInstance().NULL_COLOR
  self.backgroundBasicColor = BasicColorFactory.getInstance().NULL_COLOR
  self.geographicMapCellTypeFactory = GeographicMapCellTypeFactory.getInstance()
  return
SimpleGeographicMap._jinit = (self, id, name, cellTypeIdToGeographicMapCellType, tiledLayer, foregroundBasicColor, backgroundBasicColor) ->
  SimpleGeographicMap._init_fields(self)
  self.id = id
  self.name_f = name
  self.cellTypeIdToGeographicMapCellType = cellTypeIdToGeographicMapCellType
  self.tiledLayer = tiledLayer
  self\setBackgroundBasicColor(backgroundBasicColor)
  self\setForegroundBasicColor(foregroundBasicColor)
  return self
SimpleGeographicMap.new = (...) ->
  self = setmetatable({}, SimpleGeographicMap)
  SimpleGeographicMap._jinit(self, ...)
  return self
SimpleGeographicMap.getId = =>
  return self.id
SimpleGeographicMap.getName = =>
  return self.name_f
SimpleGeographicMap.reset = =>
  return
SimpleGeographicMap.getAllBinaryTiledLayer = =>
  return self.tiledLayer
SimpleGeographicMap.getCellTypeAt = (cellPosition) =>
  i_column = cellPosition\getColumn()
  i_row = cellPosition\getRow()
  cellTypeId = self.tiledLayer\getCell(i_column, i_row)
  if cellTypeId < 0
    cellTypeId = self.tiledLayer\getAnimatedTile(cellTypeId)
  return self.geographicMapCellTypeFactory\get(self.cellTypeIdToGeographicMapCellType[cellTypeId + 1])
SimpleGeographicMap.getCellTypeFromMapCellTypeInt = (cellTypeId) =>
  return self.cellTypeIdToGeographicMapCellType[cellTypeId + 1]
SimpleGeographicMap.getForegroundBasicColor = =>
  return self.foregroundBasicColor
SimpleGeographicMap.setForegroundBasicColor = (foregroundBasicColor) =>
  self.foregroundBasicColor = foregroundBasicColor
  return
SimpleGeographicMap.getBackgroundBasicColor = =>
  return self.backgroundBasicColor
SimpleGeographicMap.setBackgroundBasicColor = (backgroundBasicColor) =>
  self.backgroundBasicColor = backgroundBasicColor
  return
return SimpleGeographicMap

