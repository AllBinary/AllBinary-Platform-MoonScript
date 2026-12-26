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
UnitWaypointBehavior.__index = UnitWaypointBehavior
UnitWaypointBehavior.className = 'UnitWaypointBehavior'
UnitWaypointBehavior.javaClassName = 'org.allbinary.game.layer.unit.UnitWaypointBehavior'
setmetatable(UnitWaypointBehavior, {__index: WaypointBehaviorBase})
UnitWaypointBehavior.java_implements = ' WaypointEventListenerInterface '
UnitWaypointBehavior.java_interfaces = ->
  return {WaypointEventListenerInterface}
UnitWaypointBehavior._init_fields = =>
  self.commonSeps = CommonSeps.getInstance()
  self.unitWaypointStrings_pUnitWaypointBehavior = UnitWaypointStrings.getInstance()
  self.longWeaponRange_pUnitWaypointBehavior = 0
  self.sensorAction_pUnitWaypointBehavior = SensorActionFactory.getInstance().ATTACK
  if self.completeTimeDelayHelper_pUnitWaypointBehavior == nil
    self.completeTimeDelayHelper_pUnitWaypointBehavior = nil
  if self.currentGeographicMapCellHistoryP == nil
    self.currentGeographicMapCellHistoryP = nil
  self.lastPathGeographicMapCellPosition_pUnitWaypointBehavior = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  self.currentPathGeographicMapCellPosition_pUnitWaypointBehavior = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  if self.FAKE_WAYPOINT_LAYER_pUnitWaypointBehavior == nil
    self.FAKE_WAYPOINT_LAYER_pUnitWaypointBehavior = nil
  if self.targetList == nil
    self.targetList = nil
  if self.possibleTargetList_pUnitWaypointBehavior == nil
    self.possibleTargetList_pUnitWaypointBehavior = nil
  if self.associatedAdvancedRTSGameLayer == nil
    self.associatedAdvancedRTSGameLayer = nil
  self.moving_pUnitWaypointBehavior = false
  self.movingFromStopped_pUnitWaypointBehavior = false
  self.waypointPathsListP = BasicArrayListUtil.getInstance()\getImmutableInstance()
  self.currentTargetDistance_pUnitWaypointBehavior = require('java.lang.Integer').MAX_VALUE
  self.currentTargetLayerInterfaceP = CollidableDestroyableDamageableLayer.getNullInstance()
  if self.trackingWaypoint_pUnitWaypointBehavior == nil
    self.trackingWaypoint_pUnitWaypointBehavior = false
  self.repeatedToLong_pUnitWaypointBehavior = TimeDelayHelper.new(22000)
  return
UnitWaypointBehavior._jinit = (self, associatedAdvancedRTSGameLayer, fakeWaypoint) ->
  java_super_init(WaypointBehaviorBase, self)
  UnitWaypointBehavior._init_fields(self)
  self.associatedAdvancedRTSGameLayer = associatedAdvancedRTSGameLayer
  self.completeTimeDelayHelper_pUnitWaypointBehavior = TimeDelayHelper.new(30000)
  self.targetList = BasicArrayListD.new()
  self.possibleTargetList_pUnitWaypointBehavior = BasicArrayListD.new()
  self\setWaypointPathsList(BasicArrayListUtil.getInstance()\getImmutableInstance())
  self.currentGeographicMapCellHistoryP = GeographicMapCellHistory.new()
  self.FAKE_WAYPOINT_LAYER_pUnitWaypointBehavior = fakeWaypoint
  return self
UnitWaypointBehavior.new = (...) ->
  self = setmetatable({}, UnitWaypointBehavior)
  UnitWaypointBehavior._jinit(self, ...)
  return self
UnitWaypointBehavior.initRange = (weaponRange) =>
  self.longWeaponRange_pUnitWaypointBehavior = java_idiv(weaponRange, 2)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(UnitWaypointBehavior, 'initRange', 1, jm_fn_4, 'INT:')
UnitWaypointBehavior.onEvent = (eventObject) =>
  ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryEventObject'))
  java_overload(UnitWaypointBehavior, 'onEvent', 1, jm_fn_5, 'ClassOrInterfaceType:AllBinaryEventObject')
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
  java_overload(UnitWaypointBehavior, 'onWaypointEvent', 1, jm_fn_6, 'ClassOrInterfaceType:RTSLayerEvent')
UnitWaypointBehavior.addWaypointFromUser = (advancedRTSGameLayer) =>
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AdvancedRTSGameLayer'))
  java_overload(UnitWaypointBehavior, 'addWaypointFromUser', 1, jm_fn_7, 'ClassOrInterfaceType:AdvancedRTSGameLayer')
