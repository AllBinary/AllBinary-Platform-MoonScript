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
LayerCoveringCellPositionsUtil = {}
package.loaded['org.allbinary.game.layer.geographic.map.LayerCoveringCellPositionsUtil'] = LayerCoveringCellPositionsUtil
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
CellPositionsUtil = java_lazy('org.allbinary.media.graphics.geography.map.CellPositionsUtil')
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
LayerCoveringCellPositionsUtil.__index = LayerCoveringCellPositionsUtil
LayerCoveringCellPositionsUtil.className = 'LayerCoveringCellPositionsUtil'
LayerCoveringCellPositionsUtil.javaClassName = 'org.allbinary.game.layer.geographic.map.LayerCoveringCellPositionsUtil'
LayerCoveringCellPositionsUtil._init_fields = =>
  self.cellPositionsUtil = CellPositionsUtil.getInstance()
  return
LayerCoveringCellPositionsUtil._jinit = (self) ->
  LayerCoveringCellPositionsUtil._init_fields(self)
  return self
LayerCoveringCellPositionsUtil.new = ->
  return LayerCoveringCellPositionsUtil._jinit(setmetatable({}, LayerCoveringCellPositionsUtil))
LayerCoveringCellPositionsUtil.getInstance = ->
  return LayerCoveringCellPositionsUtil.instance_f
LayerCoveringCellPositionsUtil.getAllXY = (geographicMapInterface, layerInterface, x, y, reusableList) =>
  topLeftGeographicMapCellPosition = geographicMapInterface\getCellPositionAtXY(x, y)
  return self\getAll(geographicMapInterface, topLeftGeographicMapCellPosition, layerInterface, reusableList)
LayerCoveringCellPositionsUtil.getAll = (geographicMapInterface, topLeftGeographicMapCellPosition, layerInterface, reusableList) =>
  reusableList\clear()
  columns = layerInterface\getWidth() / geographicMapInterface\getAllBinaryTiledLayer()\getCellWidth()
  rows = layerInterface\getHeight() / geographicMapInterface\getAllBinaryTiledLayer()\getCellHeight()
  if rawequal(columns, 0)
    columns = 1
  if rawequal(rows, 0)
    rows = 1
  return self.cellPositionsUtil\getAll(geographicMapInterface, topLeftGeographicMapCellPosition, columns, rows, reusableList)
LayerCoveringCellPositionsUtil.instance_f = LayerCoveringCellPositionsUtil.new()
return LayerCoveringCellPositionsUtil

