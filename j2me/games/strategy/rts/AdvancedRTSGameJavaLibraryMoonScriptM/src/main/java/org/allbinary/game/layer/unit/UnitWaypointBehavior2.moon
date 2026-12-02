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
  self.positionList = BasicArrayListD.new()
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
        self.positionList\clear()
        do
          return '__jreturn', NullUtil.getInstance().NULL_OBJECT
      do
        return '__jreturn', BooleanFactory.getInstance().FALSE
    do
      return '__jreturn', NullUtil.getInstance().NULL_OBJECT
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    logUtil\put(commonStrings.EXCEPTION, self, 'visit', e)
    return NullUtil.getInstance().NULL_OBJECT
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(BuildingSteeringVisitor, 'visit', 1)
BuildingSteeringVisitor.getPositionList = =>
  return self.positionList
java_overload(BuildingSteeringVisitor, 'getPositionList', 0)
UnitWaypointBehavior2._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.unitWaypointStrings = UnitWaypointStrings.getInstance()
  self.basicColorFactory = BasicColorFactory.getInstance()
  self.layerDistanceUtil = LayerDistanceUtil.getInstance()
  self.pathFindingThreadPool = PathFindingThreadPool.getInstance()
  if self.progressTimeDelayHelper == nil
    self.progressTimeDelayHelper = nil
  if self.wanderPathsList == nil
    self.wanderPathsList = nil
  if self.waypointPathRunnable == nil
    self.waypointPathRunnable = nil
  self.sensorRange = 0
  self.closeRange = 0
  self.nextUnvisitedPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  self.afterNextUnvisitedPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  if self.waitingOnTargetPath == nil
    self.waitingOnTargetPath = false
  if self.waitingOnWaypointPath == nil
    self.waitingOnWaypointPath = false
  self.targetWithoutCachedPathLayerInterface = CollidableDestroyableDamageableLayer.getNullInstance()
  self.buildingSteeringVisitor = BuildingSteeringVisitor.newEnclosed(self)
  return
UnitWaypointBehavior2._jinit = (self, ownerAdvancedRTSGameLayer, fakeWaypoint) ->
  java_super_init(UnitWaypointBehavior, self, ownerAdvancedRTSGameLayer, fakeWaypoint)
  UnitWaypointBehavior2._init_fields(self)
  self.progressTimeDelayHelper = TimeDelayHelper.new(5000)
  self.wanderPathsList = BasicArrayListD.new()
  features = Features.getInstance()
  jm_fn_5 = ->
    if J2MEUtil.isHTML()
      return MultipassWaypointPathRunnable.new()
    else
      return WaypointPathRunnable.new()
    return
  self.waypointPathRunnable = (jm_fn_5)()
  return self
UnitWaypointBehavior2.new = (...) ->
  self = setmetatable({}, UnitWaypointBehavior2)
  UnitWaypointBehavior2._jinit(self, ...)
  return self
UnitWaypointBehavior2.initRange = (weaponRange) =>
  java_super(UnitWaypointBehavior, 'initRange', 1)(self, weaponRange)
  self.closeRange = weaponRange
  self.sensorRange = weaponRange * 4
  self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP\initRange(self.associatedAdvancedRTSGameLayer, self.closeRange, self.sensorRange)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(UnitWaypointBehavior2, 'initRange', 1, jm_fn_6)
UnitWaypointBehavior2.getNextUnvisitedPathGeographicMapCellPosition = =>
  return self.nextUnvisitedPathGeographicMapCellPosition
java_overload(UnitWaypointBehavior2, 'getNextUnvisitedPathGeographicMapCellPosition', 0)
UnitWaypointBehavior2.isRunning = =>
  if self.waypointPathRunnable\isRunning()
    return true
  else
    return false
  return
