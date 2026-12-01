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
CellPositionsUtil = {}
package.loaded['org.allbinary.media.graphics.geography.map.CellPositionsUtil'] = CellPositionsUtil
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
AllBinaryTiledLayer = java_lazy('org.allbinary.game.layer.AllBinaryTiledLayer')
BasicArrayListS = java_lazy('org.allbinary.util.BasicArrayListS')
BasicGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMap')
BasicGeographicMapCellPositionFactory = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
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
CellPositionsUtil.__index = CellPositionsUtil
CellPositionsUtil.className = 'CellPositionsUtil'
CellPositionsUtil.javaClassName = 'org.allbinary.media.graphics.geography.map.CellPositionsUtil'
CellPositionsUtil._init_fields = =>
  self.reusableSingleThreadedSurroundingList = BasicArrayListS.new(8)
  self.surroundArray = {{jt: 'I', -1, -1}, {jt: 'I', 0, -1}, {jt: 'I', 1, -1}, {jt: 'I', -1, 1}, {jt: 'I', 0, 1}, {jt: 'I', 1, 1}, {jt: 'I', 1, 0}, {jt: 'I', -1, 0}}
  return
CellPositionsUtil._jinit = (self) ->
  CellPositionsUtil._init_fields(self)
  return self
CellPositionsUtil.new = ->
  return CellPositionsUtil._jinit(setmetatable({}, CellPositionsUtil))
CellPositionsUtil.getInstance = ->
  return CellPositionsUtil.instance_f
CellPositionsUtil.getAll = (geographicMapInterface, topRightGeographicMapCellPosition, columns, rows, reusableList) =>
  reusableList\clear()
  geographicMapCellPositionFactory = geographicMapInterface\getGeographicMapCellPositionFactory()
  lastColumn = topRightGeographicMapCellPosition\getColumn() + columns
  lastRow = topRightGeographicMapCellPosition\getRow() + rows
  if (columns > 1 and lastColumn > geographicMapInterface\getAllBinaryTiledLayer()\getColumns()) or (rows > 1 and lastRow > geographicMapInterface\getAllBinaryTiledLayer()\getRows())
    return reusableList
  for rowIndex = 0, rows - 1
    for columnIndex = 0, columns - 1
      geographicMapCellPosition = geographicMapCellPositionFactory\getAt(topRightGeographicMapCellPosition\getColumn() + columnIndex, topRightGeographicMapCellPosition\getRow() + rowIndex)
      reusableList\add(geographicMapCellPosition)
  return reusableList
CellPositionsUtil.getAllSurrounding = (geographicMapInterface, occupyList, reusableList) =>
  reusableList\clear()
  for index = occupyList\size() - 1, 0, -1
    layerGeographicMapCellPosition = occupyList\get(index)
    surroundingGeographicMapCellPositionList = self\getAllSurroundingAt(geographicMapInterface, layerGeographicMapCellPosition, self.reusableSingleThreadedSurroundingList)
    for index2 = surroundingGeographicMapCellPositionList\size() - 1, 0, -1
      geographicMapCellPosition = surroundingGeographicMapCellPositionList\get(index2)
      if (not (reusableList\contains(geographicMapCellPosition))) and (not (occupyList\contains(geographicMapCellPosition)))
        reusableList\add(geographicMapCellPosition)
  return reusableList
CellPositionsUtil.getAllSurroundingAt = (geographicMapInterface, layerGeographicMapCellPosition, reusableSurroundingList) =>
  reusableSurroundingList\clear()
  geographicMapCellPositionFactory = geographicMapInterface\getGeographicMapCellPositionFactory()
  tiledLayer = geographicMapInterface\getAllBinaryTiledLayer()
  row = 0
  column = 0
  for index = 0, 8 - 1
    column = layerGeographicMapCellPosition\getColumn() + self.surroundArray[index + 1][1]
    row = layerGeographicMapCellPosition\getRow() + self.surroundArray[index + 1][2]
    if tiledLayer\isOnTileLayer(column, row)
      geographicMapCellPosition = geographicMapCellPositionFactory\getAt(column, row)
      reusableSurroundingList\add(geographicMapCellPosition)
  return reusableSurroundingList
CellPositionsUtil.instance_f = CellPositionsUtil.new()
return CellPositionsUtil

