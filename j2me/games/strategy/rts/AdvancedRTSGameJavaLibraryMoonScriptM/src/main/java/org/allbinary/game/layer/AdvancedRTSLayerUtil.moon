-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2002 AllBinary
-- 
-- By agreeing to this license you and any business entity you represent are
-- legally bound to the AllBinary Open License Version 1 legal agreement.
-- 
-- You may obtain the AllBinary Open License Version 1 legal agreement from
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository.
-- 
-- Created By: Travis Berthelot
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
AdvancedRTSLayerUtil = {}
package.loaded['org.allbinary.game.layer.AdvancedRTSLayerUtil'] = AdvancedRTSLayerUtil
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
WorkWaypoint = java_lazy('org.allbinary.game.layer.waypoint.WorkWaypoint')
SmallIntegerSingletonFactory = java_lazy('org.allbinary.logic.math.SmallIntegerSingletonFactory')
BaseRaceTrackGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.racetrack.BaseRaceTrackGeographicMap')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
RTSLayerUtil = java_lazy('org.allbinary.game.layer.RTSLayerUtil')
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
AdvancedRTSLayerUtil.__index = AdvancedRTSLayerUtil
AdvancedRTSLayerUtil.className = 'AdvancedRTSLayerUtil'
AdvancedRTSLayerUtil.javaClassName = 'org.allbinary.game.layer.AdvancedRTSLayerUtil'
AdvancedRTSLayerUtil._jinit = (self) ->
  return self
AdvancedRTSLayerUtil.new = ->
  return AdvancedRTSLayerUtil._jinit(setmetatable({}, AdvancedRTSLayerUtil))
AdvancedRTSLayerUtil.getInstance = ->
  return AdvancedRTSLayerUtil.instance_f
AdvancedRTSLayerUtil.createFakeRTSLayerHashtable = (baseRaceTrackGeographicMap) =>
  hashtable = RTSLayerUtil.getInstance()\createFakeRTSLayerHashtable(baseRaceTrackGeographicMap)
  hashtable\put(WorkWaypoint.ID, SmallIntegerSingletonFactory.getInstance()\getAt(50))
  return hashtable
AdvancedRTSLayerUtil.instance_f = AdvancedRTSLayerUtil.new()
return AdvancedRTSLayerUtil