java_overload(UnitWaypointBehavior2, 'isRunning', 0)
UnitWaypointBehavior2.processTick = (allBinaryLayerManager) =>
  if self.waypointPathRunnable\isRunning()
    if not rawequal(self.waypointPathsListP, UnitWaypointBehavior2.runningWaypointPathList)
      self.waypointPathRunnable\setRunning(false)
      if self.waitingOnTargetPath
        self\setTargetPath()
      elseif self.waitingOnWaypointPath
        self\setWaypointPath(self.waypointPathRunnable\getTargetLayer())
      else
        error(require('java.lang.Exception').new('Should not happen'), 0)
    else
      return
  self\processTargetList()
  if not (self.waypointPathRunnable\isRunning())
    self\processWaypoint()
  else
    return
  if not (self.waypointPathRunnable\isRunning())
    self\processTargeting()
  else
    return
  if not (self.waypointPathRunnable\isRunning())
    self\teleportIfNoProgress()
  else
    return
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager'))
  java_overload(UnitWaypointBehavior2, 'processTick', 1, jm_fn_7)
UnitWaypointBehavior2.onEnemyMovement = (layerInterface) =>
  anotherTargetDistance = self.layerDistanceUtil\getDistance(self.associatedAdvancedRTSGameLayer, layerInterface)
  if rawequal(layerInterface, self.currentTargetLayerInterfaceP)
    self\setCurrentTargetDistance(anotherTargetDistance)
  else
    self\processPossibleTarget(layerInterface, anotherTargetDistance)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AdvancedRTSGameLayer'))
  java_overload(UnitWaypointBehavior2, 'onEnemyMovement', 1, jm_fn_8)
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
  java_overload(UnitWaypointBehavior2, 'processPossibleTarget', 2, jm_fn_9)
