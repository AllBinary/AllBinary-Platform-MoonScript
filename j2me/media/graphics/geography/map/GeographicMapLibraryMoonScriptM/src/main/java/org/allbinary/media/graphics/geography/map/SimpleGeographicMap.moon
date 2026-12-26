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
AllBinaryTiledLayer = java_lazy('org.allbinary.game.layer.AllBinaryTiledLayer')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
GeographicMapCellType = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellType')
GeographicMapCellTypeFactory = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory')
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
SimpleGeographicMap.__index = SimpleGeographicMap
SimpleGeographicMap.className = 'SimpleGeographicMap'
SimpleGeographicMap.javaClassName = 'org.allbinary.media.graphics.geography.map.SimpleGeographicMap'
SimpleGeographicMap._init_fields = =>
  self.commonStrings = CommonStrings.getInstance()
  if self.id_pSimpleGeographicMap == nil
    self.id_pSimpleGeographicMap = nil
  if self.name_f_pSimpleGeographicMap == nil
    self.name_f_pSimpleGeographicMap = nil
  if self.cellTypeIdToGeographicMapCellType == nil
    self.cellTypeIdToGeographicMapCellType = nil
  if self.tiledLayer_pSimpleGeographicMap == nil
    self.tiledLayer_pSimpleGeographicMap = nil
  self.foregroundBasicColor_pSimpleGeographicMap = BasicColorFactory.getInstance().NULL_COLOR
  self.backgroundBasicColor_pSimpleGeographicMap = BasicColorFactory.getInstance().NULL_COLOR
  self.geographicMapCellTypeFactory_pSimpleGeographicMap = GeographicMapCellTypeFactory.getInstance()
  return
SimpleGeographicMap._jinit = (self, id, name, cellTypeIdToGeographicMapCellType, tiledLayer, foregroundBasicColor, backgroundBasicColor) ->
  SimpleGeographicMap._init_fields(self)
  self.id_pSimpleGeographicMap = id
  self.name_f_pSimpleGeographicMap = name
  self.cellTypeIdToGeographicMapCellType = cellTypeIdToGeographicMapCellType
  self.tiledLayer_pSimpleGeographicMap = tiledLayer
  self\setBackgroundBasicColor(backgroundBasicColor)
  self\setForegroundBasicColor(foregroundBasicColor)
  return self
SimpleGeographicMap.new = (...) ->
  self = setmetatable({}, SimpleGeographicMap)
  SimpleGeographicMap._jinit(self, ...)
  return self
SimpleGeographicMap.getId = =>
  return self.id_pSimpleGeographicMap
SimpleGeographicMap.getName = =>
  return self.name_f_pSimpleGeographicMap
SimpleGeographicMap.reset = =>
  return
SimpleGeographicMap.getAllBinaryTiledLayer = =>
  return self.tiledLayer_pSimpleGeographicMap
SimpleGeographicMap.getCellTypeAt = (cellPosition) =>
  i_column = cellPosition\getColumn()
  i_row = cellPosition\getRow()
  cellTypeId = self.tiledLayer_pSimpleGeographicMap\getCell(i_column, i_row)
  if cellTypeId < 0
    cellTypeId = self.tiledLayer_pSimpleGeographicMap\getAnimatedTile(cellTypeId)
  return self.geographicMapCellTypeFactory_pSimpleGeographicMap\get(self.cellTypeIdToGeographicMapCellType[cellTypeId + 1])
SimpleGeographicMap.getCellTypeFromMapCellTypeInt = (cellTypeId) =>
  return self.cellTypeIdToGeographicMapCellType[cellTypeId + 1]
SimpleGeographicMap.getForegroundBasicColor = =>
  return self.foregroundBasicColor_pSimpleGeographicMap
SimpleGeographicMap.setForegroundBasicColor = (foregroundBasicColor) =>
  self.foregroundBasicColor_pSimpleGeographicMap = foregroundBasicColor
  return
SimpleGeographicMap.getBackgroundBasicColor = =>
  return self.backgroundBasicColor_pSimpleGeographicMap
SimpleGeographicMap.setBackgroundBasicColor = (backgroundBasicColor) =>
  self.backgroundBasicColor_pSimpleGeographicMap = backgroundBasicColor
  return
return SimpleGeographicMap

