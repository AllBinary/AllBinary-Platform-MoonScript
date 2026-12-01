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
-- package org.allbinary.game.layer.unit
UnitWaypointStrings = {}
package.loaded['org.allbinary.game.layer.unit.UnitWaypointStrings'] = UnitWaypointStrings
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
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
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
UnitWaypointStrings.__index = UnitWaypointStrings
UnitWaypointStrings.className = 'UnitWaypointStrings'
UnitWaypointStrings.javaClassName = 'org.allbinary.game.layer.unit.UnitWaypointStrings'
UnitWaypointStrings._init_fields = =>
  self.PATHING = 'Pathing'
  self.WANDERING = 'Order?'
  self.THINKING = 'Thinking'
  self.THINKING_ABOUT_TARGET = 'Hmmm'
  self.TARGET = 'Target'
  self.KILL = 'Kill!'
  self.STOP = 'Stop'
  self.WAYPOINT_DESTROYED_SHORT = 'Uh Oh'
  self.WAYPOINT_DESTROYED = 'Waypoint Destroyed'
  self.ALL_VISITED_SHORT = 'Arrived'
  self.ALL_VISITED = 'All Visited'
  self.ALREADY_THERE_SHORT = 'Again?'
  self.ALREADY_THERE = 'Already There'
  self.NEXT_PATH_NODE = require('allbinary_java').to_string(CommonLabels.getInstance().NEXT) .. require('allbinary_java').to_string(' Path Node')
  self._ALL_VISITED_SHORT = ' Arrived'
  self._ALREADY_THERE_SHORT = ' Again?'
  self.VISITED_MOST_OF_THE_PATH = ' visited most of the path'
  self.RETURNING_AS_WAYPOINT_PATH_LIST = ' returning as waypointPathsList was runningWaypointPathList'
  return
UnitWaypointStrings._jinit = (self) ->
  UnitWaypointStrings._init_fields(self)
  return self
UnitWaypointStrings.new = ->
  return UnitWaypointStrings._jinit(setmetatable({}, UnitWaypointStrings))
UnitWaypointStrings.getInstance = ->
  return UnitWaypointStrings.instance_f
UnitWaypointStrings.instance_f = UnitWaypointStrings.new()
return UnitWaypointStrings

