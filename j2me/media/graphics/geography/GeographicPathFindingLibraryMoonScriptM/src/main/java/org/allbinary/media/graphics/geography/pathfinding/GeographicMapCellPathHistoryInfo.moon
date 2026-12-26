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
-- package org.allbinary.media.graphics.geography.pathfinding
GeographicMapCellPathHistoryInfo = {}
package.loaded['org.allbinary.media.graphics.geography.pathfinding.GeographicMapCellPathHistoryInfo'] = GeographicMapCellPathHistoryInfo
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
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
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
GeographicMapCellPathHistoryInfo.__index = GeographicMapCellPathHistoryInfo
GeographicMapCellPathHistoryInfo.className = 'GeographicMapCellPathHistoryInfo'
GeographicMapCellPathHistoryInfo.javaClassName = 'org.allbinary.media.graphics.geography.pathfinding.GeographicMapCellPathHistoryInfo'
GeographicMapCellPathHistoryInfo._init_fields = =>
  self.previousGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  self.previousOnPathGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  self.nextUnvisitedOnPathGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  self.nextOnPathGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  self.nextChosenOnPathGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  return
GeographicMapCellPathHistoryInfo._jinit = (self) ->
  GeographicMapCellPathHistoryInfo._init_fields(self)
  return self
GeographicMapCellPathHistoryInfo.new = ->
  return GeographicMapCellPathHistoryInfo._jinit(setmetatable({}, GeographicMapCellPathHistoryInfo))
GeographicMapCellPathHistoryInfo.getPreviousGeographicMapCellPosition = =>
  return self.previousGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo
GeographicMapCellPathHistoryInfo.setPreviousGeographicMapCellPosition = (previousGeographicMapCellPosition) =>
  self.previousGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo = previousGeographicMapCellPosition
  return
GeographicMapCellPathHistoryInfo.getPreviousOnPathGeographicMapCellPosition = =>
  return self.previousOnPathGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo
GeographicMapCellPathHistoryInfo.setPreviousOnPathGeographicMapCellPosition = (previousOnPathGeographicMapCellPosition) =>
  self.previousOnPathGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo = previousOnPathGeographicMapCellPosition
  return
GeographicMapCellPathHistoryInfo.getNextUnvisitedOnPathGeographicMapCellPosition = =>
  return self.nextUnvisitedOnPathGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo
GeographicMapCellPathHistoryInfo.setNextUnvisitedOnPathGeographicMapCellPosition = (nextUnvisitedOnPathGeographicMapCellPosition) =>
  self.nextUnvisitedOnPathGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo = nextUnvisitedOnPathGeographicMapCellPosition
  return
GeographicMapCellPathHistoryInfo.getNextOnPathGeographicMapCellPosition = =>
  return self.nextOnPathGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo
GeographicMapCellPathHistoryInfo.setNextOnPathGeographicMapCellPosition = (nextOnPathGeographicMapCellPosition) =>
  self.nextOnPathGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo = nextOnPathGeographicMapCellPosition
  return
GeographicMapCellPathHistoryInfo.getNextChosenOnPathGeographicMapCellPosition = =>
  return self.nextChosenOnPathGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo
GeographicMapCellPathHistoryInfo.setNextChosenOnPathGeographicMapCellPosition = (nextChosenOnPathGeographicMapCellPosition) =>
  self.nextChosenOnPathGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo = nextChosenOnPathGeographicMapCellPosition
  return
return GeographicMapCellPathHistoryInfo

