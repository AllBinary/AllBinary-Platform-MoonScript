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
GeographicMapCellPositionTracking = {}
package.loaded['org.allbinary.media.graphics.geography.map.GeographicMapCellPositionTracking'] = GeographicMapCellPositionTracking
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
AllBinaryGameCanvasInterface = java_lazy('org.allbinary.game.displayable.canvas.AllBinaryGameCanvasInterface')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
BasicGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMap')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
GeographicMapCellType = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellType')
GeographicMapCompositeInterface = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface')
SimpleGeographicMapCellPositionFactory = java_lazy('org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory')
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
GeographicMapCellPositionTracking.__index = GeographicMapCellPositionTracking
GeographicMapCellPositionTracking.className = 'GeographicMapCellPositionTracking'
GeographicMapCellPositionTracking.javaClassName = 'org.allbinary.media.graphics.geography.map.GeographicMapCellPositionTracking'
GeographicMapCellPositionTracking._init_fields = =>
  self.currentGeographicMapCellPosition_pGeographicMapCellPositionTracking = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  self.previousGeographicMapCellPosition_pGeographicMapCellPositionTracking = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  self.newGeographicMapCellPosition_pGeographicMapCellPositionTracking = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  self.currentCellType_pGeographicMapCellPositionTracking = GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE
  return
GeographicMapCellPositionTracking._jinit = (self) ->
  GeographicMapCellPositionTracking._init_fields(self)
  return self
GeographicMapCellPositionTracking.new = (...) ->
  self = setmetatable({}, GeographicMapCellPositionTracking)
  GeographicMapCellPositionTracking._jinit(self, ...)
  return self
GeographicMapCellPositionTracking.getCurrentOverCellType = (geographicMap) =>
  geographicMapCellPosition = self.currentGeographicMapCellPosition_pGeographicMapCellPositionTracking
  if not rawequal(geographicMapCellPosition, self.previousGeographicMapCellPosition_pGeographicMapCellPositionTracking)
    self.currentCellType_pGeographicMapCellPositionTracking = geographicMap\getCellTypeAt(geographicMapCellPosition)
  return self.currentCellType_pGeographicMapCellPositionTracking
GeographicMapCellPositionTracking.updateStart = (gameCanvasInterface, layer) =>
  if not rawequal(gameCanvasInterface, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    geographicMapCompositeInterface = gameCanvasInterface\getLayerManager()
    geographicMapInterface = geographicMapCompositeInterface\getGeographicMapInterface()[1]
    self.newGeographicMapCellPosition_pGeographicMapCellPositionTracking = geographicMapInterface\getCellPositionAtXY((((layer\getXP() + layer\getHalfWidth()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((layer\getYP() + layer\getHalfHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
    if not rawequal(self.newGeographicMapCellPosition_pGeographicMapCellPositionTracking, self.currentGeographicMapCellPosition_pGeographicMapCellPositionTracking)
      self.currentGeographicMapCellPosition_pGeographicMapCellPositionTracking = self.newGeographicMapCellPosition_pGeographicMapCellPositionTracking
      return true
  return false
GeographicMapCellPositionTracking.updateEnd = =>
  if not rawequal(self.currentGeographicMapCellPosition_pGeographicMapCellPositionTracking, self.previousGeographicMapCellPosition_pGeographicMapCellPositionTracking)
    self.previousGeographicMapCellPosition_pGeographicMapCellPositionTracking = self.currentGeographicMapCellPosition_pGeographicMapCellPositionTracking
    return true
  return false
GeographicMapCellPositionTracking.getPreviousGeographicMapCellPosition = =>
  return self.previousGeographicMapCellPosition_pGeographicMapCellPositionTracking
GeographicMapCellPositionTracking.getCurrentGeographicMapCellPosition = =>
  return self.currentGeographicMapCellPosition_pGeographicMapCellPositionTracking
return GeographicMapCellPositionTracking

