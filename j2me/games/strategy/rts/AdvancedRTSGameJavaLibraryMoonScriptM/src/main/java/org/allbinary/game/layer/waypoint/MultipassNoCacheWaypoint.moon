-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2006 AllBinary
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
-- package org.allbinary.game.layer.waypoint
MultipassNoCacheWaypoint = {}
package.loaded['org.allbinary.game.layer.waypoint.MultipassNoCacheWaypoint'] = MultipassNoCacheWaypoint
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
AllBinaryGameLayerManager = java_lazy('org.allbinary.game.layer.AllBinaryGameLayerManager')
PathFindingLayerInterface = java_lazy('org.allbinary.game.layer.PathFindingLayerInterface')
RTSLayerEvent = java_lazy('org.allbinary.game.layer.RTSLayerEvent')
BuildingEventListenerInterface = java_lazy('org.allbinary.game.layer.building.event.BuildingEventListenerInterface')
CollidableDestroyableDamageableLayer = java_lazy('org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer')
UnitWaypointBehavior = java_lazy('org.allbinary.game.layer.unit.UnitWaypointBehavior')
PathFindingInfoFactory = java_lazy('org.allbinary.game.media.graphics.geography.map.racetrack.PathFindingInfoFactory')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
EventStrings = java_lazy('org.allbinary.logic.util.event.EventStrings')
Sound = java_lazy('org.allbinary.media.audio.Sound')
BasicGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMap')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
GeographicMapCellTypeFactory = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory')
GeographicMapCompositeInterface = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface')
CustomMapGenerator = java_lazy('org.allbinary.media.graphics.geography.map.racetrack.CustomMapGenerator')
RaceTrackGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap')
MultipassState = java_lazy('org.allbinary.media.graphics.geography.pathfinding.MultipassState')
PathFindingInfo = java_lazy('org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo')
PathGenerator = java_lazy('org.allbinary.media.graphics.geography.pathfinding.PathGenerator')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListUtil = java_lazy('org.allbinary.util.BasicArrayListUtil')
WaypointBase = require('org.allbinary.game.layer.waypoint.WaypointBase')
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
local java_super
java_super = (class_jm, name, count) ->
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method != nil
      return method
    method = rawget(current, name)
    if method != nil and method != rawget(current, name .. '__jdispatcher')
      return method
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  return class_jm[name]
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
MultipassNoCacheWaypoint.__index = MultipassNoCacheWaypoint
MultipassNoCacheWaypoint.className = 'MultipassNoCacheWaypoint'
MultipassNoCacheWaypoint.javaClassName = 'org.allbinary.game.layer.waypoint.MultipassNoCacheWaypoint'
setmetatable(MultipassNoCacheWaypoint, {__index: WaypointBase})
MultipassNoCacheWaypoint.java_implements = ' BuildingEventListenerInterface '
MultipassNoCacheWaypoint.java_interfaces = ->
  return {BuildingEventListenerInterface}
MultipassNoCacheWaypoint._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.ownerLayer == nil
    self.ownerLayer = nil
  return
MultipassNoCacheWaypoint._jinit = (self, ownerLayer, sound) ->
  java_super_init(WaypointBase, self, sound)
  MultipassNoCacheWaypoint._init_fields(self)
  self.ownerLayer = ownerLayer
  return self
MultipassNoCacheWaypoint.new = (...) ->
  self = setmetatable({}, MultipassNoCacheWaypoint)
  MultipassNoCacheWaypoint._jinit(self, ...)
  return self
MultipassNoCacheWaypoint.setAllBinaryGameLayerManager = (allBinaryGameLayerManager) =>
  java_super(WaypointBase, 'setAllBinaryGameLayerManager', 1)(self, allBinaryGameLayerManager)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryGameLayerManager'))
  java_overload(MultipassNoCacheWaypoint, 'setAllBinaryGameLayerManager', 1, jm_fn_4)
MultipassNoCacheWaypoint.releaseCachedPaths = =>
  return
