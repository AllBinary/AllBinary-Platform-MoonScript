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
Waypoint = {}
package.loaded['org.allbinary.game.layer.waypoint.Waypoint'] = Waypoint
require('java.lang.String')
local java_lazy
java_lazy = (name) ->
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
    return
  return setmetatable({}, {__jmodule: name, __index: jm_fn_1, __newindex: jm_fn_2})
local java_real
java_real = (class_jm) ->
  metatable = type(class_jm) == 'table' and getmetatable(class_jm)
  if metatable and rawget(metatable, '__jmodule')
    return require(metatable.__jmodule)
  return class_jm
AllBinaryGameLayerManager = java_lazy('org.allbinary.game.layer.AllBinaryGameLayerManager')
AllBinaryTiledLayer = java_lazy('org.allbinary.game.layer.AllBinaryTiledLayer')
PathFindingLayerInterface = java_lazy('org.allbinary.game.layer.PathFindingLayerInterface')
RTSLayerEvent = java_lazy('org.allbinary.game.layer.RTSLayerEvent')
BuildingEventListenerInterface = java_lazy('org.allbinary.game.layer.building.event.BuildingEventListenerInterface')
CollidableDestroyableDamageableLayer = java_lazy('org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer')
UnitWaypointBehavior = java_lazy('org.allbinary.game.layer.unit.UnitWaypointBehavior')
PathFindingInfoFactory = java_lazy('org.allbinary.game.media.graphics.geography.map.racetrack.PathFindingInfoFactory')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
EventStrings = java_lazy('org.allbinary.logic.util.event.EventStrings')
Sound = java_lazy('org.allbinary.media.audio.Sound')
BasicGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMap')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
GeographicMapCellTypeFactory = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory')
GeographicMapCompositeInterface = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface')
CustomMapGenerator = java_lazy('org.allbinary.media.graphics.geography.map.racetrack.CustomMapGenerator')
RaceTrackGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap')
BasicGeographicMapExtractedPathsCacheFactory = java_lazy('org.allbinary.media.graphics.geography.pathfinding.BasicGeographicMapExtractedPathsCacheFactory')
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
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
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
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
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
java_super_found = setmetatable({}, {__mode: 'k'})
local java_super
java_super = (class_jm, name, count) ->
  byName = java_super_found[class_jm]
  byCount = byName and byName[name]
  found = byCount and byCount[count]
  if found != nil
    return found
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method == nil
      method = rawget(current, name)
      if method != nil and method == rawget(current, name .. '__jdispatcher')
        method = nil
    if method != nil
      found = method
      break
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  if found == nil
    return class_jm[name]
  if byName == nil
    byName = {}
    java_super_found[class_jm] = byName
  if byCount == nil
    byCount = {}
    byName[name] = byCount
  byCount[count] = found
  return found
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
Waypoint.__index = Waypoint
Waypoint.className = 'Waypoint'
Waypoint.javaClassName = 'org.allbinary.game.layer.waypoint.Waypoint'
setmetatable(Waypoint, {__index: WaypointBase})
Waypoint.java_implements = ' BuildingEventListenerInterface '
Waypoint.java_interfaces = ->
  return {BuildingEventListenerInterface}
Waypoint._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.basicArrayListUtil = BasicArrayListUtil.getInstance()
  if self.ownerLayer == nil
    self.ownerLayer = nil
  self.endList_pWaypoint = self.basicArrayListUtil\getImmutableInstance()
  self.paths_pWaypoint = self.basicArrayListUtil.NULL_ARRAY_OF_ARRAY
  return
Waypoint._jinit = (self, ownerLayer, sound) ->
  java_super_init(WaypointBase, self, sound)
  Waypoint._init_fields(self)
  self.ownerLayer = ownerLayer
  return self
Waypoint.new = (...) ->
  self = setmetatable({}, Waypoint)
  Waypoint._jinit(self, ...)
  return self
