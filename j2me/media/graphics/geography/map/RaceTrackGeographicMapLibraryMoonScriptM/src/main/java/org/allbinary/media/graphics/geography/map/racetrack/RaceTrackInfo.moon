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
-- package org.allbinary.media.graphics.geography.map.racetrack
RaceTrackInfo = {}
package.loaded['org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo'] = RaceTrackInfo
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
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
RaceTrackFrictionProperties = java_lazy('org.allbinary.media.graphics.geography.map.racetrack.RaceTrackFrictionProperties')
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
RaceTrackInfo.__index = RaceTrackInfo
RaceTrackInfo.className = 'RaceTrackInfo'
RaceTrackInfo.javaClassName = 'org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo'
RaceTrackInfo._init_fields = =>
  if self.id_pRaceTrackInfo == nil
    self.id_pRaceTrackInfo = nil
  if self.name_f_pRaceTrackInfo == nil
    self.name_f_pRaceTrackInfo = nil
  if self.raceTrackFrictionProperties_pRaceTrackInfo == nil
    self.raceTrackFrictionProperties_pRaceTrackInfo = nil
  if self.foregroundBasicColor_pRaceTrackInfo == nil
    self.foregroundBasicColor_pRaceTrackInfo = nil
  if self.backgroundBasicColor_pRaceTrackInfo == nil
    self.backgroundBasicColor_pRaceTrackInfo = nil
  if self.qualifyTime_pRaceTrackInfo == nil
    self.qualifyTime_pRaceTrackInfo = 0
  if self.worstContinuePosition_pRaceTrackInfo == nil
    self.worstContinuePosition_pRaceTrackInfo = 0
  if self.totalLaps_pRaceTrackInfo == nil
    self.totalLaps_pRaceTrackInfo = 0
  return
RaceTrackInfo._jinit = (self, id, name, raceTrackFrictionProperties, foregroundBasicColor, backgroundBasicColor, qualifyTime, worstContinuePosition, totalLaps) ->
  RaceTrackInfo._init_fields(self)
  self.id_pRaceTrackInfo = id
  self.name_f_pRaceTrackInfo = name
  self.raceTrackFrictionProperties_pRaceTrackInfo = raceTrackFrictionProperties
  self.backgroundBasicColor_pRaceTrackInfo = backgroundBasicColor
  self.foregroundBasicColor_pRaceTrackInfo = foregroundBasicColor
  self.qualifyTime_pRaceTrackInfo = qualifyTime
  self.worstContinuePosition_pRaceTrackInfo = worstContinuePosition
  self.totalLaps_pRaceTrackInfo = totalLaps
  return self
RaceTrackInfo.new = (...) ->
  self = setmetatable({}, RaceTrackInfo)
  RaceTrackInfo._jinit(self, ...)
  return self
RaceTrackInfo.getId = =>
  return self.id_pRaceTrackInfo
RaceTrackInfo.setId = (id) =>
  self.id_pRaceTrackInfo = id
  return
RaceTrackInfo.getName = =>
  return self.name_f_pRaceTrackInfo
RaceTrackInfo.setName = (name) =>
  self.name_f_pRaceTrackInfo = name
  return
RaceTrackInfo.getQualifyTime = =>
  return self.qualifyTime_pRaceTrackInfo
RaceTrackInfo.setQualifyTime = (qualifyTime) =>
  self.qualifyTime_pRaceTrackInfo = qualifyTime
  return
RaceTrackInfo.getWorstContinuePosition = =>
  return self.worstContinuePosition_pRaceTrackInfo
RaceTrackInfo.setWorstContinuePosition = (worstContinuePosition) =>
  self.worstContinuePosition_pRaceTrackInfo = worstContinuePosition
  return
RaceTrackInfo.getTotalLaps = =>
  return self.totalLaps_pRaceTrackInfo
RaceTrackInfo.setTotalLaps = (totalLaps) =>
  self.totalLaps_pRaceTrackInfo = totalLaps
  return
RaceTrackInfo.getForegroundBasicColor = =>
  return self.foregroundBasicColor_pRaceTrackInfo
RaceTrackInfo.setForegroundBasicColor = (foregroundBasicColor) =>
  self.foregroundBasicColor_pRaceTrackInfo = foregroundBasicColor
  return
RaceTrackInfo.getBackgroundBasicColor = =>
  return self.backgroundBasicColor_pRaceTrackInfo
RaceTrackInfo.setBackgroundBasicColor = (backgroundBasicColor) =>
  self.backgroundBasicColor_pRaceTrackInfo = backgroundBasicColor
  return
RaceTrackInfo.getRaceTrackFrictionProperties = =>
  return self.raceTrackFrictionProperties_pRaceTrackInfo
RaceTrackInfo.setRaceTrackFrictionProperties = (raceTrackFrictionProperties) =>
  self.raceTrackFrictionProperties_pRaceTrackInfo = raceTrackFrictionProperties
  return
return RaceTrackInfo