java_overload(MultipassNoCacheWaypoint, 'releaseCachedPaths', 0)
MultipassNoCacheWaypoint.getPathFindingInfo = (geographicMapCellPosition) =>
  startGeographicMapCellPosition = geographicMapCellPosition
  endGeographicMapCellPosition = self\getEndGeographicMapCellPosition(startGeographicMapCellPosition)
  if rawequal(endGeographicMapCellPosition, nil)
    return PathFindingInfo.NULL_PATH_FINDING_INFO
  if rawequal(startGeographicMapCellPosition, endGeographicMapCellPosition)
    if self.ownerLayer\shouldHandleStartSameAsEnd()
      return PathFindingInfo.NULL_PATH_FINDING_INFO
    else
      error(require('java.lang.Exception').new(require('allbinary_java').to_string('Start should not be End: ') .. require('allbinary_java').to_string(endGeographicMapCellPosition)), 0)
  geographicMapCompositeInterface = self.allBinaryGameLayerManagerP
  geographicMapInterface = geographicMapCompositeInterface\getGeographicMapInterface()[1]
  raceTrackGeographicMap = geographicMapInterface
  raceTrackGeographicMapCellTypeFactory = raceTrackGeographicMap\getGeographicMapCellTypeFactory()
  customMapGenerator = raceTrackGeographicMap\getCustomMapGenerator()
  customMapGenerator\copyMapIntoCustomMap()
  customMapArray = customMapGenerator\getCustomMapArray()
  customMapArray[startGeographicMapCellPosition\getRow() + 1][startGeographicMapCellPosition\getColumn() + 1] = raceTrackGeographicMapCellTypeFactory\getStartType()
  customMapArray[endGeographicMapCellPosition\getRow() + 1][endGeographicMapCellPosition\getColumn() + 1] = raceTrackGeographicMapCellTypeFactory\getEndType()
  pathFindingInfo = PathFindingInfoFactory.getInstance()\getInstancePathFindingInfo(raceTrackGeographicMap, customMapArray)
  return pathFindingInfo
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GeographicMapCellPosition'))
  java_overload(MultipassNoCacheWaypoint, 'getPathFindingInfo', 1, jm_fn_5)
MultipassNoCacheWaypoint.getPathsList = (geographicMapCellPosition, pathFindingInfo, multipassState) =>
  jm_fn_6 = ->
    if rawequal(pathFindingInfo, nil)
      self.logUtil\putF(require('allbinary_java').to_string('pathFindingInfo: ') .. require('allbinary_java').to_string(pathFindingInfo), self, 'getPathsList')
      do
        return '__jreturn', BasicArrayListUtil.getInstance()\getImmutableInstance()
    geographicMapCompositeInterface = self.allBinaryGameLayerManagerP
    geographicMapInterface = geographicMapCompositeInterface\getGeographicMapInterface()[1]
    list = PathGenerator.getInstance()\createN(geographicMapInterface, pathFindingInfo, 2, multipassState)
    if (not rawequal(list, nil)) and (not rawequal(list, BasicArrayListUtil.getInstance()\getImmutableInstance()))
      if list\size() < 1
        error(require('java.lang.Exception').new('Path may have been cleared by clearing caching'), 0)
      do
        return '__jreturn', list
    do
      return '__jreturn', BasicArrayListUtil.getInstance()\getImmutableInstance()
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    self.logUtil\put(commonStrings.EXCEPTION, self, 'getPathsList', e)
    return BasicArrayListUtil.getInstance()\getImmutableInstance()
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_7 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GeographicMapCellPosition')) and (java_a2 == nil or java_is(java_a2, 'PathFindingInfo')) and (java_a3 == nil or java_is(java_a3, 'MultipassState'))
  java_overload(MultipassNoCacheWaypoint, 'getPathsList', 3, jm_fn_7)
MultipassNoCacheWaypoint.getEndGeographicMapCellPosition = (startGeographicMapCellPosition) =>
  endList = self.ownerLayer\getEndGeographicMapCellPositionList()
  endGeographicMapCellPosition = BasicArrayListUtil.getInstance()\getRandom(endList)
  if rawequal(startGeographicMapCellPosition, endGeographicMapCellPosition)
    for index = endList\size() - 1, 0, -1
      endGeographicMapCellPosition = endList\get(index)
      if not rawequal(startGeographicMapCellPosition, endGeographicMapCellPosition)
        break
  return endGeographicMapCellPosition
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GeographicMapCellPosition'))
  java_overload(MultipassNoCacheWaypoint, 'getEndGeographicMapCellPosition', 1, jm_fn_8)
MultipassNoCacheWaypoint.onEvent = (eventObject) =>
  ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryEventObject'))
  java_overload(MultipassNoCacheWaypoint, 'onEvent', 1, jm_fn_9)
MultipassNoCacheWaypoint.onBuildingEvent = (event) =>
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSLayerEvent'))
  java_overload(MultipassNoCacheWaypoint, 'onBuildingEvent', 1, jm_fn_10)
MultipassNoCacheWaypoint.reset = =>
  self\getConnectedWaypointList()\clear()
  return
java_overload(MultipassNoCacheWaypoint, 'reset', 0)
MultipassNoCacheWaypoint.visit = (unitLayer) =>
  if not rawequal(unitLayer\getGroupInterface()[1], self.ownerLayer\getGroupInterface()[1])
    return
  size = self\getConnectedWaypointList()\size()
  if size > 0
    unitWaypointBehavior = unitLayer\getWaypointBehavior()
    while self\getConnectedWaypointList()\size() > 0
      rtsLayer = self\getConnectedWaypointList()\get(0)
      if rtsLayer\isDestroyed()
        self\getConnectedWaypointList()\remove(rtsLayer)
      else
        unitLayer\handleCost(self.ownerLayer)
        unitWaypointBehavior\insertWaypoint(0, rtsLayer)
        break
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface'))
  java_overload(MultipassNoCacheWaypoint, 'visit', 1, jm_fn_11)
return MultipassNoCacheWaypoint