Waypoint.setAllBinaryGameLayerManager = (allBinaryGameLayerManager) =>
  java_super(WaypointBase, 'setAllBinaryGameLayerManager', 1)(self, allBinaryGameLayerManager)
  geographicMapCompositeInterface = allBinaryGameLayerManager
  geographicMapInterface = geographicMapCompositeInterface\getGeographicMapInterface()[1]
  tiledLayer = geographicMapInterface\getAllBinaryTiledLayer()
  if not rawequal(self.paths_pWaypoint, self.basicArrayListUtil.NULL_ARRAY_OF_ARRAY)
    error(require('java.lang.RuntimeException').new(), 0)
  self.endList_pWaypoint = self.ownerLayer\getEndGeographicMapCellPositionList()
  self.paths_pWaypoint = java_new_array(nil, tiledLayer\getColumns(), tiledLayer\getRows())
  self\clearPaths()
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryGameLayerManager'))
  java_overload(Waypoint, 'setAllBinaryGameLayerManager', 1, jm_fn_4, 'ClassOrInterfaceType:AllBinaryGameLayerManager')
Waypoint.releaseCachedPaths = =>
  do
    columnIndex = (self.paths_pWaypoint.n or (#self.paths_pWaypoint))
    jm_fn_5 = ->
      java_v = (((columnIndex - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      columnIndex = java_v
      return java_v
    while (jm_fn_5)() >= 0
      do
        rowIndex = (self.paths_pWaypoint.n or (#self.paths_pWaypoint))
        jm_fn_6 = ->
          java_v = (((rowIndex - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
          rowIndex = java_v
          return java_v
        while (jm_fn_6)() >= 0
          pathsList = self.paths_pWaypoint[columnIndex + 1][rowIndex + 1]
          if not rawequal(pathsList, self.basicArrayListUtil\getImmutableInstance())
            BasicGeographicMapExtractedPathsCacheFactory.getInstance()\release(pathsList)
  return
java_overload(Waypoint, 'releaseCachedPaths', 0, nil, '')
Waypoint.getPathsListFromCacheOnly = (geographicMapCellPosition) =>
  return self.paths_pWaypoint[geographicMapCellPosition\getColumn() + 1][geographicMapCellPosition\getRow() + 1]
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GeographicMapCellPosition'))
  java_overload(Waypoint, 'getPathsListFromCacheOnly', 1, jm_fn_7, 'ClassOrInterfaceType:GeographicMapCellPosition')
Waypoint.getPathsListRunnable = (geographicMapCellPosition) =>
  pathsList = self.paths_pWaypoint[geographicMapCellPosition\getColumn() + 1][geographicMapCellPosition\getRow() + 1]
  if rawequal(pathsList, self.basicArrayListUtil\getImmutableInstance())
    pathsList = self\createPaths(geographicMapCellPosition)
    do
      java_a, java_i = self.paths_pWaypoint[geographicMapCellPosition\getColumn() + 1], geographicMapCellPosition\getRow()
      java_a[java_i + 1] = pathsList
  return pathsList
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GeographicMapCellPosition'))
  java_overload(Waypoint, 'getPathsListRunnable', 1, jm_fn_8, 'ClassOrInterfaceType:GeographicMapCellPosition')
Waypoint.getEndGeographicMapCellPosition = (startGeographicMapCellPosition) =>
  endGeographicMapCellPosition = self.basicArrayListUtil\getRandom(self.endList_pWaypoint)
  if rawequal(startGeographicMapCellPosition, endGeographicMapCellPosition)
    for index = self.endList_pWaypoint\size() - 1, 0, -1
      endGeographicMapCellPosition = self.endList_pWaypoint\get(index)
      if not rawequal(startGeographicMapCellPosition, endGeographicMapCellPosition)
        break
  return endGeographicMapCellPosition
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GeographicMapCellPosition'))
  java_overload(Waypoint, 'getEndGeographicMapCellPosition', 1, jm_fn_9, 'ClassOrInterfaceType:GeographicMapCellPosition')
Waypoint.createPaths = (startGeographicMapCellPosition) =>
  if rawequal(self.endList_pWaypoint\size(), 0)
    return self.basicArrayListUtil\getImmutableInstance()
  endGeographicMapCellPosition = self\getEndGeographicMapCellPosition(startGeographicMapCellPosition)
  if rawequal(endGeographicMapCellPosition, nil)
    return self.basicArrayListUtil\getImmutableInstance()
  if rawequal(startGeographicMapCellPosition, endGeographicMapCellPosition)
    if self.ownerLayer\shouldHandleStartSameAsEnd()
      return self.basicArrayListUtil\getImmutableInstance()
    else
      error(require('java.lang.Exception').new('Start should not be End: ' .. require('allbinary_java').to_string(self.endList_pWaypoint\size())), 0)
  geographicMapCompositeInterface = self.allBinaryGameLayerManagerP
  geographicMapInterface = geographicMapCompositeInterface\getGeographicMapInterface()[1]
  raceTrackGeographicMap = geographicMapInterface
  raceTrackGeographicMapCellTypeFactory = raceTrackGeographicMap\getGeographicMapCellTypeFactory()
  customMapGenerator = raceTrackGeographicMap\getCustomMapGenerator()
  customMapGenerator\copyMapIntoCustomMap()
  customMapArray = customMapGenerator\getCustomMapArray()
  do
    java_a, java_i = customMapArray[startGeographicMapCellPosition\getRow() + 1], startGeographicMapCellPosition\getColumn()
    java_a[java_i + 1] = raceTrackGeographicMapCellTypeFactory\getStartType()
  do
    java_a, java_i = customMapArray[endGeographicMapCellPosition\getRow() + 1], endGeographicMapCellPosition\getColumn()
    java_a[java_i + 1] = raceTrackGeographicMapCellTypeFactory\getEndType()
  pathFindingInfo = PathFindingInfoFactory.getInstance()\getInstancePathFindingInfo(raceTrackGeographicMap, customMapArray)
  list = PathGenerator.getInstance()\getInstanceNoCache(geographicMapInterface, pathFindingInfo, 2)
  if list\size() < 1
    error(require('java.lang.Exception').new('Path may have been cleared by clearing caching'), 0)
  return list
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GeographicMapCellPosition'))
  java_overload(Waypoint, 'createPaths', 1, jm_fn_10, 'ClassOrInterfaceType:GeographicMapCellPosition')
Waypoint.onEvent = (eventObject) =>
  ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryEventObject'))
  java_overload(Waypoint, 'onEvent', 1, jm_fn_11, 'ClassOrInterfaceType:AllBinaryEventObject')
Waypoint.onBuildingEvent = (event) =>
  self\clearPaths()
  return
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSLayerEvent'))
  java_overload(Waypoint, 'onBuildingEvent', 1, jm_fn_12, 'ClassOrInterfaceType:RTSLayerEvent')
Waypoint.clearPaths = =>
  do
    columnIndex = (self.paths_pWaypoint.n or (#self.paths_pWaypoint))
    jm_fn_13 = ->
      java_v = (((columnIndex - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      columnIndex = java_v
      return java_v
    while (jm_fn_13)() >= 0
      do
        rowIndex = (self.paths_pWaypoint.n or (#self.paths_pWaypoint))
        jm_fn_14 = ->
          java_v = (((rowIndex - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
          rowIndex = java_v
          return java_v
        while (jm_fn_14)() >= 0
          self.paths_pWaypoint[columnIndex + 1][rowIndex + 1] = self.basicArrayListUtil\getImmutableInstance()
  return
java_overload(Waypoint, 'clearPaths', 0, nil, '')
Waypoint.reset = =>
  self\getConnectedWaypointList()\clear()
  self\releaseCachedPaths()
  return
java_overload(Waypoint, 'reset', 0, nil, '')
Waypoint.visit = (unitLayer) =>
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
  jm_fn_15 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface'))
  java_overload(Waypoint, 'visit', 1, jm_fn_15, 'ClassOrInterfaceType:PathFindingLayerInterface')
return Waypoint

