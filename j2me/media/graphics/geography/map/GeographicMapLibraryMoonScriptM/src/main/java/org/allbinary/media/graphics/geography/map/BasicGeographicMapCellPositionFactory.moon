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
BasicGeographicMapCellPositionFactory = {}
package.loaded['org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory'] = BasicGeographicMapCellPositionFactory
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AllBinaryTiledLayer = java_lazy('org.allbinary.game.layer.AllBinaryTiledLayer')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
BasicGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMap')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
GeographicMapCellPositionFactoryInitVisitorInterface = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInitVisitorInterface')
GeographicMapCellPositionFactoryInterface = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInterface')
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
BasicGeographicMapCellPositionFactory.__index = BasicGeographicMapCellPositionFactory
BasicGeographicMapCellPositionFactory.className = 'BasicGeographicMapCellPositionFactory'
BasicGeographicMapCellPositionFactory.javaClassName = 'org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory'
BasicGeographicMapCellPositionFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.geographicMapCellPositionArray == nil
    self.geographicMapCellPositionArray = nil
  if self.geographicMapInterface == nil
    self.geographicMapInterface = nil
  if self.geographicMapCellPositionFactoryInterface == nil
    self.geographicMapCellPositionFactoryInterface = nil
  if self.columns == nil
    self.columns = 0
  if self.rows == nil
    self.rows = 0
  if self.tiledLayer == nil
    self.tiledLayer = nil
  return
BasicGeographicMapCellPositionFactory._jinit = (self, geographicMapInterface) ->
  BasicGeographicMapCellPositionFactory._init_fields(self)
  self.geographicMapInterface = geographicMapInterface
  self.geographicMapCellPositionFactoryInterface = self.geographicMapInterface\getGeographicMapCellPositionFactoryInterface()
  self.tiledLayer = self.geographicMapInterface\getAllBinaryTiledLayer()
  self.columns = self.tiledLayer\getColumns()
  self.rows = self.tiledLayer\getRows()
  self.geographicMapCellPositionArray = java_new_array(nil, self.rows, self.columns)
  self\init()
  return self
BasicGeographicMapCellPositionFactory.new = (...) ->
  self = setmetatable({}, BasicGeographicMapCellPositionFactory)
  BasicGeographicMapCellPositionFactory._jinit(self, ...)
  return self
BasicGeographicMapCellPositionFactory.init = =>
  tiledLayer = self.tiledLayer
  columns = self\getColumns()
  rows = self\getRows()
  width = tiledLayer\getCellWidth()
  height = tiledLayer\getCellHeight()
  for column = 0, columns - 1
    for row = 0, rows - 1
      self\createInstance(column, row, width, height)
  return
BasicGeographicMapCellPositionFactory.visit = (geographicMapCelPositionFactoryInitVisitorInterface) =>
  tiledLayer = self.tiledLayer
  columns = self\getColumns()
  rows = self\getRows()
  jm_fn_3 = ->
    cellPosition = nil
    for column = 0, columns - 1
      for row = 0, rows - 1
        cellPosition = self\getAt(column, row)
        geographicMapCelPositionFactoryInitVisitorInterface\visit(tiledLayer, cellPosition)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonSeps = CommonSeps.getInstance()
    self.logUtil\put(tostring(StringMaker.new()\append(commonSeps.BRACKET_OPEN)\appendint(rows)\append(commonSeps.BRACKET_CLOSE)\append(commonSeps.BRACKET_OPEN)\appendint(columns)\append(commonSeps.BRACKET_CLOSE)), self, 'visit', e)
    error(e, 0)
  return
BasicGeographicMapCellPositionFactory.getAt = (i_column, i_row) =>
  return self.geographicMapCellPositionArray[i_row + 1][i_column + 1]
BasicGeographicMapCellPositionFactory.getInstance = (anotherMapGeographicMapCellPosition) =>
  return self\getAt(anotherMapGeographicMapCellPosition\getColumn(), anotherMapGeographicMapCellPosition\getRow())
BasicGeographicMapCellPositionFactory.createInstance = (i_column, i_row, width, height) =>
  cellPositionCanBeNull = self.geographicMapCellPositionArray[i_row + 1][i_column + 1]
  if rawequal(cellPositionCanBeNull, nil)
    cellPositionCanBeNull = self.geographicMapCellPositionFactoryInterface\getInstance(self.geographicMapInterface, i_column, i_row, self.columns, self.rows, width, height)
    self.geographicMapCellPositionArray[i_row + 1][i_column + 1] = cellPositionCanBeNull
  return cellPositionCanBeNull
BasicGeographicMapCellPositionFactory.getColumns = =>
  return self.columns
BasicGeographicMapCellPositionFactory.getRows = =>
  return self.rows
return BasicGeographicMapCellPositionFactory