UnitWaypointBehavior2.teleportIfNoProgress = =>
  if self\isTrackingWaypoint() or self.associatedAdvancedRTSGameLayer\getParentLayer()\isDestroyed()
    if self.progressTimeDelayHelper\isTimeTNT() and (not rawequal(self.nextUnvisitedPathGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
      self.associatedAdvancedRTSGameLayer\teleportTo(self.nextUnvisitedPathGeographicMapCellPosition)
    if self\getCompleteTimeDelayHelper()\isTimeTNT()
      geographicMapCellPosition = self.currentGeographicMapCellHistoryP\getTracked()\get(self.currentGeographicMapCellHistoryP\getSize() - 1)
      self.associatedAdvancedRTSGameLayer\teleportTo(geographicMapCellPosition)
  return
java_overload(UnitWaypointBehavior2, 'teleportIfNoProgress', 0)
UnitWaypointBehavior2.setTarget = (layerInterface, anotherTargetDistance) =>
  self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP\setTarget(self.associatedAdvancedRTSGameLayer, self, layerInterface, anotherTargetDistance)
  self.associatedAdvancedRTSGameLayer\getCaptionAnimationHelper()\update(self.unitWaypointStrings.TARGET, BasicColorFactory.getInstance().GREEN)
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
      self.targetWithoutCachedPathLayerInterface = self.currentTargetLayerInterfaceP
    elseif not rawequal(self.waypointPathsListP\size(), 0)
      self\setTargetPath()
  return
do
  jm_fn_10 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AdvancedRTSGameLayer')) and type(java_a2) == 'number'
  java_overload(UnitWaypointBehavior2, 'setTarget', 2, jm_fn_10)
UnitWaypointBehavior2.setTargetPath = =>
  if not rawequal(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance())
    if self.currentTargetLayerInterfaceP\isDestroyed()
      self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP\setTargetPath(self.associatedAdvancedRTSGameLayer)
      self.associatedAdvancedRTSGameLayer\getCaptionAnimationHelper()\update(self.unitWaypointStrings.KILL, self.basicColorFactory.ORANGE)
      self\clearTarget()
      return
    if rawequal(self.currentTargetLayerInterfaceP, self.waypointPathRunnable\getTargetLayer())
      self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP\setTargetPathIgnoreNewPath(self.associatedAdvancedRTSGameLayer, self)
      self\insertWaypoint(0, self.currentTargetLayerInterfaceP)
      self\setRandomGeographicMapCellHistory(self.waypointPathsListP)
  return
java_overload(UnitWaypointBehavior2, 'setTargetPath', 0)
UnitWaypointBehavior2.setGeographicMapCellHistoryPath = (geographicMapCellPositionBasicArrayList) =>
  self\setCurrentPathGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
  self.nextUnvisitedPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  java_super(UnitWaypointBehavior, 'setGeographicMapCellHistoryPath', 1)(self, geographicMapCellPositionBasicArrayList)
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList'))
  java_overload(UnitWaypointBehavior2, 'setGeographicMapCellHistoryPath', 1, jm_fn_11)
UnitWaypointBehavior2.processWaypoint = =>
  size = self.targetList\size()
  if size > 0
    targetLayer = self.targetList\get(0)
    self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP\processWaypoint(self.associatedAdvancedRTSGameLayer, self, targetLayer, size)
    if targetLayer\isDestroyed()
      self.associatedAdvancedRTSGameLayer\getCaptionAnimationHelper()\update(self.unitWaypointStrings.WAYPOINT_DESTROYED_SHORT, self.basicColorFactory.YELLOW)
      self\removeWaypoint(targetLayer, self.unitWaypointStrings.WAYPOINT_DESTROYED)
    else
      geographicMapCellPosition = self.associatedAdvancedRTSGameLayer\getCurrentGeographicMapCellPosition()
      if self\isTrackingWaypoint()
        self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP\processWaypointTracked(self.associatedAdvancedRTSGameLayer, self)
        if self\visitIfAtMidPoint(geographicMapCellPosition)
          self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP\processWaypointTrackedVisit(self.associatedAdvancedRTSGameLayer, geographicMapCellPosition)
        if self.currentGeographicMapCellHistoryP\isAllVisited2() and (not rawequal(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance()))
          oldWaypointLayer = self.currentTargetLayerInterfaceP
          oldWaypointLayer\getWaypointBehavior()\getWaypoint()\visit(self.associatedAdvancedRTSGameLayer)
          self.associatedAdvancedRTSGameLayer\getCaptionAnimationHelper()\update(self.unitWaypointStrings.ALL_VISITED_SHORT, self.basicColorFactory.GREEN)
          self\removeWaypoint(self.currentTargetLayerInterfaceP, self.unitWaypointStrings.ALL_VISITED)
      elseif rawequal(self.currentTargetLayerInterfaceP, nil) or self.waypointOverridesAttacking
        list = targetLayer\getWaypointBehavior()\getWaypoint()\getPathsListFromCacheOnly(geographicMapCellPosition)
        self\setWaypointPathsList(list)
        if rawequal(self.waypointPathsListP, nil)
          self.waitingOnWaypointPath = true
          self.associatedAdvancedRTSGameLayer\getCaptionAnimationHelper()\update(self.unitWaypointStrings.THINKING, self.basicColorFactory.GREEN)
          self\runWaypointPathTask(targetLayer)
          return
        self\setWaypointPath(targetLayer)
  return
java_overload(UnitWaypointBehavior2, 'processWaypoint', 0)
UnitWaypointBehavior2.wander = =>
  if self.currentGeographicMapCellHistoryP\isAllVisited2()
    self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP\wander(self.associatedAdvancedRTSGameLayer)
    self.associatedAdvancedRTSGameLayer\getCaptionAnimationHelper()\update(self.unitWaypointStrings.WANDERING, self.basicColorFactory.RED)
    self.wanderPathsList\clear()
    self.wanderPathsList\add(self.associatedAdvancedRTSGameLayer\getSurroundingGeographicMapCellPositionList())
    self\setRandomGeographicMapCellHistory(self.wanderPathsList)
  self\visitIfAtMidPoint(self\getCurrentPathGeographicMapCellPosition())
  self\updateCurrentPathGeographicMapCellPosition()
  self.associatedAdvancedRTSGameLayer\trackTo(self.unitWaypointStrings.NEXT_PATH_NODE)
  return
java_overload(UnitWaypointBehavior2, 'wander', 0)
UnitWaypointBehavior2.visitIfAtMidPoint = (geographicMapCellPosition) =>
  unitLayer = self.associatedAdvancedRTSGameLayer
  if (not rawequal(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) and rawequal(self.nextUnvisitedPathGeographicMapCellPosition, geographicMapCellPosition)
    point = geographicMapCellPosition\getMidPoint()
    afterNextPoint = self.afterNextUnvisitedPathGeographicMapCellPosition\getMidPoint()
    beyondMidPoint = true
    if rawequal(geographicMapCellPosition\getColumn(), self.afterNextUnvisitedPathGeographicMapCellPosition\getColumn())
      nil
    elseif point\getX() < afterNextPoint\getX()
      if unitLayer\getXP() + unitLayer\getHalfWidth() < point\getX()
        beyondMidPoint = false
    else
      if unitLayer\getXP() + unitLayer\getHalfWidth() > point\getX()
        beyondMidPoint = false
    if rawequal(geographicMapCellPosition\getRow(), self.afterNextUnvisitedPathGeographicMapCellPosition\getRow())
      nil
    elseif point\getY() < afterNextPoint\getY()
      if unitLayer\getYP() + unitLayer\getHalfHeight() < point\getY()
        beyondMidPoint = false
    else
      if unitLayer\getYP() + unitLayer\getHalfHeight() > point\getY()
        beyondMidPoint = false
    if beyondMidPoint
      return self.currentGeographicMapCellHistoryP\visit(geographicMapCellPosition)
  return false
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GeographicMapCellPosition'))
  java_overload(UnitWaypointBehavior2, 'visitIfAtMidPoint', 1, jm_fn_12)
UnitWaypointBehavior2.processTargetList = =>
  self.targetWithoutCachedPathLayerInterface = CollidableDestroyableDamageableLayer.getNullInstance()
  for index = self\getPossibleTargetList()\size() - 1, 0, -1
    layerInterface = self\getPossibleTargetList()\get(index)
    if layerInterface\isDestroyed()
      self\getPossibleTargetList()\remove(layerInterface)
    else
      self\onEnemyMovement(layerInterface)
  if not rawequal(self.targetWithoutCachedPathLayerInterface, CollidableDestroyableDamageableLayer.getNullInstance())
    self.waitingOnTargetPath = true
    self.associatedAdvancedRTSGameLayer\getCaptionAnimationHelper()\update(self.unitWaypointStrings.THINKING_ABOUT_TARGET, self.basicColorFactory.GREEN)
    self\runWaypointPathTask(self.currentTargetLayerInterfaceP)
  self\getPossibleTargetList()\clear()
  return
java_overload(UnitWaypointBehavior2, 'processTargetList', 0)
UnitWaypointBehavior2.processTargeting = =>
  if (not rawequal(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance())) and (self\isInSensorRange(self.currentTargetLayerInterfaceP, self\getCurrentTargetDistance()) or self\isTrackingWaypoint())
    if self.currentTargetLayerInterfaceP\isDestroyed()
      self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP\targetDestroyed(self.associatedAdvancedRTSGameLayer)
      self.associatedAdvancedRTSGameLayer\getCaptionAnimationHelper()\update(self.unitWaypointStrings.KILL, self.basicColorFactory.ORANGE)
      self\clearTarget()
      return
    dx = 0
    dy = 0
    if self\isTrackingWaypoint()
      self\updateCurrentPathGeographicMapCellPosition()
      point = self.nextUnvisitedPathGeographicMapCellPosition\getMidPoint()
      dx = self.associatedAdvancedRTSGameLayer\getXP() + self.associatedAdvancedRTSGameLayer\getHalfWidth() - point\getX()
      dy = self.associatedAdvancedRTSGameLayer\getYP() + self.associatedAdvancedRTSGameLayer\getHalfHeight() - point\getY()
      self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP\processTargeting(self.associatedAdvancedRTSGameLayer, dx, dy)
    else
      self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP\processTargetingNonWayPoint(self.associatedAdvancedRTSGameLayer, dx, dy)
      dx = (self.associatedAdvancedRTSGameLayer\getXP() + self.associatedAdvancedRTSGameLayer\getHalfWidth()) - (self.currentTargetLayerInterfaceP\getXP() + self.currentTargetLayerInterfaceP\getHalfWidth())
      dy = (self.associatedAdvancedRTSGameLayer\getYP() + self.associatedAdvancedRTSGameLayer\getHalfHeight()) - (self.currentTargetLayerInterfaceP\getYP() + self.currentTargetLayerInterfaceP\getHalfHeight())
    self.associatedAdvancedRTSGameLayer\trackToDXY(dx, dy)
  else
    if self.associatedAdvancedRTSGameLayer\getParentLayer()\isDestroyed()
      self\wander()
    else
      if self.associatedAdvancedRTSGameLayer.showMoreCaptionStates
        self.associatedAdvancedRTSGameLayer\getCaptionAnimationHelper()\update(self.unitWaypointStrings.STOP, self.basicColorFactory.YELLOW)
      self.associatedAdvancedRTSGameLayer\allStop()
  return
java_overload(UnitWaypointBehavior2, 'processTargeting', 0)
UnitWaypointBehavior2.updateCurrentPathGeographicMapCellPosition = =>
  self\setLastPathGeographicMapCellPosition(self\getCurrentPathGeographicMapCellPosition())
  self\setCurrentPathGeographicMapCellPosition(self.nextUnvisitedPathGeographicMapCellPosition)
  self.nextUnvisitedPathGeographicMapCellPosition = self.currentGeographicMapCellHistoryP\getFirstUnvisited()
  self.afterNextUnvisitedPathGeographicMapCellPosition = self.currentGeographicMapCellHistoryP\getAfterIfNotLast(self.nextUnvisitedPathGeographicMapCellPosition)
  if not rawequal(self\getCurrentPathGeographicMapCellPosition(), self.nextUnvisitedPathGeographicMapCellPosition)
    self.progressTimeDelayHelper\setStartTimeTNT()
  return
java_overload(UnitWaypointBehavior2, 'updateCurrentPathGeographicMapCellPosition', 0)
UnitWaypointBehavior2.setWaypointPath = (waypointLayer) =>
  if not rawequal(self.waypointPathsListP\size(), 0)
    self\setCurrentTargetLayerInterface(waypointLayer)
    MAX = require('java.lang.Integer').MAX_VALUE
    self\setCurrentTargetDistance(MAX)
    self\setRandomGeographicMapCellHistory(self.waypointPathsListP)
  else
    waypointLayer\getWaypointBehavior()\getWaypoint()\visit(self.associatedAdvancedRTSGameLayer)
    self.associatedAdvancedRTSGameLayer\getCaptionAnimationHelper()\update(self.unitWaypointStrings.ALREADY_THERE_SHORT, self.basicColorFactory.YELLOW)
    self\removeWaypoint(waypointLayer, self.unitWaypointStrings.ALREADY_THERE)
  return
do
  jm_fn_13 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AdvancedRTSGameLayer'))
  java_overload(UnitWaypointBehavior2, 'setWaypointPath', 1, jm_fn_13)
UnitWaypointBehavior2.runWaypointPathTask = (waypointLayer) =>
  self\setWaypointPathsList(UnitWaypointBehavior2.runningWaypointPathList)
  if self.waypointPathRunnable\isRunning()
    error(require('java.lang.Exception').new('Should never be running here'), 0)
  self.waypointPathRunnable\setRunning(true)
  self.waypointPathRunnable\setUnitLayer(self.associatedAdvancedRTSGameLayer)
  self.waypointPathRunnable\setTargetLayer(waypointLayer)
  self.pathFindingThreadPool\runTask(self.waypointPathRunnable)
  return
do
  jm_fn_14 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AdvancedRTSGameLayer'))
  java_overload(UnitWaypointBehavior2, 'runWaypointPathTask', 1, jm_fn_14)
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
  java_overload(UnitWaypointBehavior2, 'removeWaypoint', 2, jm_fn_15)
UnitWaypointBehavior2.clearTarget = =>
  self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP\clearTarget(self.associatedAdvancedRTSGameLayer)
  self\setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer.getNullInstance())
  self\setTrackingWaypoint(false)
  MAX = require('java.lang.Integer').MAX_VALUE
  self\setCurrentTargetDistance(MAX)
  TrackingEventHandler.getInstance()\fireEvent(self.associatedAdvancedRTSGameLayer\getTrackingEvent())
  return
java_overload(UnitWaypointBehavior2, 'clearTarget', 0)
UnitWaypointBehavior2.isWaypointListEmptyOrOnlyTargets = =>
  list = self.targetList
  if rawequal(list\size(), 0)
    return true
  for index = list\size() - 1, 0, -1
    layerInterface = list\get(index)
    if layerInterface\isWaypointListEmptyOrOnlyTargets()
      return false
  return true
java_overload(UnitWaypointBehavior2, 'isWaypointListEmptyOrOnlyTargets', 0)
UnitWaypointBehavior2.isCloseRange = (layerInterface, targetDistance) =>
  return targetDistance < self.closeRange + layerInterface\getHalfHeight()
do
  jm_fn_16 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AdvancedRTSGameLayer')) and type(java_a2) == 'number'
  java_overload(UnitWaypointBehavior2, 'isCloseRange', 2, jm_fn_16)
UnitWaypointBehavior2.isInSensorRange = (layerInterface, targetDistance) =>
  return targetDistance < self.sensorRange + layerInterface\getHalfHeight()
do
  jm_fn_17 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CollidableDestroyableDamageableLayer')) and type(java_a2) == 'number'
  java_overload(UnitWaypointBehavior2, 'isInSensorRange', 2, jm_fn_17)
UnitWaypointBehavior2.getCurrentTargetingStateString = =>
  stringBuffer = StringMaker.new()
  if not rawequal(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance())
    stringBuffer\append(UnitWaypointBehavior2.TARGET_LAYER)
    stringBuffer\append(self.commonSeps.SPACE)
    stringBuffer\append(self.currentTargetLayerInterfaceP\getName())
    stringBuffer\append(' with ')
    stringBuffer\append(UnitWaypointBehavior2.TARGET_DISTANCE)
    stringBuffer\append(self.commonSeps.SPACE)
    stringBuffer\appendint(java_int(self\getCurrentTargetDistance()))
  return tostring(stringBuffer)
java_overload(UnitWaypointBehavior2, 'getCurrentTargetingStateString', 0)
UnitWaypointBehavior2.addWaypointFromUser = (advancedRTSGameLayer) =>
  if advancedRTSGameLayer\isDestroyed()
    error(require('java.lang.Exception').new(require('allbinary_java').to_string('Trying to add a dead: ') .. require('allbinary_java').to_string(advancedRTSGameLayer)), 0)
  self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP\addWaypointFromUser(self.associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
  self.targetList\clear()
  self.targetList\add(advancedRTSGameLayer)
  self\clearTarget()
  return
do
  jm_fn_18 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AdvancedRTSGameLayer'))
  java_overload(UnitWaypointBehavior2, 'addWaypointFromUser', 1, jm_fn_18)
UnitWaypointBehavior2.addBuildingChase = (allbinaryLayer, cellPosition) =>
  if not (self.buildingSteeringVisitor\getList()\contains(allbinaryLayer))
    self.buildingSteeringVisitor\getList()\add(allbinaryLayer)
    self.buildingSteeringVisitor\getPositionList()\add(cellPosition)
  if not (self\getSteeringVisitorList()\contains(self.buildingSteeringVisitor))
    self\getSteeringVisitorList()\add(self.buildingSteeringVisitor)
  return
do
  jm_fn_19 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayer')) and (java_a2 == nil or java_is(java_a2, 'GeographicMapCellPosition'))
  java_overload(UnitWaypointBehavior2, 'addBuildingChase', 2, jm_fn_19)
UnitWaypointBehavior2.buildingChase = (allbinaryLayer, cellPosition) =>
  return self.associatedAdvancedRTSGameLayer\buildingChase(allbinaryLayer, cellPosition)
do
  jm_fn_20 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayer')) and (java_a2 == nil or java_is(java_a2, 'GeographicMapCellPosition'))
  java_overload(UnitWaypointBehavior2, 'buildingChase', 2, jm_fn_20)
UnitWaypointBehavior2.runningWaypointPathList = BasicArrayListD.new()
UnitWaypointBehavior2.TARGET_DISTANCE = 'Target Distance'
UnitWaypointBehavior2.TARGET_LAYER = 'Target Layer'
return UnitWaypointBehavior2

