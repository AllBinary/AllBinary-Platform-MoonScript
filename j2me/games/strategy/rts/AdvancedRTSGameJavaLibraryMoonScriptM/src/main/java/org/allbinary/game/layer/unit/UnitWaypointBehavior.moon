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
UnitWaypointBehavior = {}
package.loaded['org.allbinary.game.layer.unit.UnitWaypointBehavior'] = UnitWaypointBehavior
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
PrimaryWaypointHelper = java_lazy('org.allbinary.game.input.form.PrimaryWaypointHelper')
AdvancedRTSGameLayer = java_lazy('org.allbinary.game.layer.AdvancedRTSGameLayer')
RTSLayerEvent = java_lazy('org.allbinary.game.layer.RTSLayerEvent')
SensorAction = java_lazy('org.allbinary.game.layer.SensorAction')
SensorActionFactory = java_lazy('org.allbinary.game.layer.SensorActionFactory')
WaypointBehaviorBase = require('org.allbinary.game.layer.WaypointBehaviorBase')
BuildingLayer = java_lazy('org.allbinary.game.layer.building.BuildingLayer')
CollidableDestroyableDamageableLayer = java_lazy('org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer')
WaypointEventListenerInterface = java_lazy('org.allbinary.game.layer.waypoint.event.WaypointEventListenerInterface')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
EventStrings = java_lazy('org.allbinary.logic.util.event.EventStrings')
GeographicMapCellHistory = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellHistory')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
SimpleGeographicMapCellPositionFactory = java_lazy('org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
BasicArrayListUtil = java_lazy('org.allbinary.util.BasicArrayListUtil')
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
UnitWaypointBehavior.__index = UnitWaypointBehavior
UnitWaypointBehavior.className = 'UnitWaypointBehavior'
UnitWaypointBehavior.javaClassName = 'org.allbinary.game.layer.unit.UnitWaypointBehavior'
setmetatable(UnitWaypointBehavior, {__index: WaypointBehaviorBase})
UnitWaypointBehavior.java_implements = ' WaypointEventListenerInterface '
UnitWaypointBehavior.java_interfaces = ->
  return {WaypointEventListenerInterface}
UnitWaypointBehavior._init_fields = =>
  self.commonSeps = CommonSeps.getInstance()
  self.unitWaypointStrings = UnitWaypointStrings.getInstance()
  self.longWeaponRange = 0
  self.sensorAction = SensorActionFactory.getInstance().ATTACK
  if self.completeTimeDelayHelper == nil
    self.completeTimeDelayHelper = nil
  if self.currentGeographicMapCellHistoryP == nil
    self.currentGeographicMapCellHistoryP = nil
  self.lastPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  self.currentPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  if self.FAKE_WAYPOINT_LAYER == nil
    self.FAKE_WAYPOINT_LAYER = nil
  if self.targetList == nil
    self.targetList = nil
  if self.possibleTargetList == nil
    self.possibleTargetList = nil
  if self.associatedAdvancedRTSGameLayer == nil
    self.associatedAdvancedRTSGameLayer = nil
  self.moving = false
  self.movingFromStopped = false
  self.waypointPathsListP = BasicArrayListUtil.getInstance()\getImmutableInstance()
  self.currentTargetDistance = require('java.lang.Integer').MAX_VALUE
  self.currentTargetLayerInterfaceP = CollidableDestroyableDamageableLayer.getNullInstance()
  if self.trackingWaypoint == nil
    self.trackingWaypoint = false
  self.repeatedToLong = TimeDelayHelper.new(22000)
  return
UnitWaypointBehavior._jinit = (self, associatedAdvancedRTSGameLayer, fakeWaypoint) ->
  java_super_init(WaypointBehaviorBase, self)
  UnitWaypointBehavior._init_fields(self)
  self.associatedAdvancedRTSGameLayer = associatedAdvancedRTSGameLayer
  self.completeTimeDelayHelper = TimeDelayHelper.new(30000)
  self.targetList = BasicArrayListD.new()
  self.possibleTargetList = BasicArrayListD.new()
  self\setWaypointPathsList(BasicArrayListUtil.getInstance()\getImmutableInstance())
  self.currentGeographicMapCellHistoryP = GeographicMapCellHistory.new()
  self.FAKE_WAYPOINT_LAYER = fakeWaypoint
  return self
UnitWaypointBehavior.new = (...) ->
  self = setmetatable({}, UnitWaypointBehavior)
  UnitWaypointBehavior._jinit(self, ...)
  return self
UnitWaypointBehavior.initRange = (weaponRange) =>
  self.longWeaponRange = java_idiv(weaponRange, 2)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(UnitWaypointBehavior, 'initRange', 1, jm_fn_4)
UnitWaypointBehavior.onEvent = (eventObject) =>
  ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryEventObject'))
  java_overload(UnitWaypointBehavior, 'onEvent', 1, jm_fn_5)
UnitWaypointBehavior.onWaypointEvent = (event) =>
  advancedRTSGameLayer = event\getRtsLayer()
  self.associatedAdvancedRTSGameLayer.waypointLogHelperP\onWaypointEvent(self.associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
  if self.associatedAdvancedRTSGameLayer\isSelected()
    self\addWaypointFromUser(advancedRTSGameLayer)
  elseif advancedRTSGameLayer\shouldAddWaypointFromBuilding()
    self\addWaypointFromBuilding(advancedRTSGameLayer)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSLayerEvent'))
  java_overload(UnitWaypointBehavior, 'onWaypointEvent', 1, jm_fn_6)
UnitWaypointBehavior.addWaypointFromUser = (advancedRTSGameLayer) =>
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AdvancedRTSGameLayer'))
  java_overload(UnitWaypointBehavior, 'addWaypointFromUser', 1, jm_fn_7)
UnitWaypointBehavior.addWaypointFromBuilding = (advancedRTSGameLayer) =>
  if rawequal(advancedRTSGameLayer, PrimaryWaypointHelper.getInstance()\getWaypointLayer()) or rawequal(advancedRTSGameLayer\getParentLayer(), self.associatedAdvancedRTSGameLayer\getParentLayer())
    if not (self.targetList\contains(advancedRTSGameLayer))
      self.associatedAdvancedRTSGameLayer.waypointLogHelperP\addWaypointFromBuilding(self.associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
      if advancedRTSGameLayer\isDestroyed()
        error(require('java.lang.Exception').new(require('allbinary_java').to_string('Trying to add a dead: ') .. require('allbinary_java').to_string(advancedRTSGameLayer)), 0)
      self.targetList\add(advancedRTSGameLayer)
      self.associatedAdvancedRTSGameLayer.waypointLogHelperP\addWaypointFromBuildingList(self.associatedAdvancedRTSGameLayer, advancedRTSGameLayer, self.targetList)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AdvancedRTSGameLayer'))
  java_overload(UnitWaypointBehavior, 'addWaypointFromBuilding', 1, jm_fn_8)
UnitWaypointBehavior.isWaypointListEmptyOrOnlyTargets = =>
  return false
java_overload(UnitWaypointBehavior, 'isWaypointListEmptyOrOnlyTargets', 0)
UnitWaypointBehavior.insertWaypoint = (index, rtsLayer) =>
  if self\canInsertWaypoint(index, rtsLayer)
    self.associatedAdvancedRTSGameLayer.waypointLogHelperP\insertWaypoint(self.associatedAdvancedRTSGameLayer, index, rtsLayer, self\getName())
    if rtsLayer\isDestroyed()
      error(require('java.lang.Exception').new(require('allbinary_java').to_string('Trying to add a dead: ') .. require('allbinary_java').to_string(rtsLayer)), 0)
    self.targetList\addAt(index, rtsLayer)
    self.associatedAdvancedRTSGameLayer.waypointLogHelperP\insertWaypointList(self.associatedAdvancedRTSGameLayer, index, rtsLayer, self\getName(), self.targetList)
    return true
  return false
do
  jm_fn_9 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or java_is(java_a2, 'CollidableDestroyableDamageableLayer'))
  java_overload(UnitWaypointBehavior, 'insertWaypoint', 2, jm_fn_9)
UnitWaypointBehavior.move = =>
  if self\isMoving()
    self\setMovingFromStopped(false)
  else
    self\setMovingFromStopped(true)
  self\setMoving(false)
  return
java_overload(UnitWaypointBehavior, 'move', 0)
UnitWaypointBehavior.setRandomGeographicMapCellHistory = (pathsList) =>
  size = pathsList\size()
  self.associatedAdvancedRTSGameLayer.waypointLogHelperP\setRandomGeographicMapCellHistoryList(self.associatedAdvancedRTSGameLayer, pathsList)
  if size > 0
    geographicMapCellPositionBasicArrayList = BasicArrayListUtil.getInstance()\getRandom(pathsList)
    self\setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList)
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList'))
  java_overload(UnitWaypointBehavior, 'setRandomGeographicMapCellHistory', 1, jm_fn_10)
UnitWaypointBehavior.setGeographicMapCellHistoryPath = (geographicMapCellPositionBasicArrayList) =>
  self.lastPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  if self.associatedAdvancedRTSGameLayer.showMoreCaptionStates
    self.associatedAdvancedRTSGameLayer\getCaptionAnimationHelper()\update(self.unitWaypointStrings.PATHING, BasicColorFactory.getInstance().GREEN)
  self.currentGeographicMapCellHistoryP\init()
  self.associatedAdvancedRTSGameLayer\init(self.currentGeographicMapCellHistoryP, geographicMapCellPositionBasicArrayList)
  self\setTrackingWaypoint(true)
  self\getCompleteTimeDelayHelper()\setStartTimeTNT()
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList'))
  java_overload(UnitWaypointBehavior, 'setGeographicMapCellHistoryPath', 1, jm_fn_11)
UnitWaypointBehavior.canInsertWaypoint = (index, rtsLayer) =>
  if self.targetList\size() > 4
    nil
  elseif self.targetList\contains(rtsLayer)
    nil
  else
    return true
  return false
do
  jm_fn_12 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or java_is(java_a2, 'CollidableDestroyableDamageableLayer'))
  java_overload(UnitWaypointBehavior, 'canInsertWaypoint', 2, jm_fn_12)
