-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2025 AllBinary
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
NullRaceTrackGeographicMap = {}
package.loaded['org.allbinary.media.graphics.geography.map.racetrack.NullRaceTrackGeographicMap'] = NullRaceTrackGeographicMap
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
AllBinaryTiledLayer = java_lazy('org.allbinary.game.layer.AllBinaryTiledLayer')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
Layer = java_lazy('org.allbinary.layer.Layer')
BasicGeographicMapCellPositionFactory = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
GeographicMapCellPositionFactoryInterface = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInterface')
GeographicMapCellType = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellType')
RaceTrackGeographicMapInterface = require('org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapInterface')
RaceTrackData = java_lazy('org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData')
RaceTrackInfo = java_lazy('org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
NullRaceTrackGeographicMap.__index = NullRaceTrackGeographicMap
NullRaceTrackGeographicMap.className = 'NullRaceTrackGeographicMap'
NullRaceTrackGeographicMap.javaClassName = 'org.allbinary.media.graphics.geography.map.racetrack.NullRaceTrackGeographicMap'
NullRaceTrackGeographicMap.java_implements = ' RaceTrackGeographicMapInterface '
NullRaceTrackGeographicMap.java_interfaces = ->
  return {RaceTrackGeographicMapInterface}
NullRaceTrackGeographicMap._jinit = (self) ->
  return self
NullRaceTrackGeographicMap.new = ->
  return NullRaceTrackGeographicMap._jinit(setmetatable({}, NullRaceTrackGeographicMap))
NullRaceTrackGeographicMap.getId = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullRaceTrackGeographicMap.getName = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullRaceTrackGeographicMap.reset = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullRaceTrackGeographicMap.getAllBinaryTiledLayer = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullRaceTrackGeographicMap.getCellPositionsAt = (layer, currentCellPositionArray, cellPositionArray) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullRaceTrackGeographicMap.getCellPositionAtXY = (x, y) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullRaceTrackGeographicMap.getCellPositionAtXYNoThrow = (x, y) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullRaceTrackGeographicMap.getCellTypeFromMapCellTypeInt = (cellTypeId) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullRaceTrackGeographicMap.getCellTypeAtXY = (x, y) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullRaceTrackGeographicMap.getCellTypeAt = (geographicMapCellPosition) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullRaceTrackGeographicMap.getGeographicMapCellPositionFactory = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullRaceTrackGeographicMap.getGeographicMapCellPositionFactoryInterface = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullRaceTrackGeographicMap.getForegroundBasicColor = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullRaceTrackGeographicMap.getBackgroundBasicColor = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullRaceTrackGeographicMap.getRaceTrackInfo = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullRaceTrackGeographicMap.setRaceTrackInfo = (aRaceTrackInfo) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullRaceTrackGeographicMap.getRaceTrackData = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullRaceTrackGeographicMap.setRaceTrackData = (raceTrackData) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
NullRaceTrackGeographicMap.NULL_RACE_TRACK_GEOGRAPHIC_MAP = NullRaceTrackGeographicMap.new()
return NullRaceTrackGeographicMap

