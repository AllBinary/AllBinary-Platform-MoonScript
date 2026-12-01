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
RaceTrackStartPointUtil = {}
package.loaded['org.allbinary.media.graphics.geography.map.racetrack.RaceTrackStartPointUtil'] = RaceTrackStartPointUtil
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
GPoint = java_lazy('org.allbinary.graphics.GPoint')
PointFactory = java_lazy('org.allbinary.graphics.PointFactory')
BasicGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMap')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
PathFindingInfo = java_lazy('org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo')
PathFindingNode = java_lazy('org.allbinary.media.graphics.geography.pathfinding.PathFindingNode')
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
RaceTrackStartPointUtil.__index = RaceTrackStartPointUtil
RaceTrackStartPointUtil.className = 'RaceTrackStartPointUtil'
RaceTrackStartPointUtil.javaClassName = 'org.allbinary.media.graphics.geography.map.racetrack.RaceTrackStartPointUtil'
RaceTrackStartPointUtil._jinit = (self) ->
  return self
RaceTrackStartPointUtil.new = ->
  return RaceTrackStartPointUtil._jinit(setmetatable({}, RaceTrackStartPointUtil))
RaceTrackStartPointUtil.get = (geographicMapInterface, pathFindingInfo, index) ->
  list = pathFindingInfo\getStartPathFindingNodeList()
  startPathFindingNode = list\get(index)
  geographicMapCellPosition = startPathFindingNode.geographicMapCellPosition
  point = geographicMapCellPosition\getPoint()
  return PointFactory.getInstance()\createXY(point\getX(), point\getY() + geographicMapInterface\getAllBinaryTiledLayer()\getHalfCellHeight())
return RaceTrackStartPointUtil

