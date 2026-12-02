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
RaceTrackGeographicMapCellTypeFactory = {}
package.loaded['org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypeFactory'] = RaceTrackGeographicMapCellTypeFactory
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
GeographicMapCellType = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellType')
GeographicMapCellTypeFactory = require('org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory')
RaceTrackGeographicMapCellType = java_lazy('org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType')
RaceTrackGeographicMapCellTypes = java_lazy('org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypes')
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
local java_super_init
java_super_init = (base, self, ...) ->
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  typed = (self, ...) ->
    if test == nil or test(...)
      return override(self, ...)
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return override(self, ...)
    return inherited(self, ...)
  class_jm[mangled] = typed
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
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
RaceTrackGeographicMapCellTypeFactory.__index = RaceTrackGeographicMapCellTypeFactory
RaceTrackGeographicMapCellTypeFactory.className = 'RaceTrackGeographicMapCellTypeFactory'
RaceTrackGeographicMapCellTypeFactory.javaClassName = 'org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypeFactory'
setmetatable(RaceTrackGeographicMapCellTypeFactory, {__index: GeographicMapCellTypeFactory})
RaceTrackGeographicMapCellTypeFactory._init_fields = =>
  self.EMPTY_CELL_TYPE = GeographicMapCellType.new(0, -1)
  self.EASY_CELL_TYPE = self.EMPTY_CELL_TYPE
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
  self.FINISH_LINE_ROAD_CELL_TYPE = GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE
  return
RaceTrackGeographicMapCellTypeFactory.getInstance = ->
  return RaceTrackGeographicMapCellTypeFactory.instanceC
RaceTrackGeographicMapCellTypeFactory._jinit = (self) ->
  java_super_init(GeographicMapCellTypeFactory, self)
  RaceTrackGeographicMapCellTypeFactory._init_fields(self)
  raceTrackGeographicMapCellTypes = RaceTrackGeographicMapCellTypes.getInstance()
  self.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE
  self.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE
  self.TOP_LEFT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.TOP_LEFT_TURN_ROAD_CELL_TYPE
  self.TOP_RIGHT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.TOP_RIGHT_TURN_ROAD_CELL_TYPE
  self.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE
  self.VERTICAL_STRAIGHT_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.VERTICAL_STRAIGHT_ROAD_CELL_TYPE
  self.START_LINE_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.START_LINE_ROAD_CELL_TYPE
  self.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE
  return self
RaceTrackGeographicMapCellTypeFactory.new = (...) ->
  self = setmetatable({}, RaceTrackGeographicMapCellTypeFactory)
  RaceTrackGeographicMapCellTypeFactory._jinit(self, ...)
  return self
RaceTrackGeographicMapCellTypeFactory.getStartType = =>
  return self.START_LINE_ROAD_CELL_TYPE\getType()
java_overload(RaceTrackGeographicMapCellTypeFactory, 'getStartType', 0)
RaceTrackGeographicMapCellTypeFactory.getEndType = =>
  return self.FINISH_LINE_ROAD_CELL_TYPE\getType()
java_overload(RaceTrackGeographicMapCellTypeFactory, 'getEndType', 0)
RaceTrackGeographicMapCellTypeFactory.getEmptyType = =>
  return self.EMPTY_CELL_TYPE\getType()
java_overload(RaceTrackGeographicMapCellTypeFactory, 'getEmptyType', 0)
RaceTrackGeographicMapCellTypeFactory.isPath = (cellType) =>
  if (not rawequal(cellType, self.EMPTY_CELL_TYPE)) and (not rawequal(cellType, self.EASY_CELL_TYPE))
    return true
  return false
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GeographicMapCellType'))
  java_overload(RaceTrackGeographicMapCellTypeFactory, 'isPath', 1, jm_fn_3)
RaceTrackGeographicMapCellTypeFactory.instanceC = RaceTrackGeographicMapCellTypeFactory.new()
return RaceTrackGeographicMapCellTypeFactory

