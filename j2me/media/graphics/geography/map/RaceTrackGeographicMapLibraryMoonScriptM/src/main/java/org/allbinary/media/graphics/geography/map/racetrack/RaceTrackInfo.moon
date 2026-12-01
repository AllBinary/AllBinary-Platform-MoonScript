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
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
RaceTrackFrictionProperties = java_lazy('org.allbinary.media.graphics.geography.map.racetrack.RaceTrackFrictionProperties')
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
RaceTrackInfo.__index = RaceTrackInfo
RaceTrackInfo.className = 'RaceTrackInfo'
RaceTrackInfo.javaClassName = 'org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo'
RaceTrackInfo._init_fields = =>
  if self.id == nil
    self.id = nil
  if self.name_f == nil
    self.name_f = nil
  if self.raceTrackFrictionProperties == nil
    self.raceTrackFrictionProperties = nil
  if self.foregroundBasicColor == nil
    self.foregroundBasicColor = nil
  if self.backgroundBasicColor == nil
    self.backgroundBasicColor = nil
  if self.qualifyTime == nil
    self.qualifyTime = 0
  if self.worstContinuePosition == nil
    self.worstContinuePosition = 0
  if self.totalLaps == nil
    self.totalLaps = 0
  return
RaceTrackInfo._jinit = (self, id, name, raceTrackFrictionProperties, foregroundBasicColor, backgroundBasicColor, qualifyTime, worstContinuePosition, totalLaps) ->
  RaceTrackInfo._init_fields(self)
  self.id = id
  self.name_f = name
  self.raceTrackFrictionProperties = raceTrackFrictionProperties
  self.backgroundBasicColor = backgroundBasicColor
  self.foregroundBasicColor = foregroundBasicColor
  self.qualifyTime = qualifyTime
  self.worstContinuePosition = worstContinuePosition
  self.totalLaps = totalLaps
  return self
RaceTrackInfo.new = (...) ->
  self = setmetatable({}, RaceTrackInfo)
  RaceTrackInfo._jinit(self, ...)
  return self
RaceTrackInfo.getId = =>
  return self.id
RaceTrackInfo.setId = (id) =>
  self.id = id
  return
RaceTrackInfo.getName = =>
  return self.name_f
RaceTrackInfo.setName = (name) =>
  self.name_f = name
  return
RaceTrackInfo.getQualifyTime = =>
  return self.qualifyTime
RaceTrackInfo.setQualifyTime = (qualifyTime) =>
  self.qualifyTime = qualifyTime
  return
RaceTrackInfo.getWorstContinuePosition = =>
  return self.worstContinuePosition
RaceTrackInfo.setWorstContinuePosition = (worstContinuePosition) =>
  self.worstContinuePosition = worstContinuePosition
  return
RaceTrackInfo.getTotalLaps = =>
  return self.totalLaps
RaceTrackInfo.setTotalLaps = (totalLaps) =>
  self.totalLaps = totalLaps
  return
RaceTrackInfo.getForegroundBasicColor = =>
  return self.foregroundBasicColor
RaceTrackInfo.setForegroundBasicColor = (foregroundBasicColor) =>
  self.foregroundBasicColor = foregroundBasicColor
  return
RaceTrackInfo.getBackgroundBasicColor = =>
  return self.backgroundBasicColor
RaceTrackInfo.setBackgroundBasicColor = (backgroundBasicColor) =>
  self.backgroundBasicColor = backgroundBasicColor
  return
RaceTrackInfo.getRaceTrackFrictionProperties = =>
  return self.raceTrackFrictionProperties
RaceTrackInfo.setRaceTrackFrictionProperties = (raceTrackFrictionProperties) =>
  self.raceTrackFrictionProperties = raceTrackFrictionProperties
  return
return RaceTrackInfo

