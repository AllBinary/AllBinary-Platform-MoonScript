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
-- package org.allbinary.game.layer.unit
UnitWaypointBehavior2 = {}
package.loaded['org.allbinary.game.layer.unit.UnitWaypointBehavior2'] = UnitWaypointBehavior2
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
J2MEUtil = java_lazy('org.allbinary.J2MEUtil')
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
SteeringVisitor = require('org.allbinary.game.layer.SteeringVisitor')
AdvancedRTSGameLayer = java_lazy('org.allbinary.game.layer.AdvancedRTSGameLayer')
MultipassWaypointPathRunnable = java_lazy('org.allbinary.game.layer.MultipassWaypointPathRunnable')
RTSLayer = java_lazy('org.allbinary.game.layer.RTSLayer')
WaypointPathRunnable = java_lazy('org.allbinary.game.layer.WaypointPathRunnable')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
PathFindingLayerInterface = java_lazy('org.allbinary.game.layer.PathFindingLayerInterface')
WaypointPathRunnableBase = java_lazy('org.allbinary.game.layer.WaypointPathRunnableBase')
CollidableDestroyableDamageableLayer = java_lazy('org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer')
WaypointBase = java_lazy('org.allbinary.game.layer.waypoint.WaypointBase')
TrackingEventHandler = java_lazy('org.allbinary.game.tracking.TrackingEventHandler')
GPoint = java_lazy('org.allbinary.graphics.GPoint')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
AllBinaryLayerManager = java_lazy('org.allbinary.layer.AllBinaryLayerManager')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
BooleanFactory = java_lazy('org.allbinary.logic.java.bool.BooleanFactory')
LayerDistanceUtil = java_lazy('org.allbinary.math.LayerDistanceUtil')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
SimpleGeographicMapCellPositionFactory = java_lazy('org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory')
PathFindingThreadPool = java_lazy('org.allbinary.thread.PathFindingThreadPool')
ThreadPool = java_lazy('org.allbinary.thread.ThreadPool')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
UnitWaypointBehavior = require('org.allbinary.game.layer.unit.UnitWaypointBehavior')
UnitLayer = java_lazy('org.allbinary.game.layer.unit.UnitLayer')
UnitWaypointStrings = java_lazy('org.allbinary.game.layer.unit.UnitWaypointStrings')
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
UnitWaypointBehavior2.__index = UnitWaypointBehavior2
UnitWaypointBehavior2.className = 'UnitWaypointBehavior2'
UnitWaypointBehavior2.javaClassName = 'org.allbinary.game.layer.unit.UnitWaypointBehavior2'
setmetatable(UnitWaypointBehavior2, {__index: UnitWaypointBehavior})
BuildingSteeringVisitor = {}
BuildingSteeringVisitor.__index = BuildingSteeringVisitor
BuildingSteeringVisitor.className = 'BuildingSteeringVisitor'
BuildingSteeringVisitor.javaClassName = 'org.allbinary.game.layer.unit.UnitWaypointBehavior2$BuildingSteeringVisitor'
setmetatable(BuildingSteeringVisitor, {__index: SteeringVisitor})
UnitWaypointBehavior2.BuildingSteeringVisitor = BuildingSteeringVisitor
BuildingSteeringVisitor._init_fields = =>
  self.positionList_pBuildingSteeringVisitor = BasicArrayListD.new()
  return
BuildingSteeringVisitor._jinit = (self) ->
  java_super_init(SteeringVisitor, self)
  BuildingSteeringVisitor._init_fields(self)
  return self
BuildingSteeringVisitor.new = ->
  return BuildingSteeringVisitor._jinit(setmetatable({}, BuildingSteeringVisitor))
BuildingSteeringVisitor.newEnclosed = (outer) ->
  return BuildingSteeringVisitor._jinit(setmetatable({__javaOuter: outer}, BuildingSteeringVisitor))
BuildingSteeringVisitor.visit = (anyType) =>
  logUtil = LogUtil.getInstance()
  jm_fn_4 = ->
    if self\getList()\size() > 0
      allbinaryLayer = self\getList()\get(0)
      cellPosition = self\getPositionList()\get(0)
      clear = self.__javaOuter\buildingChase(allbinaryLayer, cellPosition)
      if clear
        self\getList()\clear()
        self.positionList_pBuildingSteeringVisitor\clear()
        do
          return '__jreturn', NullUtil.getInstance().NULL_OBJECT
      do
        return '__jreturn', BooleanFactory.getInstance().FALSE
    do
      return '__jreturn', NullUtil.getInstance().NULL_OBJECT
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      commonStrings = CommonStrings.getInstance()
      logUtil\put(commonStrings.EXCEPTION, self, 'visit', e)
      return NullUtil.getInstance().NULL_OBJECT
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(BuildingSteeringVisitor, 'visit', 1, nil, 'ClassOrInterfaceType:Any')
BuildingSteeringVisitor.getPositionList = =>
  return self.positionList_pBuildingSteeringVisitor
