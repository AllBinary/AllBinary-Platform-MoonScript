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
-- package org.allbinary.game.layer.geographic.map
LayerPartialCellPositionsUtil = {}
package.loaded['org.allbinary.game.layer.geographic.map.LayerPartialCellPositionsUtil'] = LayerPartialCellPositionsUtil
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
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
BasicGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMap')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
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
LayerPartialCellPositionsUtil.__index = LayerPartialCellPositionsUtil
LayerPartialCellPositionsUtil.className = 'LayerPartialCellPositionsUtil'
LayerPartialCellPositionsUtil.javaClassName = 'org.allbinary.game.layer.geographic.map.LayerPartialCellPositionsUtil'
LayerPartialCellPositionsUtil._jinit = (self) ->
  return self
LayerPartialCellPositionsUtil.new = ->
  return LayerPartialCellPositionsUtil._jinit(setmetatable({}, LayerPartialCellPositionsUtil))
LayerPartialCellPositionsUtil.getAll = (geographicMapInterface, layerInterface, reusableList) =>
  reusableList\clear()
  topLeftGeographicMapCellPosition = geographicMapInterface\getCellPositionAtXYNoThrow(layerInterface\getXP(), layerInterface\getYP())
  topRightGeographicMapCellPosition = geographicMapInterface\getCellPositionAtXYNoThrow(layerInterface\getXP() + layerInterface\getWidth(), layerInterface\getYP())
  bottomLeftGeographicMapCellPosition = geographicMapInterface\getCellPositionAtXYNoThrow(layerInterface\getXP(), layerInterface\getYP() + layerInterface\getHeight())
  bottomRightGeographicMapCellPosition = geographicMapInterface\getCellPositionAtXYNoThrow(layerInterface\getXP() + layerInterface\getWidth(), layerInterface\getYP() + layerInterface\getHeight())
  if not rawequal(topLeftGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    reusableList\add(topLeftGeographicMapCellPosition)
  if (not rawequal(topRightGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) and (not rawequal(topLeftGeographicMapCellPosition, topRightGeographicMapCellPosition))
    reusableList\add(topRightGeographicMapCellPosition)
  if (not rawequal(bottomLeftGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) and (not (reusableList\contains(bottomLeftGeographicMapCellPosition)))
    reusableList\add(bottomLeftGeographicMapCellPosition)
  if (not rawequal(bottomRightGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) and (not (reusableList\contains(bottomRightGeographicMapCellPosition)))
    reusableList\add(bottomRightGeographicMapCellPosition)
  return reusableList
LayerPartialCellPositionsUtil.getAllDXY = (geographicMapInterface, layerInterface, dx, dy, reusableList) =>
  reusableList\clear()
  topLeftGeographicMapCellPosition = geographicMapInterface\getCellPositionAtXYNoThrow(layerInterface\getXP() + dx, layerInterface\getYP() + dy)
  topRightGeographicMapCellPosition = geographicMapInterface\getCellPositionAtXYNoThrow(layerInterface\getXP() + layerInterface\getWidth() + dx, layerInterface\getYP() + dy)
  bottomLeftGeographicMapCellPosition = geographicMapInterface\getCellPositionAtXYNoThrow(layerInterface\getXP() + dx, layerInterface\getYP() + layerInterface\getHeight() + dy)
  bottomRightGeographicMapCellPosition = geographicMapInterface\getCellPositionAtXYNoThrow(layerInterface\getXP() + layerInterface\getWidth() + dx, layerInterface\getYP() + layerInterface\getHeight() + dy)
  if not rawequal(topLeftGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    reusableList\add(topLeftGeographicMapCellPosition)
  if (not rawequal(topRightGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) and (not rawequal(topLeftGeographicMapCellPosition, topRightGeographicMapCellPosition))
    reusableList\add(topRightGeographicMapCellPosition)
  if (not rawequal(bottomLeftGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) and (not (reusableList\contains(bottomLeftGeographicMapCellPosition)))
    reusableList\add(bottomLeftGeographicMapCellPosition)
  if (not rawequal(bottomRightGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) and (not (reusableList\contains(bottomRightGeographicMapCellPosition)))
    reusableList\add(bottomRightGeographicMapCellPosition)
  return reusableList
LayerPartialCellPositionsUtil.getInstance = ->
  return LayerPartialCellPositionsUtil.instance_f
LayerPartialCellPositionsUtil.instance_f = LayerPartialCellPositionsUtil.new()
return LayerPartialCellPositionsUtil