UnitWaypointBehavior.addWaypointFromBuilding = (advancedRTSGameLayer) =>
  if rawequal(advancedRTSGameLayer, PrimaryWaypointHelper.getInstance()\getWaypointLayer()) or rawequal(advancedRTSGameLayer\getParentLayer(), self.associatedAdvancedRTSGameLayer\getParentLayer())
    if not (self.targetList\contains(advancedRTSGameLayer))
      self.associatedAdvancedRTSGameLayer.waypointLogHelperP\addWaypointFromBuilding(self.associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
      if advancedRTSGameLayer\isDestroyed()
        error(require('java.lang.Exception').new('Trying to add a dead: ' .. require('allbinary_java').to_string(advancedRTSGameLayer)), 0)
      self.targetList\add(advancedRTSGameLayer)
      self.associatedAdvancedRTSGameLayer.waypointLogHelperP\addWaypointFromBuildingList(self.associatedAdvancedRTSGameLayer, advancedRTSGameLayer, self.targetList)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AdvancedRTSGameLayer'))
  java_overload(UnitWaypointBehavior, 'addWaypointFromBuilding', 1, jm_fn_8, 'ClassOrInterfaceType:AdvancedRTSGameLayer')
UnitWaypointBehavior.isWaypointListEmptyOrOnlyTargets = =>
  return false
java_overload(UnitWaypointBehavior, 'isWaypointListEmptyOrOnlyTargets', 0, nil, '')
UnitWaypointBehavior.insertWaypoint = (index, rtsLayer) =>
  if self\canInsertWaypoint(index, rtsLayer)
    self.associatedAdvancedRTSGameLayer.waypointLogHelperP\insertWaypoint(self.associatedAdvancedRTSGameLayer, index, rtsLayer, self\getName())
    if rtsLayer\isDestroyed()
      error(require('java.lang.Exception').new('Trying to add a dead: ' .. require('allbinary_java').to_string(rtsLayer)), 0)
    self.targetList\addAt(index, rtsLayer)
    self.associatedAdvancedRTSGameLayer.waypointLogHelperP\insertWaypointList(self.associatedAdvancedRTSGameLayer, index, rtsLayer, self\getName(), self.targetList)
    return true
  return false
do
  jm_fn_9 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or java_is(java_a2, 'CollidableDestroyableDamageableLayer'))
  java_overload(UnitWaypointBehavior, 'insertWaypoint', 2, jm_fn_9, 'INT:,ClassOrInterfaceType:CollidableDestroyableDamageableLayer')
UnitWaypointBehavior.move = =>
  if self\isMoving()
    self\setMovingFromStopped(false)
  else
    self\setMovingFromStopped(true)
  self\setMoving(false)
  return
java_overload(UnitWaypointBehavior, 'move', 0, nil, '')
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
  java_overload(UnitWaypointBehavior, 'setRandomGeographicMapCellHistory', 1, jm_fn_10, 'ClassOrInterfaceType:BasicArrayList')
UnitWaypointBehavior.setGeographicMapCellHistoryPath = (geographicMapCellPositionBasicArrayList) =>
  self.lastPathGeographicMapCellPosition_pUnitWaypointBehavior = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  if self.associatedAdvancedRTSGameLayer.showMoreCaptionStates
    self.associatedAdvancedRTSGameLayer\getCaptionAnimationHelper()\update(self.unitWaypointStrings_pUnitWaypointBehavior.PATHING, BasicColorFactory.getInstance().GREEN)
  self.currentGeographicMapCellHistoryP\init()
  self.associatedAdvancedRTSGameLayer\init(self.currentGeographicMapCellHistoryP, geographicMapCellPositionBasicArrayList)
  self\setTrackingWaypoint(true)
  self\getCompleteTimeDelayHelper()\setStartTimeTNT()
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList'))
  java_overload(UnitWaypointBehavior, 'setGeographicMapCellHistoryPath', 1, jm_fn_11, 'ClassOrInterfaceType:BasicArrayList')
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
  java_overload(UnitWaypointBehavior, 'canInsertWaypoint', 2, jm_fn_12, 'INT:,ClassOrInterfaceType:CollidableDestroyableDamageableLayer')
UnitWaypointBehavior.addBuildingChase = (allbinaryLayer, cellPosition) =>
  return
do
  jm_fn_13 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayer')) and (java_a2 == nil or java_is(java_a2, 'GeographicMapCellPosition'))
  java_overload(UnitWaypointBehavior, 'addBuildingChase', 2, jm_fn_13, 'ClassOrInterfaceType:AllBinaryLayer,ClassOrInterfaceType:GeographicMapCellPosition')