java_overload(BuildingSteeringVisitor, 'getPositionList', 0, nil, '')
UnitWaypointBehavior2._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.unitWaypointStrings_pUnitWaypointBehavior2 = UnitWaypointStrings.getInstance()
  self.basicColorFactory_pUnitWaypointBehavior2 = BasicColorFactory.getInstance()
  self.layerDistanceUtil_pUnitWaypointBehavior2 = LayerDistanceUtil.getInstance()
  self.pathFindingThreadPool_pUnitWaypointBehavior2 = PathFindingThreadPool.getInstance()
  if self.progressTimeDelayHelper_pUnitWaypointBehavior2 == nil
    self.progressTimeDelayHelper_pUnitWaypointBehavior2 = nil
  if self.wanderPathsList_pUnitWaypointBehavior2 == nil
    self.wanderPathsList_pUnitWaypointBehavior2 = nil
  if self.waypointPathRunnable_pUnitWaypointBehavior2 == nil
    self.waypointPathRunnable_pUnitWaypointBehavior2 = nil
  self.sensorRange_pUnitWaypointBehavior2 = 0
  self.closeRange_pUnitWaypointBehavior2 = 0
  self.nextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2 = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  self.afterNextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2 = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  if self.waitingOnTargetPath_pUnitWaypointBehavior2 == nil
    self.waitingOnTargetPath_pUnitWaypointBehavior2 = false
  if self.waitingOnWaypointPath_pUnitWaypointBehavior2 == nil
    self.waitingOnWaypointPath_pUnitWaypointBehavior2 = false
  self.targetWithoutCachedPathLayerInterface_pUnitWaypointBehavior2 = CollidableDestroyableDamageableLayer.getNullInstance()
  self.buildingSteeringVisitor_pUnitWaypointBehavior2 = BuildingSteeringVisitor.newEnclosed(self)
  return
UnitWaypointBehavior2._jinit = (self, ownerAdvancedRTSGameLayer, fakeWaypoint) ->
  java_super_init(UnitWaypointBehavior, self, ownerAdvancedRTSGameLayer, fakeWaypoint)
  UnitWaypointBehavior2._init_fields(self)
  self.progressTimeDelayHelper_pUnitWaypointBehavior2 = TimeDelayHelper.new(5000)
  self.wanderPathsList_pUnitWaypointBehavior2 = BasicArrayListD.new()
  features = Features.getInstance()
  jm_fn_5 = ->
    if J2MEUtil.isHTML()
      return MultipassWaypointPathRunnable.new()
    else
      return WaypointPathRunnable.new()
    return
  self.waypointPathRunnable_pUnitWaypointBehavior2 = (jm_fn_5)()
  return self
UnitWaypointBehavior2.new = (...) ->
  self = setmetatable({}, UnitWaypointBehavior2)
  UnitWaypointBehavior2._jinit(self, ...)
  return self