UnitWaypointBehavior.addBuildingChase = (allbinaryLayer, cellPosition) =>
  return
do
  jm_fn_13 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayer')) and (java_a2 == nil or java_is(java_a2, 'GeographicMapCellPosition'))
  java_overload(UnitWaypointBehavior, 'addBuildingChase', 2, jm_fn_13)
UnitWaypointBehavior.moveAwayFromBuilding = (buildingLayer) =>
  geographicMapCellPosition = self.associatedAdvancedRTSGameLayer\getCurrentGeographicMapCellPosition()
  list = buildingLayer.geographicMapCellPositionAreaBase\getOccupyingGeographicMapCellPositionList()
  if list\contains(geographicMapCellPosition)
    if self\insertWaypoint(0, self.FAKE_WAYPOINT_LAYER)
      self.associatedAdvancedRTSGameLayer.waypointLogHelperP\moveAwayFromBuilding(self.associatedAdvancedRTSGameLayer)
      self\setCurrentTargetLayerInterface(self.FAKE_WAYPOINT_LAYER)
      pathsList = buildingLayer\getMoveOutOfBuildAreaPath(geographicMapCellPosition)
      self.associatedAdvancedRTSGameLayer\setClosestGeographicMapCellHistory(pathsList)
  return
do
  jm_fn_14 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BuildingLayer'))
  java_overload(UnitWaypointBehavior, 'moveAwayFromBuilding', 1, jm_fn_14)
