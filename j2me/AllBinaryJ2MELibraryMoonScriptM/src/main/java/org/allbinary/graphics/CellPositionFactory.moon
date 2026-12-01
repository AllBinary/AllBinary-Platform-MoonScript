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
-- package org.allbinary.graphics
CellPositionFactory = {}
package.loaded['org.allbinary.graphics.CellPositionFactory'] = CellPositionFactory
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
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
CellPosition = java_lazy('org.allbinary.graphics.CellPosition')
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
CellPositionFactory.__index = CellPositionFactory
CellPositionFactory.className = 'CellPositionFactory'
CellPositionFactory.javaClassName = 'org.allbinary.graphics.CellPositionFactory'
CellPositionFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.NONE = CellPosition.new(-1, -1, -1, -1)
  self.cellPositionArray = java_new_array(nil, 0, 0)
  if self.columns == nil
    self.columns = 0
  if self.rows == nil
    self.rows = 0
  return
CellPositionFactory.getInstance = ->
  return CellPositionFactory.SINGLETON
CellPositionFactory._jinit = (self) ->
  CellPositionFactory._init_fields(self)
  return self
CellPositionFactory.new = (...) ->
  self = setmetatable({}, CellPositionFactory)
  CellPositionFactory._jinit(self, ...)
  return self
CellPositionFactory.init = (columns, rows) =>
  commonStrings = CommonStrings.getInstance()
  stringBuffer = StringMaker.new()
  stringBuffer\append('Init: columns: ')
  stringBuffer\appendint(columns)
  stringBuffer\append(' rows: ')
  stringBuffer\appendint(rows)
  self.logUtil\putF(tostring(stringBuffer), self, commonStrings.INIT)
  self.cellPositionArray = java_new_array(nil, columns, rows)
  self.columns = columns
  self.rows = rows
  for column = 0, columns - 1
    for row = 0, rows - 1
      self\createInstance(column, row)
  return
CellPositionFactory.getInstanceColRow = (i_column, i_row) =>
  jm_fn_3 = ->
    do
      return '__jreturn', self.cellPositionArray[i_column + 1][i_row + 1]
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    self.logUtil\put(tostring(StringMaker.new()\append('columns: ')\appendint(self\getColumns())\append(' rows: ')\appendint(self\getRows())\append(' col: ')\appendint(i_column)\append(' row: ')\appendint(i_row)), self, commonStrings.GET_INSTANCE, e)
    return self.NONE
  if try_ok and try_error == '__jreturn'
    return try_value
  return
CellPositionFactory.createInstance = (i_column, i_row) =>
  cellPositionCanBeNull = self.cellPositionArray[i_column + 1][i_row + 1]
  if rawequal(cellPositionCanBeNull, nil)
    cellPositionCanBeNull = CellPosition.new(i_column, i_row, self.columns, self.rows)
    self.cellPositionArray[i_column + 1][i_row + 1] = cellPositionCanBeNull
  return cellPositionCanBeNull
CellPositionFactory.getColumns = =>
  return self.columns
CellPositionFactory.getRows = =>
  return self.rows
CellPositionFactory.SINGLETON = CellPositionFactory.new()
return CellPositionFactory

