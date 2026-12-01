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
RaceTrackGeographicMapInterface = {}
package.loaded['org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapInterface'] = RaceTrackGeographicMapInterface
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
GeographicMapInterface = require('org.allbinary.media.graphics.geography.map.GeographicMapInterface')
RaceTrackData = java_lazy('org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData')
RaceTrackInfo = java_lazy('org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo')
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
RaceTrackGeographicMapInterface.__index = RaceTrackGeographicMapInterface
RaceTrackGeographicMapInterface.className = 'RaceTrackGeographicMapInterface'
RaceTrackGeographicMapInterface.javaClassName = 'org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapInterface'
setmetatable(RaceTrackGeographicMapInterface, {__index: GeographicMapInterface})
RaceTrackGeographicMapInterface.java_interfaces = ->
  return {GeographicMapInterface}
RaceTrackGeographicMapInterface.getRaceTrackInfo = =>
  error('abstract method getRaceTrackInfo')
  return
RaceTrackGeographicMapInterface.setRaceTrackInfo = (aRaceTrackInfo) =>
  error('abstract method setRaceTrackInfo')
  return
RaceTrackGeographicMapInterface.getRaceTrackData = =>
  error('abstract method getRaceTrackData')
  return
RaceTrackGeographicMapInterface.setRaceTrackData = (raceTrackData) =>
  error('abstract method setRaceTrackData')
  return
return RaceTrackGeographicMapInterface