UnitWaypointBehavior.needToMove = =>
  self.associatedAdvancedRTSGameLayer.waypointLogHelperP\needToMove(self.associatedAdvancedRTSGameLayer, self)
  if self\isTrackingWaypoint() or rawequal(self.sensorAction, SensorActionFactory.getInstance().EVADE) or ((not rawequal(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance())) and self\getCurrentTargetDistance() >= self.longWeaponRange + self.currentTargetLayerInterfaceP\getHalfHeight())
    self.repeatedToLong\setStartTimeTNT()
    return true
  if self.repeatedToLong\isTimeTNT()
    message = require('allbinary_java').to_string('Repeating too long: ') .. require('allbinary_java').to_string(self\getMovementLogicAsString())
    ForcedLogUtil.log(message, self.associatedAdvancedRTSGameLayer)
  return false
java_overload(UnitWaypointBehavior, 'needToMove', 0)
UnitWaypointBehavior.getMovementLogicAsString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append('isTrackingWaypoint: ')
  stringBuffer\appendboolean(self\isTrackingWaypoint())
  stringBuffer\append(' sensorAction: ')
  stringBuffer\append(self.sensorAction.name_f)
  stringBuffer\append(' getCurrentTargetLayerInterface: ')
  stringBuffer\append(StringUtil.getInstance()\toString(self.currentTargetLayerInterfaceP))
  if not rawequal(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance())
    stringBuffer\append(' Target Range: ')
    stringBuffer\appendint(self\getCurrentTargetDistance())
    stringBuffer\append(' >= ')
    stringBuffer\appendint(java_int(self.longWeaponRange + self.currentTargetLayerInterfaceP\getHalfHeight()))
  return tostring(stringBuffer)
java_overload(UnitWaypointBehavior, 'getMovementLogicAsString', 0)
UnitWaypointBehavior.isMovingFromStopped = =>
  return self.movingFromStopped
java_overload(UnitWaypointBehavior, 'isMovingFromStopped', 0)
UnitWaypointBehavior.setMovingFromStopped = (movingFromStopped) =>
  self.movingFromStopped = movingFromStopped
  return
do
  jm_fn_15 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(UnitWaypointBehavior, 'setMovingFromStopped', 1, jm_fn_15)