UnitWaypointBehavior.moveAwayFromBuilding = (buildingLayer) =>
  geographicMapCellPosition = self.associatedAdvancedRTSGameLayer\getCurrentGeographicMapCellPosition()
  list = buildingLayer.geographicMapCellPositionAreaBase\getOccupyingGeographicMapCellPositionList()
  if list\contains(geographicMapCellPosition)
    if self\insertWaypoint(0, self.FAKE_WAYPOINT_LAYER_pUnitWaypointBehavior)
      self.associatedAdvancedRTSGameLayer.waypointLogHelperP\moveAwayFromBuilding(self.associatedAdvancedRTSGameLayer)
      self\setCurrentTargetLayerInterface(self.FAKE_WAYPOINT_LAYER_pUnitWaypointBehavior)
      pathsList = buildingLayer\getMoveOutOfBuildAreaPath(geographicMapCellPosition)
      self.associatedAdvancedRTSGameLayer\setClosestGeographicMapCellHistory(pathsList)
  return
do
  jm_fn_14 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BuildingLayer'))
  java_overload(UnitWaypointBehavior, 'moveAwayFromBuilding', 1, jm_fn_14, 'ClassOrInterfaceType:BuildingLayer')
UnitWaypointBehavior.needToMove = =>
  self.associatedAdvancedRTSGameLayer.waypointLogHelperP\needToMove(self.associatedAdvancedRTSGameLayer, self)
  if self\isTrackingWaypoint() or rawequal(self.sensorAction_pUnitWaypointBehavior, SensorActionFactory.getInstance().EVADE) or ((not rawequal(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance())) and self\getCurrentTargetDistance() >= (((self.longWeaponRange_pUnitWaypointBehavior + self.currentTargetLayerInterfaceP\getHalfHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
    self.repeatedToLong_pUnitWaypointBehavior\setStartTimeTNT()
    return true
  if self.repeatedToLong_pUnitWaypointBehavior\isTimeTNT()
    message = 'Repeating too long: ' .. require('allbinary_java').to_string(self\getMovementLogicAsString())
    ForcedLogUtil.log(message, self.associatedAdvancedRTSGameLayer)
  return false
java_overload(UnitWaypointBehavior, 'needToMove', 0, nil, '')
UnitWaypointBehavior.getMovementLogicAsString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append('isTrackingWaypoint: ')
  stringBuffer\appendboolean(self\isTrackingWaypoint())
  stringBuffer\append(' sensorAction: ')
  stringBuffer\append(self.sensorAction_pUnitWaypointBehavior.name_f)
  stringBuffer\append(' getCurrentTargetLayerInterface: ')
  stringBuffer\append(StringUtil.getInstance()\toString(self.currentTargetLayerInterfaceP))
  if not rawequal(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance())
    stringBuffer\append(' Target Range: ')
    stringBuffer\appendint(self\getCurrentTargetDistance())
    stringBuffer\append(' >= ')
    stringBuffer\appendint((((self.longWeaponRange_pUnitWaypointBehavior + self.currentTargetLayerInterfaceP\getHalfHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  return require('allbinary_java').to_string(stringBuffer)
java_overload(UnitWaypointBehavior, 'getMovementLogicAsString', 0, nil, '')
UnitWaypointBehavior.isMovingFromStopped = =>
  return self.movingFromStopped_pUnitWaypointBehavior
java_overload(UnitWaypointBehavior, 'isMovingFromStopped', 0, nil, '')
UnitWaypointBehavior.setMovingFromStopped = (movingFromStopped) =>
  self.movingFromStopped_pUnitWaypointBehavior = movingFromStopped
  return
do
  jm_fn_15 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(UnitWaypointBehavior, 'setMovingFromStopped', 1, jm_fn_15, 'BOOLEAN:')
UnitWaypointBehavior.setWaypointPathsList = (waypointPathsList) =>
  self.waypointPathsListP = waypointPathsList
  return
do
  jm_fn_16 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList'))
  java_overload(UnitWaypointBehavior, 'setWaypointPathsList', 1, jm_fn_16, 'ClassOrInterfaceType:BasicArrayList')
UnitWaypointBehavior.getWaypointPathsList = =>
  return self.waypointPathsListP
java_overload(UnitWaypointBehavior, 'getWaypointPathsList', 0, nil, '')
UnitWaypointBehavior.isMoving = =>
  return self.moving_pUnitWaypointBehavior
java_overload(UnitWaypointBehavior, 'isMoving', 0, nil, '')
UnitWaypointBehavior.setMoving = (moving) =>
  self.moving_pUnitWaypointBehavior = moving
  return
do
  jm_fn_17 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(UnitWaypointBehavior, 'setMoving', 1, jm_fn_17, 'BOOLEAN:')
UnitWaypointBehavior.isTrackingWaypoint = =>
  return self.trackingWaypoint_pUnitWaypointBehavior
java_overload(UnitWaypointBehavior, 'isTrackingWaypoint', 0, nil, '')
UnitWaypointBehavior.getPossibleTargetList = =>
  return self.possibleTargetList_pUnitWaypointBehavior
java_overload(UnitWaypointBehavior, 'getPossibleTargetList', 0, nil, '')
UnitWaypointBehavior.setLastPathGeographicMapCellPosition = (lastPathGeographicMapCellPosition) =>
  self.lastPathGeographicMapCellPosition_pUnitWaypointBehavior = lastPathGeographicMapCellPosition
  return
do
  jm_fn_18 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GeographicMapCellPosition'))
  java_overload(UnitWaypointBehavior, 'setLastPathGeographicMapCellPosition', 1, jm_fn_18, 'ClassOrInterfaceType:GeographicMapCellPosition')
UnitWaypointBehavior.getLastPathGeographicMapCellPosition = =>
  return self.lastPathGeographicMapCellPosition_pUnitWaypointBehavior
java_overload(UnitWaypointBehavior, 'getLastPathGeographicMapCellPosition', 0, nil, '')
UnitWaypointBehavior.setCurrentPathGeographicMapCellPosition = (currentPathGeographicMapCellPosition) =>
  self.currentPathGeographicMapCellPosition_pUnitWaypointBehavior = currentPathGeographicMapCellPosition
  return
do
  jm_fn_19 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GeographicMapCellPosition'))
  java_overload(UnitWaypointBehavior, 'setCurrentPathGeographicMapCellPosition', 1, jm_fn_19, 'ClassOrInterfaceType:GeographicMapCellPosition')
UnitWaypointBehavior.getCurrentPathGeographicMapCellPosition = =>
  return self.currentPathGeographicMapCellPosition_pUnitWaypointBehavior
java_overload(UnitWaypointBehavior, 'getCurrentPathGeographicMapCellPosition', 0, nil, '')
UnitWaypointBehavior.setSensorAction = (sensorAction) =>
  self.sensorAction_pUnitWaypointBehavior = sensorAction
  return
do
  jm_fn_20 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'SensorAction'))
  java_overload(UnitWaypointBehavior, 'setSensorAction', 1, jm_fn_20, 'ClassOrInterfaceType:SensorAction')
UnitWaypointBehavior.getSensorAction = =>
  return self.sensorAction_pUnitWaypointBehavior
java_overload(UnitWaypointBehavior, 'getSensorAction', 0, nil, '')
UnitWaypointBehavior.setCurrentTargetLayerInterface = (currentTargetLayerInterface) =>
  self.currentTargetLayerInterfaceP = currentTargetLayerInterface
  return
do
  jm_fn_21 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CollidableDestroyableDamageableLayer'))
  java_overload(UnitWaypointBehavior, 'setCurrentTargetLayerInterface', 1, jm_fn_21, 'ClassOrInterfaceType:CollidableDestroyableDamageableLayer')
UnitWaypointBehavior.getCurrentTargetLayerInterface = =>
  return self.currentTargetLayerInterfaceP
java_overload(UnitWaypointBehavior, 'getCurrentTargetLayerInterface', 0, nil, '')
UnitWaypointBehavior.setCurrentTargetDistance = (currentTargetDistance) =>
  self.currentTargetDistance_pUnitWaypointBehavior = currentTargetDistance
  return
do
  jm_fn_22 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(UnitWaypointBehavior, 'setCurrentTargetDistance', 1, jm_fn_22, 'INT:')
UnitWaypointBehavior.getCurrentTargetDistance = =>
  return self.currentTargetDistance_pUnitWaypointBehavior
java_overload(UnitWaypointBehavior, 'getCurrentTargetDistance', 0, nil, '')
UnitWaypointBehavior.getCompleteTimeDelayHelper = =>
  return self.completeTimeDelayHelper_pUnitWaypointBehavior
java_overload(UnitWaypointBehavior, 'getCompleteTimeDelayHelper', 0, nil, '')
UnitWaypointBehavior.getCurrentGeographicMapCellHistory = =>
  return self.currentGeographicMapCellHistoryP
java_overload(UnitWaypointBehavior, 'getCurrentGeographicMapCellHistory', 0, nil, '')
UnitWaypointBehavior.setTrackingWaypoint = (trackingWaypoint) =>
  self.trackingWaypoint_pUnitWaypointBehavior = trackingWaypoint
  return
do
  jm_fn_23 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(UnitWaypointBehavior, 'setTrackingWaypoint', 1, jm_fn_23, 'BOOLEAN:')
return UnitWaypointBehavior

