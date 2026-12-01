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
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
SimpleGeographicMapCellPositionFactory = java_lazy('org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory')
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
GeographicMapCellPathHistoryInfo.__index = GeographicMapCellPathHistoryInfo
GeographicMapCellPathHistoryInfo.className = 'GeographicMapCellPathHistoryInfo'
GeographicMapCellPathHistoryInfo.javaClassName = 'org.allbinary.media.graphics.geography.pathfinding.GeographicMapCellPathHistoryInfo'
GeographicMapCellPathHistoryInfo._init_fields = =>
  self.previousGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  self.previousOnPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  self.nextUnvisitedOnPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  self.nextOnPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  self.nextChosenOnPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  return
GeographicMapCellPathHistoryInfo._jinit = (self) ->
  GeographicMapCellPathHistoryInfo._init_fields(self)
  return self
GeographicMapCellPathHistoryInfo.new = ->
  return GeographicMapCellPathHistoryInfo._jinit(setmetatable({}, GeographicMapCellPathHistoryInfo))
GeographicMapCellPathHistoryInfo.getPreviousGeographicMapCellPosition = =>
  return self.previousGeographicMapCellPosition
GeographicMapCellPathHistoryInfo.setPreviousGeographicMapCellPosition = (previousGeographicMapCellPosition) =>
  self.previousGeographicMapCellPosition = previousGeographicMapCellPosition
  return
GeographicMapCellPathHistoryInfo.getPreviousOnPathGeographicMapCellPosition = =>
  return self.previousOnPathGeographicMapCellPosition
GeographicMapCellPathHistoryInfo.setPreviousOnPathGeographicMapCellPosition = (previousOnPathGeographicMapCellPosition) =>
  self.previousOnPathGeographicMapCellPosition = previousOnPathGeographicMapCellPosition
  return
GeographicMapCellPathHistoryInfo.getNextUnvisitedOnPathGeographicMapCellPosition = =>
  return self.nextUnvisitedOnPathGeographicMapCellPosition
GeographicMapCellPathHistoryInfo.setNextUnvisitedOnPathGeographicMapCellPosition = (nextUnvisitedOnPathGeographicMapCellPosition) =>
  self.nextUnvisitedOnPathGeographicMapCellPosition = nextUnvisitedOnPathGeographicMapCellPosition
  return
GeographicMapCellPathHistoryInfo.getNextOnPathGeographicMapCellPosition = =>
  return self.nextOnPathGeographicMapCellPosition
GeographicMapCellPathHistoryInfo.setNextOnPathGeographicMapCellPosition = (nextOnPathGeographicMapCellPosition) =>
  self.nextOnPathGeographicMapCellPosition = nextOnPathGeographicMapCellPosition
  return
GeographicMapCellPathHistoryInfo.getNextChosenOnPathGeographicMapCellPosition = =>
  return self.nextChosenOnPathGeographicMapCellPosition
GeographicMapCellPathHistoryInfo.setNextChosenOnPathGeographicMapCellPosition = (nextChosenOnPathGeographicMapCellPosition) =>
  self.nextChosenOnPathGeographicMapCellPosition = nextChosenOnPathGeographicMapCellPosition
  return
return GeographicMapCellPathHistoryInfo