UnitWaypointBehavior.setWaypointPathsList = (waypointPathsList) =>
  self.waypointPathsListP = waypointPathsList
  return
do
  jm_fn_16 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList'))
  java_overload(UnitWaypointBehavior, 'setWaypointPathsList', 1, jm_fn_16)
UnitWaypointBehavior.getWaypointPathsList = =>
  return self.waypointPathsListP
java_overload(UnitWaypointBehavior, 'getWaypointPathsList', 0)
UnitWaypointBehavior.isMoving = =>
  return self.moving
java_overload(UnitWaypointBehavior, 'isMoving', 0)
UnitWaypointBehavior.setMoving = (moving) =>
  self.moving = moving
  return
do
  jm_fn_17 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(UnitWaypointBehavior, 'setMoving', 1, jm_fn_17)
UnitWaypointBehavior.isTrackingWaypoint = =>
  return self.trackingWaypoint
java_overload(UnitWaypointBehavior, 'isTrackingWaypoint', 0)
UnitWaypointBehavior.getPossibleTargetList = =>
  return self.possibleTargetList
java_overload(UnitWaypointBehavior, 'getPossibleTargetList', 0)
UnitWaypointBehavior.setLastPathGeographicMapCellPosition = (lastPathGeographicMapCellPosition) =>
  self.lastPathGeographicMapCellPosition = lastPathGeographicMapCellPosition
  return
do
  jm_fn_18 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GeographicMapCellPosition'))
  java_overload(UnitWaypointBehavior, 'setLastPathGeographicMapCellPosition', 1, jm_fn_18)
UnitWaypointBehavior.getLastPathGeographicMapCellPosition = =>
  return self.lastPathGeographicMapCellPosition
java_overload(UnitWaypointBehavior, 'getLastPathGeographicMapCellPosition', 0)
UnitWaypointBehavior.setCurrentPathGeographicMapCellPosition = (currentPathGeographicMapCellPosition) =>
  self.currentPathGeographicMapCellPosition = currentPathGeographicMapCellPosition
  return
do
  jm_fn_19 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GeographicMapCellPosition'))
  java_overload(UnitWaypointBehavior, 'setCurrentPathGeographicMapCellPosition', 1, jm_fn_19)
UnitWaypointBehavior.getCurrentPathGeographicMapCellPosition = =>
  return self.currentPathGeographicMapCellPosition
java_overload(UnitWaypointBehavior, 'getCurrentPathGeographicMapCellPosition', 0)
UnitWaypointBehavior.setSensorAction = (sensorAction) =>
  self.sensorAction = sensorAction
  return
do
  jm_fn_20 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'SensorAction'))
  java_overload(UnitWaypointBehavior, 'setSensorAction', 1, jm_fn_20)
UnitWaypointBehavior.getSensorAction = =>
  return self.sensorAction
java_overload(UnitWaypointBehavior, 'getSensorAction', 0)
UnitWaypointBehavior.setCurrentTargetLayerInterface = (currentTargetLayerInterface) =>
  self.currentTargetLayerInterfaceP = currentTargetLayerInterface
  return
do
  jm_fn_21 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CollidableDestroyableDamageableLayer'))
  java_overload(UnitWaypointBehavior, 'setCurrentTargetLayerInterface', 1, jm_fn_21)
UnitWaypointBehavior.getCurrentTargetLayerInterface = =>
  return self.currentTargetLayerInterfaceP
java_overload(UnitWaypointBehavior, 'getCurrentTargetLayerInterface', 0)
UnitWaypointBehavior.setCurrentTargetDistance = (currentTargetDistance) =>
  self.currentTargetDistance = currentTargetDistance
  return
do
  jm_fn_22 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(UnitWaypointBehavior, 'setCurrentTargetDistance', 1, jm_fn_22)
UnitWaypointBehavior.getCurrentTargetDistance = =>
  return self.currentTargetDistance
java_overload(UnitWaypointBehavior, 'getCurrentTargetDistance', 0)
UnitWaypointBehavior.getCompleteTimeDelayHelper = =>
  return self.completeTimeDelayHelper
java_overload(UnitWaypointBehavior, 'getCompleteTimeDelayHelper', 0)
UnitWaypointBehavior.getCurrentGeographicMapCellHistory = =>
  return self.currentGeographicMapCellHistoryP
java_overload(UnitWaypointBehavior, 'getCurrentGeographicMapCellHistory', 0)
UnitWaypointBehavior.setTrackingWaypoint = (trackingWaypoint) =>
  self.trackingWaypoint = trackingWaypoint
  return
do
  jm_fn_23 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(UnitWaypointBehavior, 'setTrackingWaypoint', 1, jm_fn_23)
return UnitWaypointBehavior

