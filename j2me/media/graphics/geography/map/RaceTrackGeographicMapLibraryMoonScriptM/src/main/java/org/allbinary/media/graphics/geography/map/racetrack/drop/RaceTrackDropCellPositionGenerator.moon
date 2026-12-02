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
-- package org.allbinary.media.graphics.geography.map.racetrack.drop
RaceTrackDropCellPositionGenerator = {}
package.loaded['org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackDropCellPositionGenerator'] = RaceTrackDropCellPositionGenerator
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
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
BasicArrayListUtil = java_lazy('org.allbinary.util.BasicArrayListUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
AllBinaryGameLayerManager = java_lazy('org.allbinary.game.layer.AllBinaryGameLayerManager')
AllBinaryLayerManager = java_lazy('org.allbinary.layer.AllBinaryLayerManager')
BasicGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMap')
GeographicMapCellHistory = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellHistory')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
GeographicMapCellTypeFactory = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory')
BaseDropCellPositionGenerator = require('org.allbinary.media.graphics.geography.map.drop.BaseDropCellPositionGenerator')
BaseRaceTrackGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.racetrack.BaseRaceTrackGeographicMap')
NullRaceTrackGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.racetrack.NullRaceTrackGeographicMap')
RaceTrackGeographicMapCellType = java_lazy('org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType')
RaceTrackGeographicMapCellTypeFactory = java_lazy('org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypeFactory')
RaceTrackGeographicMapInterface = java_lazy('org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapInterface')
RaceTrackRoadsGeographicMapCellHistoryFactory = java_lazy('org.allbinary.media.graphics.geography.map.racetrack.RaceTrackRoadsGeographicMapCellHistoryFactory')
GameTickTimeDelayHelperFactory = java_lazy('org.allbinary.time.GameTickTimeDelayHelperFactory')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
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
RaceTrackDropCellPositionGenerator.__index = RaceTrackDropCellPositionGenerator
RaceTrackDropCellPositionGenerator.className = 'RaceTrackDropCellPositionGenerator'
RaceTrackDropCellPositionGenerator.javaClassName = 'org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackDropCellPositionGenerator'
setmetatable(RaceTrackDropCellPositionGenerator, {__index: BaseDropCellPositionGenerator})
RaceTrackDropCellPositionGenerator._init_fields = =>
  self.list = BasicArrayListD.new()
  if self.timeDelayHelper == nil
    self.timeDelayHelper = nil
  self.STRAIGHTAWAY = 4
  self.raceTrackGeographicMap = NullRaceTrackGeographicMap.NULL_RACE_TRACK_GEOGRAPHIC_MAP
  self.raceTrackGeographicMapCellTypeFactory = GeographicMapCellTypeFactory.getInstance()
  self.basicArrayListUtil = BasicArrayListUtil.getInstance()
  return
RaceTrackDropCellPositionGenerator._jinit = (self) ->
  java_super_init(BaseDropCellPositionGenerator, self)
  RaceTrackDropCellPositionGenerator._init_fields(self)
  self.timeDelayHelper = TimeDelayHelper.new(10000)
  return self
RaceTrackDropCellPositionGenerator.new = (...) ->
  self = setmetatable({}, RaceTrackDropCellPositionGenerator)
  RaceTrackDropCellPositionGenerator._jinit(self, ...)
  return self
RaceTrackDropCellPositionGenerator.init = =>
  self.list\clear()
  return
java_overload(RaceTrackDropCellPositionGenerator, 'init', 0)
RaceTrackDropCellPositionGenerator.isDropAllowedAt = (geographicMapCellPosition) =>
  raceTrackGeographicMapCellType = self.raceTrackGeographicMap\getCellTypeAt(geographicMapCellPosition)
  raceTrackGeographicMapCellTypeFactory = self.raceTrackGeographicMapCellTypeFactory
  if rawequal(raceTrackGeographicMapCellType, raceTrackGeographicMapCellTypeFactory.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE) or rawequal(raceTrackGeographicMapCellType, raceTrackGeographicMapCellTypeFactory.VERTICAL_STRAIGHT_ROAD_CELL_TYPE)
    return true
  return false
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GeographicMapCellPosition'))
  java_overload(RaceTrackDropCellPositionGenerator, 'isDropAllowedAt', 1, jm_fn_4)
RaceTrackDropCellPositionGenerator.update = (allBinaryGameLayerManager, geographicMapInterface) =>
  self\init()
  baseRaceTrackGeographicMap = geographicMapInterface
  self.raceTrackGeographicMap = baseRaceTrackGeographicMap
  self.raceTrackGeographicMapCellTypeFactory = baseRaceTrackGeographicMap\getGeographicMapCellTypeFactory()
  roadGeographicMapCellHistory = RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance()
  trackedList = roadGeographicMapCellHistory\getTracked()
  geographicMapCellPosition = nil
  lastIndex = trackedList\size() - 1
  total = 0
  ahead = 0
  for index = lastIndex, 0 + 1, -1
    geographicMapCellPosition = trackedList\get(index)
    total = 0
    ahead = index
    while self\isDropAllowedAt(trackedList\get(ahead))
      total = total + 1
      if total > self.STRAIGHTAWAY
        self.list\add(geographicMapCellPosition)
        break
      ahead = ahead + 1
      if ahead > lastIndex
        break
  size = self.list\size()
  for index = size - 1, 0, -1
    self\drop(allBinaryGameLayerManager, index)
  return
do
  jm_fn_5 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryGameLayerManager')) and (java_a2 == nil or java_is(java_a2, 'BasicGeographicMap'))
  java_overload(RaceTrackDropCellPositionGenerator, 'update', 2, jm_fn_5)
RaceTrackDropCellPositionGenerator.processTick = (allBinaryLayerManager) =>
  if self.timeDelayHelper\isTime(GameTickTimeDelayHelperFactory.getInstance().startTime)
    index = self.basicArrayListUtil\getRandomIndex(self.list)
    self\drop(allBinaryLayerManager, index)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager'))
  java_overload(RaceTrackDropCellPositionGenerator, 'processTick', 1, jm_fn_6)
RaceTrackDropCellPositionGenerator.drop = (allBinaryLayerManager, index) =>
  error(require('java.lang.Exception').new(CommonStrings.getInstance().NOT_IMPLEMENTED), 0)
  return
do
  jm_fn_7 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager')) and type(java_a2) == 'number'
  java_overload(RaceTrackDropCellPositionGenerator, 'drop', 2, jm_fn_7)
return RaceTrackDropCellPositionGenerator

