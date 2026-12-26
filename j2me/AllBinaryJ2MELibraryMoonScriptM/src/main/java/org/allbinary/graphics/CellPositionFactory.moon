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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
CellPosition = java_lazy('org.allbinary.graphics.CellPosition')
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
CellPositionFactory.__index = CellPositionFactory
CellPositionFactory.className = 'CellPositionFactory'
CellPositionFactory.javaClassName = 'org.allbinary.graphics.CellPositionFactory'
CellPositionFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.NONE = CellPosition.new(-(1), -(1), -(1), -(1))
  self.cellPositionArray_pCellPositionFactory = java_new_array(nil, 0, 0)
  if self.columns_pCellPositionFactory == nil
    self.columns_pCellPositionFactory = 0
  if self.rows_pCellPositionFactory == nil
    self.rows_pCellPositionFactory = 0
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
  self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, commonStrings.INIT)
  self.cellPositionArray_pCellPositionFactory = java_new_array(nil, columns, rows)
  self.columns_pCellPositionFactory = columns
  self.rows_pCellPositionFactory = rows
  for column = 0, columns - 1
    for row = 0, rows - 1
      self\createInstance(column, row)
  return
CellPositionFactory.getInstanceColRow = (i_column, i_row) =>
  jm_fn_3 = ->
    do
      return '__jreturn', self.cellPositionArray_pCellPositionFactory[i_column + 1][i_row + 1]
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      commonStrings = CommonStrings.getInstance()
      self.logUtil\put(require('allbinary_java').to_string(StringMaker.new()\append('columns: ')\appendint(self\getColumns())\append(' rows: ')\appendint(self\getRows())\append(' col: ')\appendint(i_column)\append(' row: ')\appendint(i_row)), self, commonStrings.GET_INSTANCE, e)
      return self.NONE
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
CellPositionFactory.createInstance = (i_column, i_row) =>
  cellPositionCanBeNull = self.cellPositionArray_pCellPositionFactory[i_column + 1][i_row + 1]
  if rawequal(cellPositionCanBeNull, nil)
    cellPositionCanBeNull = CellPosition.new(i_column, i_row, self.columns_pCellPositionFactory, self.rows_pCellPositionFactory)
    self.cellPositionArray_pCellPositionFactory[i_column + 1][i_row + 1] = cellPositionCanBeNull
  return cellPositionCanBeNull
CellPositionFactory.getColumns = =>
  return self.columns_pCellPositionFactory
CellPositionFactory.getRows = =>
  return self.rows_pCellPositionFactory
CellPositionFactory.SINGLETON = CellPositionFactory.new()
return CellPositionFactory