UnitWaypointBehavior2.initRange = (weaponRange) =>
  java_super(UnitWaypointBehavior, 'initRange', 1)(self, weaponRange)
  self.closeRange_pUnitWaypointBehavior2 = weaponRange
  self.sensorRange_pUnitWaypointBehavior2 = (((weaponRange * 4) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP\initRange(self.associatedAdvancedRTSGameLayer, self.closeRange_pUnitWaypointBehavior2, self.sensorRange_pUnitWaypointBehavior2)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(UnitWaypointBehavior2, 'initRange', 1, jm_fn_6, 'INT:')
UnitWaypointBehavior2.getNextUnvisitedPathGeographicMapCellPosition = =>
  return self.nextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2
java_overload(UnitWaypointBehavior2, 'getNextUnvisitedPathGeographicMapCellPosition', 0, nil, '')
UnitWaypointBehavior2.isRunning = =>
  if self.waypointPathRunnable_pUnitWaypointBehavior2\isRunning()
    return true
  else
    return false
  return
java_overload(UnitWaypointBehavior2, 'isRunning', 0, nil, '')
UnitWaypointBehavior2.processTick = (allBinaryLayerManager) =>
  if self.waypointPathRunnable_pUnitWaypointBehavior2\isRunning()
    if not rawequal(self.waypointPathsListP, UnitWaypointBehavior2.runningWaypointPathList)
      self.waypointPathRunnable_pUnitWaypointBehavior2\setRunning(false)
      if self.waitingOnTargetPath_pUnitWaypointBehavior2
        self\setTargetPath()
      elseif self.waitingOnWaypointPath_pUnitWaypointBehavior2
        self\setWaypointPath(self.waypointPathRunnable_pUnitWaypointBehavior2\getTargetLayer())
      else
        error(require('java.lang.Exception').new('Should not happen'), 0)
    else
      return
  self\processTargetList()
  if not (self.waypointPathRunnable_pUnitWaypointBehavior2\isRunning())
    self\processWaypoint()
  else
    return
  if not (self.waypointPathRunnable_pUnitWaypointBehavior2\isRunning())
    self\processTargeting()
  else
    return
  if not (self.waypointPathRunnable_pUnitWaypointBehavior2\isRunning())
    self\teleportIfNoProgress()
  else
    return
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager'))
  java_overload(UnitWaypointBehavior2, 'processTick', 1, jm_fn_7, 'ClassOrInterfaceType:AllBinaryLayerManager')
UnitWaypointBehavior2.onEnemyMovement = (layerInterface) =>
  anotherTargetDistance = self.layerDistanceUtil_pUnitWaypointBehavior2\getDistance(self.associatedAdvancedRTSGameLayer, layerInterface)
  if rawequal(layerInterface, self.currentTargetLayerInterfaceP)
    self\setCurrentTargetDistance(anotherTargetDistance)
  else
    self\processPossibleTarget(layerInterface, anotherTargetDistance)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AdvancedRTSGameLayer'))
  java_overload(UnitWaypointBehavior2, 'onEnemyMovement', 1, jm_fn_8, 'ClassOrInterfaceType:AdvancedRTSGameLayer')
UnitWaypointBehavior2.processPossibleTarget = (layerInterface, anotherTargetDistance) =>
  isShorterThanCurrentTargetDistance = self\getCurrentTargetDistance() > anotherTargetDistance
  isCurrentTargetDestroyed = (not rawequal(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance())) and self.currentTargetLayerInterfaceP\isDestroyed()
  self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP\processPossibleTarget(self.associatedAdvancedRTSGameLayer, self, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed)
  if self\isWaypointListEmptyOrOnlyTargets() and self\isInSensorRange(layerInterface, anotherTargetDistance) and (isShorterThanCurrentTargetDistance or isCurrentTargetDestroyed)
    self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP\processSetTarget(self.associatedAdvancedRTSGameLayer, self, layerInterface, anotherTargetDistance)
    self\setTarget(layerInterface, anotherTargetDistance)
  elseif self\isCloseRange(layerInterface, anotherTargetDistance) and (isShorterThanCurrentTargetDistance or isCurrentTargetDestroyed)
    self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP\processPossibleTargetCloser(self.associatedAdvancedRTSGameLayer, self, layerInterface, anotherTargetDistance)
    self\setTarget(layerInterface, anotherTargetDistance)
  return
do
  jm_fn_9 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AdvancedRTSGameLayer')) and type(java_a2) == 'number'
  java_overload(UnitWaypointBehavior2, 'processPossibleTarget', 2, jm_fn_9, 'ClassOrInterfaceType:AdvancedRTSGameLayer,INT:')
UnitWaypointBehavior2.teleportIfNoProgress = =>
  if self\isTrackingWaypoint() or self.associatedAdvancedRTSGameLayer\getParentLayer()\isDestroyed()
    if self.progressTimeDelayHelper_pUnitWaypointBehavior2\isTimeTNT() and (not rawequal(self.nextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
      self.associatedAdvancedRTSGameLayer\teleportTo(self.nextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2)
    if self\getCompleteTimeDelayHelper()\isTimeTNT()
      geographicMapCellPosition = self.currentGeographicMapCellHistoryP\getTracked()\get((((self.currentGeographicMapCellHistoryP\getSize() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
      self.associatedAdvancedRTSGameLayer\teleportTo(geographicMapCellPosition)
  return
java_overload(UnitWaypointBehavior2, 'teleportIfNoProgress', 0, nil, '')
UnitWaypointBehavior2.setTarget = (layerInterface, anotherTargetDistance) =>
  self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP\setTarget(self.associatedAdvancedRTSGameLayer, self, layerInterface, anotherTargetDistance)
  self.associatedAdvancedRTSGameLayer\getCaptionAnimationHelper()\update(self.unitWaypointStrings_pUnitWaypointBehavior2.TARGET, BasicColorFactory.getInstance().GREEN)
  self.associatedAdvancedRTSGameLayer\setLoad(0)
  self\setCurrentTargetDistance(anotherTargetDistance)
  self\setCurrentTargetLayerInterface(layerInterface)
  self\setTrackingWaypoint(false)
  self.targetList\clear()
  if (not (self\isCloseRange(layerInterface, anotherTargetDistance))) and self\canInsertWaypoint(0, self.currentTargetLayerInterfaceP)
    geographicMapCellPosition = self.associatedAdvancedRTSGameLayer\getCurrentGeographicMapCellPosition()
    pathFindingLayerInterface = (self.currentTargetLayerInterfaceP)
    waypoint = pathFindingLayerInterface\getWaypointBehavior()\getWaypoint()
    list = waypoint\getPathsListFromCacheOnly(geographicMapCellPosition)
    self\setWaypointPathsList(list)
    if rawequal(self.waypointPathsListP, nil)
      self.targetWithoutCachedPathLayerInterface_pUnitWaypointBehavior2 = self.currentTargetLayerInterfaceP
    elseif not rawequal(self.waypointPathsListP\size(), 0)
      self\setTargetPath()
  return
do
  jm_fn_10 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AdvancedRTSGameLayer')) and type(java_a2) == 'number'
  java_overload(UnitWaypointBehavior2, 'setTarget', 2, jm_fn_10, 'ClassOrInterfaceType:AdvancedRTSGameLayer,INT:')
UnitWaypointBehavior2.setTargetPath = =>
  if not rawequal(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance())
    if self.currentTargetLayerInterfaceP\isDestroyed()
      self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP\setTargetPath(self.associatedAdvancedRTSGameLayer)
      self.associatedAdvancedRTSGameLayer\getCaptionAnimationHelper()\update(self.unitWaypointStrings_pUnitWaypointBehavior2.KILL, self.basicColorFactory_pUnitWaypointBehavior2.ORANGE)
      self\clearTarget()
      return
    if rawequal(self.currentTargetLayerInterfaceP, self.waypointPathRunnable_pUnitWaypointBehavior2\getTargetLayer())
      self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP\setTargetPathIgnoreNewPath(self.associatedAdvancedRTSGameLayer, self)
      self\insertWaypoint(0, self.currentTargetLayerInterfaceP)
      self\setRandomGeographicMapCellHistory(self.waypointPathsListP)
  return
java_overload(UnitWaypointBehavior2, 'setTargetPath', 0, nil, '')
UnitWaypointBehavior2.setGeographicMapCellHistoryPath = (geographicMapCellPositionBasicArrayList) =>
  self\setCurrentPathGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
  self.nextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2 = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  java_super(UnitWaypointBehavior, 'setGeographicMapCellHistoryPath', 1)(self, geographicMapCellPositionBasicArrayList)
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList'))
  java_overload(UnitWaypointBehavior2, 'setGeographicMapCellHistoryPath', 1, jm_fn_11, 'ClassOrInterfaceType:BasicArrayList')
UnitWaypointBehavior2.processWaypoint = =>
  size = self.targetList\size()
  if size > 0
    targetLayer = self.targetList\get(0)
    self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP\processWaypoint(self.associatedAdvancedRTSGameLayer, self, targetLayer, size)
    if targetLayer\isDestroyed()
      self.associatedAdvancedRTSGameLayer\getCaptionAnimationHelper()\update(self.unitWaypointStrings_pUnitWaypointBehavior2.WAYPOINT_DESTROYED_SHORT, self.basicColorFactory_pUnitWaypointBehavior2.YELLOW)
      self\removeWaypoint(targetLayer, self.unitWaypointStrings_pUnitWaypointBehavior2.WAYPOINT_DESTROYED)
    else
      geographicMapCellPosition = self.associatedAdvancedRTSGameLayer\getCurrentGeographicMapCellPosition()
      if self\isTrackingWaypoint()
        self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP\processWaypointTracked(self.associatedAdvancedRTSGameLayer, self)
        if self\visitIfAtMidPoint(geographicMapCellPosition)
          self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP\processWaypointTrackedVisit(self.associatedAdvancedRTSGameLayer, geographicMapCellPosition)
        if self.currentGeographicMapCellHistoryP\isAllVisited2() and (not rawequal(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance()))
          oldWaypointLayer = self.currentTargetLayerInterfaceP
          oldWaypointLayer\getWaypointBehavior()\getWaypoint()\visit(self.associatedAdvancedRTSGameLayer)
          self.associatedAdvancedRTSGameLayer\getCaptionAnimationHelper()\update(self.unitWaypointStrings_pUnitWaypointBehavior2.ALL_VISITED_SHORT, self.basicColorFactory_pUnitWaypointBehavior2.GREEN)
          self\removeWaypoint(self.currentTargetLayerInterfaceP, self.unitWaypointStrings_pUnitWaypointBehavior2.ALL_VISITED)
      elseif rawequal(self.currentTargetLayerInterfaceP, nil) or self.waypointOverridesAttacking
        list = targetLayer\getWaypointBehavior()\getWaypoint()\getPathsListFromCacheOnly(geographicMapCellPosition)
        self\setWaypointPathsList(list)
        if rawequal(self.waypointPathsListP, nil)
          self.waitingOnWaypointPath_pUnitWaypointBehavior2 = true
          self.associatedAdvancedRTSGameLayer\getCaptionAnimationHelper()\update(self.unitWaypointStrings_pUnitWaypointBehavior2.THINKING, self.basicColorFactory_pUnitWaypointBehavior2.GREEN)
          self\runWaypointPathTask(targetLayer)
          return
        self\setWaypointPath(targetLayer)
  return
java_overload(UnitWaypointBehavior2, 'processWaypoint', 0, nil, '')
UnitWaypointBehavior2.wander = =>
  if self.currentGeographicMapCellHistoryP\isAllVisited2()
    self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP\wander(self.associatedAdvancedRTSGameLayer)
    self.associatedAdvancedRTSGameLayer\getCaptionAnimationHelper()\update(self.unitWaypointStrings_pUnitWaypointBehavior2.WANDERING, self.basicColorFactory_pUnitWaypointBehavior2.RED)
    self.wanderPathsList_pUnitWaypointBehavior2\clear()
    self.wanderPathsList_pUnitWaypointBehavior2\add(self.associatedAdvancedRTSGameLayer\getSurroundingGeographicMapCellPositionList())
    self\setRandomGeographicMapCellHistory(self.wanderPathsList_pUnitWaypointBehavior2)
  self\visitIfAtMidPoint(self\getCurrentPathGeographicMapCellPosition())
  self\updateCurrentPathGeographicMapCellPosition()
  self.associatedAdvancedRTSGameLayer\trackTo(self.unitWaypointStrings_pUnitWaypointBehavior2.NEXT_PATH_NODE)
  return
java_overload(UnitWaypointBehavior2, 'wander', 0, nil, '')
UnitWaypointBehavior2.visitIfAtMidPoint = (geographicMapCellPosition) =>
  unitLayer = self.associatedAdvancedRTSGameLayer
  if (not rawequal(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) and rawequal(self.nextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2, geographicMapCellPosition)
    point = geographicMapCellPosition\getMidPoint()
    afterNextPoint = self.afterNextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2\getMidPoint()
    beyondMidPoint = true
    if rawequal(geographicMapCellPosition\getColumn(), self.afterNextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2\getColumn())
      nil
    elseif point\getX() < afterNextPoint\getX()
      if (((unitLayer\getXP() + unitLayer\getHalfWidth()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) < point\getX()
        beyondMidPoint = false
    else
      if (((unitLayer\getXP() + unitLayer\getHalfWidth()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) > point\getX()
        beyondMidPoint = false
    if rawequal(geographicMapCellPosition\getRow(), self.afterNextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2\getRow())
      nil
    elseif point\getY() < afterNextPoint\getY()
      if (((unitLayer\getYP() + unitLayer\getHalfHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) < point\getY()
        beyondMidPoint = false
    else
      if (((unitLayer\getYP() + unitLayer\getHalfHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) > point\getY()
        beyondMidPoint = false
    if beyondMidPoint
      return self.currentGeographicMapCellHistoryP\visit(geographicMapCellPosition)
  return false
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GeographicMapCellPosition'))
  java_overload(UnitWaypointBehavior2, 'visitIfAtMidPoint', 1, jm_fn_12, 'ClassOrInterfaceType:GeographicMapCellPosition')
UnitWaypointBehavior2.processTargetList = =>
  self.targetWithoutCachedPathLayerInterface_pUnitWaypointBehavior2 = CollidableDestroyableDamageableLayer.getNullInstance()
  for index = self\getPossibleTargetList()\size() - 1, 0, -1
    layerInterface = self\getPossibleTargetList()\get(index)
    if layerInterface\isDestroyed()
      self\getPossibleTargetList()\remove(layerInterface)
    else
      self\onEnemyMovement(layerInterface)
  if not rawequal(self.targetWithoutCachedPathLayerInterface_pUnitWaypointBehavior2, CollidableDestroyableDamageableLayer.getNullInstance())
    self.waitingOnTargetPath_pUnitWaypointBehavior2 = true
    self.associatedAdvancedRTSGameLayer\getCaptionAnimationHelper()\update(self.unitWaypointStrings_pUnitWaypointBehavior2.THINKING_ABOUT_TARGET, self.basicColorFactory_pUnitWaypointBehavior2.GREEN)
    self\runWaypointPathTask(self.currentTargetLayerInterfaceP)
  self\getPossibleTargetList()\clear()
  return
java_overload(UnitWaypointBehavior2, 'processTargetList', 0, nil, '')
UnitWaypointBehavior2.processTargeting = =>
  if (not rawequal(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance())) and (self\isInSensorRange(self.currentTargetLayerInterfaceP, self\getCurrentTargetDistance()) or self\isTrackingWaypoint())
    if self.currentTargetLayerInterfaceP\isDestroyed()
      self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP\targetDestroyed(self.associatedAdvancedRTSGameLayer)
      self.associatedAdvancedRTSGameLayer\getCaptionAnimationHelper()\update(self.unitWaypointStrings_pUnitWaypointBehavior2.KILL, self.basicColorFactory_pUnitWaypointBehavior2.ORANGE)
      self\clearTarget()
      return
    dx = 0
    dy = 0
    if self\isTrackingWaypoint()
      self\updateCurrentPathGeographicMapCellPosition()
      point = self.nextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2\getMidPoint()
      dx = (((self.associatedAdvancedRTSGameLayer\getXP() + self.associatedAdvancedRTSGameLayer\getHalfWidth() - point\getX()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      dy = (((self.associatedAdvancedRTSGameLayer\getYP() + self.associatedAdvancedRTSGameLayer\getHalfHeight() - point\getY()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP\processTargeting(self.associatedAdvancedRTSGameLayer, dx, dy)
    else
      self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP\processTargetingNonWayPoint(self.associatedAdvancedRTSGameLayer, dx, dy)
      dx = ((((self.associatedAdvancedRTSGameLayer\getXP() + self.associatedAdvancedRTSGameLayer\getHalfWidth()) - (self.currentTargetLayerInterfaceP\getXP() + self.currentTargetLayerInterfaceP\getHalfWidth())) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      dy = ((((self.associatedAdvancedRTSGameLayer\getYP() + self.associatedAdvancedRTSGameLayer\getHalfHeight()) - (self.currentTargetLayerInterfaceP\getYP() + self.currentTargetLayerInterfaceP\getHalfHeight())) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    self.associatedAdvancedRTSGameLayer\trackToDXY(dx, dy)
  else
    if self.associatedAdvancedRTSGameLayer\getParentLayer()\isDestroyed()
      self\wander()
    else
      if self.associatedAdvancedRTSGameLayer.showMoreCaptionStates
        self.associatedAdvancedRTSGameLayer\getCaptionAnimationHelper()\update(self.unitWaypointStrings_pUnitWaypointBehavior2.STOP, self.basicColorFactory_pUnitWaypointBehavior2.YELLOW)
      self.associatedAdvancedRTSGameLayer\allStop()
  return
java_overload(UnitWaypointBehavior2, 'processTargeting', 0, nil, '')
UnitWaypointBehavior2.updateCurrentPathGeographicMapCellPosition = =>
  self\setLastPathGeographicMapCellPosition(self\getCurrentPathGeographicMapCellPosition())
  self\setCurrentPathGeographicMapCellPosition(self.nextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2)
  self.nextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2 = self.currentGeographicMapCellHistoryP\getFirstUnvisited()
  self.afterNextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2 = self.currentGeographicMapCellHistoryP\getAfterIfNotLast(self.nextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2)
  if not rawequal(self\getCurrentPathGeographicMapCellPosition(), self.nextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2)
    self.progressTimeDelayHelper_pUnitWaypointBehavior2\setStartTimeTNT()
  return
java_overload(UnitWaypointBehavior2, 'updateCurrentPathGeographicMapCellPosition', 0, nil, '')
UnitWaypointBehavior2.setWaypointPath = (waypointLayer) =>
  if not rawequal(self.waypointPathsListP\size(), 0)
    self\setCurrentTargetLayerInterface(waypointLayer)
    MAX = require('java.lang.Integer').MAX_VALUE
    self\setCurrentTargetDistance(MAX)
    self\setRandomGeographicMapCellHistory(self.waypointPathsListP)
  else
    waypointLayer\getWaypointBehavior()\getWaypoint()\visit(self.associatedAdvancedRTSGameLayer)
    self.associatedAdvancedRTSGameLayer\getCaptionAnimationHelper()\update(self.unitWaypointStrings_pUnitWaypointBehavior2.ALREADY_THERE_SHORT, self.basicColorFactory_pUnitWaypointBehavior2.YELLOW)
    self\removeWaypoint(waypointLayer, self.unitWaypointStrings_pUnitWaypointBehavior2.ALREADY_THERE)
  return
do
  jm_fn_13 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AdvancedRTSGameLayer'))
  java_overload(UnitWaypointBehavior2, 'setWaypointPath', 1, jm_fn_13, 'ClassOrInterfaceType:AdvancedRTSGameLayer')
UnitWaypointBehavior2.runWaypointPathTask = (waypointLayer) =>
  self\setWaypointPathsList(UnitWaypointBehavior2.runningWaypointPathList)
  if self.waypointPathRunnable_pUnitWaypointBehavior2\isRunning()
    error(require('java.lang.Exception').new('Should never be running here'), 0)
  self.waypointPathRunnable_pUnitWaypointBehavior2\setRunning(true)
  self.waypointPathRunnable_pUnitWaypointBehavior2\setUnitLayer(self.associatedAdvancedRTSGameLayer)
  self.waypointPathRunnable_pUnitWaypointBehavior2\setTargetLayer(waypointLayer)
  self.pathFindingThreadPool_pUnitWaypointBehavior2\runTask(self.waypointPathRunnable_pUnitWaypointBehavior2)
  return
do
  jm_fn_14 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AdvancedRTSGameLayer'))
  java_overload(UnitWaypointBehavior2, 'runWaypointPathTask', 1, jm_fn_14, 'ClassOrInterfaceType:AdvancedRTSGameLayer')
UnitWaypointBehavior2.removeWaypoint = (waypointLayer, reason) =>
  self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP\removeWaypoint(self.associatedAdvancedRTSGameLayer, self, waypointLayer, reason)
  self.targetList\remove(waypointLayer)
  self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP\removeWaypointList(self.associatedAdvancedRTSGameLayer, self, self.targetList)
  if rawequal(self.currentTargetLayerInterfaceP, waypointLayer)
    self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP\removeWaypointClear(self.associatedAdvancedRTSGameLayer)
    self\clearTarget()
  return
do
  jm_fn_15 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSLayer')) and (java_a2 == nil or type(java_a2) == 'string')
  java_overload(UnitWaypointBehavior2, 'removeWaypoint', 2, jm_fn_15, 'ClassOrInterfaceType:RTSLayer,ClassOrInterfaceType:String')
UnitWaypointBehavior2.clearTarget = =>
  self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP\clearTarget(self.associatedAdvancedRTSGameLayer)
  self\setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer.getNullInstance())
  self\setTrackingWaypoint(false)
  MAX = require('java.lang.Integer').MAX_VALUE
  self\setCurrentTargetDistance(MAX)
  TrackingEventHandler.getInstance()\fireEvent(self.associatedAdvancedRTSGameLayer\getTrackingEvent())
  return
java_overload(UnitWaypointBehavior2, 'clearTarget', 0, nil, '')
UnitWaypointBehavior2.isWaypointListEmptyOrOnlyTargets = =>
  list = self.targetList
  if rawequal(list\size(), 0)
    return true
  for index = list\size() - 1, 0, -1
    layerInterface = list\get(index)
    if layerInterface\isWaypointListEmptyOrOnlyTargets()
      return false
  return true
java_overload(UnitWaypointBehavior2, 'isWaypointListEmptyOrOnlyTargets', 0, nil, '')
UnitWaypointBehavior2.isCloseRange = (layerInterface, targetDistance) =>
  return targetDistance < (((self.closeRange_pUnitWaypointBehavior2 + layerInterface\getHalfHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
do
  jm_fn_16 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AdvancedRTSGameLayer')) and type(java_a2) == 'number'
  java_overload(UnitWaypointBehavior2, 'isCloseRange', 2, jm_fn_16, 'ClassOrInterfaceType:AdvancedRTSGameLayer,INT:')
UnitWaypointBehavior2.isInSensorRange = (layerInterface, targetDistance) =>
  return targetDistance < (((self.sensorRange_pUnitWaypointBehavior2 + layerInterface\getHalfHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
do
  jm_fn_17 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CollidableDestroyableDamageableLayer')) and type(java_a2) == 'number'
  java_overload(UnitWaypointBehavior2, 'isInSensorRange', 2, jm_fn_17, 'ClassOrInterfaceType:CollidableDestroyableDamageableLayer,INT:')
UnitWaypointBehavior2.getCurrentTargetingStateString = =>
  stringBuffer = StringMaker.new()
  if not rawequal(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance())
    stringBuffer\append(UnitWaypointBehavior2.TARGET_LAYER)
    stringBuffer\append(self.commonSeps.SPACE)
    stringBuffer\append(self.currentTargetLayerInterfaceP\getName())
    stringBuffer\append(' with ')
    stringBuffer\append(UnitWaypointBehavior2.TARGET_DISTANCE)
    stringBuffer\append(self.commonSeps.SPACE)
    stringBuffer\appendint(self\getCurrentTargetDistance())
  return require('allbinary_java').to_string(stringBuffer)
java_overload(UnitWaypointBehavior2, 'getCurrentTargetingStateString', 0, nil, '')
UnitWaypointBehavior2.addWaypointFromUser = (advancedRTSGameLayer) =>
  if advancedRTSGameLayer\isDestroyed()
    error(require('java.lang.Exception').new('Trying to add a dead: ' .. require('allbinary_java').to_string(advancedRTSGameLayer)), 0)
  self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP\addWaypointFromUser(self.associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
  self.targetList\clear()
  self.targetList\add(advancedRTSGameLayer)
  self\clearTarget()
  return
do
  jm_fn_18 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AdvancedRTSGameLayer'))
  java_overload(UnitWaypointBehavior2, 'addWaypointFromUser', 1, jm_fn_18, 'ClassOrInterfaceType:AdvancedRTSGameLayer')
UnitWaypointBehavior2.addBuildingChase = (allbinaryLayer, cellPosition) =>
  if not (self.buildingSteeringVisitor_pUnitWaypointBehavior2\getList()\contains(allbinaryLayer))
    self.buildingSteeringVisitor_pUnitWaypointBehavior2\getList()\add(allbinaryLayer)
    self.buildingSteeringVisitor_pUnitWaypointBehavior2\getPositionList()\add(cellPosition)
  if not (self\getSteeringVisitorList()\contains(self.buildingSteeringVisitor_pUnitWaypointBehavior2))
    self\getSteeringVisitorList()\add(self.buildingSteeringVisitor_pUnitWaypointBehavior2)
  return
do
  jm_fn_19 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayer')) and (java_a2 == nil or java_is(java_a2, 'GeographicMapCellPosition'))
  java_overload(UnitWaypointBehavior2, 'addBuildingChase', 2, jm_fn_19, 'ClassOrInterfaceType:AllBinaryLayer,ClassOrInterfaceType:GeographicMapCellPosition')
UnitWaypointBehavior2.buildingChase = (allbinaryLayer, cellPosition) =>
  return self.associatedAdvancedRTSGameLayer\buildingChase(allbinaryLayer, cellPosition)
do
  jm_fn_20 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayer')) and (java_a2 == nil or java_is(java_a2, 'GeographicMapCellPosition'))
  java_overload(UnitWaypointBehavior2, 'buildingChase', 2, jm_fn_20, 'ClassOrInterfaceType:AllBinaryLayer,ClassOrInterfaceType:GeographicMapCellPosition')
UnitWaypointBehavior2.runningWaypointPathList = BasicArrayListD.new()
UnitWaypointBehavior2.TARGET_DISTANCE = 'Target Distance'
UnitWaypointBehavior2.TARGET_LAYER = 'Target Layer'
return UnitWaypointBehavior2

