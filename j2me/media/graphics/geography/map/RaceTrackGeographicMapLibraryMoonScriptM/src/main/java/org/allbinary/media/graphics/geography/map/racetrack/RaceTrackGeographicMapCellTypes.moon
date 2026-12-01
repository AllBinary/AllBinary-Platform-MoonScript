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
RaceTrackGeographicMapCellTypes = {}
package.loaded['org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypes'] = RaceTrackGeographicMapCellTypes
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
RaceTrackGeographicMapCellType = java_lazy('org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType')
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
RaceTrackGeographicMapCellTypes.__index = RaceTrackGeographicMapCellTypes
RaceTrackGeographicMapCellTypes.className = 'RaceTrackGeographicMapCellTypes'
RaceTrackGeographicMapCellTypes.javaClassName = 'org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypes'
RaceTrackGeographicMapCellTypes._init_fields = =>
  if self.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE == nil
    self.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = nil
  if self.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE == nil
    self.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = nil
  if self.TOP_LEFT_TURN_ROAD_CELL_TYPE == nil
    self.TOP_LEFT_TURN_ROAD_CELL_TYPE = nil
  if self.TOP_RIGHT_TURN_ROAD_CELL_TYPE == nil
    self.TOP_RIGHT_TURN_ROAD_CELL_TYPE = nil
  if self.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE == nil
    self.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = nil
  if self.VERTICAL_STRAIGHT_ROAD_CELL_TYPE == nil
    self.VERTICAL_STRAIGHT_ROAD_CELL_TYPE = nil
  if self.START_LINE_ROAD_CELL_TYPE == nil
    self.START_LINE_ROAD_CELL_TYPE = nil
  if self.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE == nil
    self.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = nil
  return
RaceTrackGeographicMapCellTypes.getInstance = ->
  return RaceTrackGeographicMapCellTypes.instance_f
RaceTrackGeographicMapCellTypes._jinit = (self) ->
  RaceTrackGeographicMapCellTypes._init_fields(self)
  self.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = RaceTrackGeographicMapCellType.new('Bottom Left Turn', 1, 1, 0)
  self.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = RaceTrackGeographicMapCellType.new('Bottom Right Turn', 2, 1, 0)
  self.TOP_LEFT_TURN_ROAD_CELL_TYPE = RaceTrackGeographicMapCellType.new('Top Left Turn', 3, 1, 0)
  self.TOP_RIGHT_TURN_ROAD_CELL_TYPE = RaceTrackGeographicMapCellType.new('Top Right Turne', 4, 1, 0)
  self.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = RaceTrackGeographicMapCellType.new('Horizontal Straight', 5, 1, 0)
  self.VERTICAL_STRAIGHT_ROAD_CELL_TYPE = RaceTrackGeographicMapCellType.new('Vertical Straight', 6, 1, 0)
  self.START_LINE_ROAD_CELL_TYPE = RaceTrackGeographicMapCellType.new('Start Line', 7, 1, 0)
  self.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = RaceTrackGeographicMapCellType.new('Finish Line', 8, 1, 0)
  return self
RaceTrackGeographicMapCellTypes.new = (...) ->
  self = setmetatable({}, RaceTrackGeographicMapCellTypes)
  RaceTrackGeographicMapCellTypes._jinit(self, ...)
  return self
RaceTrackGeographicMapCellTypes.instance_f = RaceTrackGeographicMapCellTypes.new()
return RaceTrackGeographicMapCellTypes

