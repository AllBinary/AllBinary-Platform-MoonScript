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
  if self.columns_pBasicGeographicMapCellPositionFactory == nil
    self.columns_pBasicGeographicMapCellPositionFactory = 0
  if self.rows_pBasicGeographicMapCellPositionFactory == nil
    self.rows_pBasicGeographicMapCellPositionFactory = 0
  if self.tiledLayer_pBasicGeographicMapCellPositionFactory == nil
    self.tiledLayer_pBasicGeographicMapCellPositionFactory = nil
  return
BasicGeographicMapCellPositionFactory._jinit = (self, geographicMapInterface) ->
  BasicGeographicMapCellPositionFactory._init_fields(self)
  self.geographicMapInterface = geographicMapInterface
  self.geographicMapCellPositionFactoryInterface = self.geographicMapInterface\getGeographicMapCellPositionFactoryInterface()
  self.tiledLayer_pBasicGeographicMapCellPositionFactory = self.geographicMapInterface\getAllBinaryTiledLayer()
  self.columns_pBasicGeographicMapCellPositionFactory = self.tiledLayer_pBasicGeographicMapCellPositionFactory\getColumns()
  self.rows_pBasicGeographicMapCellPositionFactory = self.tiledLayer_pBasicGeographicMapCellPositionFactory\getRows()
  self.geographicMapCellPositionArray = java_new_array(nil, self.rows_pBasicGeographicMapCellPositionFactory, self.columns_pBasicGeographicMapCellPositionFactory)
  self\init()
  return self
BasicGeographicMapCellPositionFactory.new = (...) ->
  self = setmetatable({}, BasicGeographicMapCellPositionFactory)
  BasicGeographicMapCellPositionFactory._jinit(self, ...)
  return self
BasicGeographicMapCellPositionFactory.init = =>
  tiledLayer = self.tiledLayer_pBasicGeographicMapCellPositionFactory
  columns = self\getColumns()
  rows = self\getRows()
  width = tiledLayer\getCellWidth()
  height = tiledLayer\getCellHeight()
  for column = 0, columns - 1
    for row = 0, rows - 1
      self\createInstance(column, row, width, height)
  return
BasicGeographicMapCellPositionFactory.visit = (geographicMapCelPositionFactoryInitVisitorInterface) =>
  tiledLayer = self.tiledLayer_pBasicGeographicMapCellPositionFactory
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
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      commonSeps = CommonSeps.getInstance()
      self.logUtil\put(require('allbinary_java').to_string(StringMaker.new()\append(commonSeps.BRACKET_OPEN)\appendint(rows)\append(commonSeps.BRACKET_CLOSE)\append(commonSeps.BRACKET_OPEN)\appendint(columns)\append(commonSeps.BRACKET_CLOSE)), self, 'visit', e)
      error(e, 0)
  if not try_ok
    error(try_error, 0)
  return
BasicGeographicMapCellPositionFactory.getAt = (i_column, i_row) =>
  return self.geographicMapCellPositionArray[i_row + 1][i_column + 1]
BasicGeographicMapCellPositionFactory.getInstance = (anotherMapGeographicMapCellPosition) =>
  return self\getAt(anotherMapGeographicMapCellPosition\getColumn(), anotherMapGeographicMapCellPosition\getRow())
BasicGeographicMapCellPositionFactory.createInstance = (i_column, i_row, width, height) =>
  cellPositionCanBeNull = self.geographicMapCellPositionArray[i_row + 1][i_column + 1]
  if rawequal(cellPositionCanBeNull, nil)
    cellPositionCanBeNull = self.geographicMapCellPositionFactoryInterface\getInstance(self.geographicMapInterface, i_column, i_row, self.columns_pBasicGeographicMapCellPositionFactory, self.rows_pBasicGeographicMapCellPositionFactory, width, height)
    self.geographicMapCellPositionArray[i_row + 1][i_column + 1] = cellPositionCanBeNull
  return cellPositionCanBeNull
BasicGeographicMapCellPositionFactory.getColumns = =>
  return self.columns_pBasicGeographicMapCellPositionFactory
BasicGeographicMapCellPositionFactory.getRows = =>
  return self.rows_pBasicGeographicMapCellPositionFactory
return BasicGeographicMapCellPositionFactory

