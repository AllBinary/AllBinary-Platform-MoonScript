-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2022 AllBinary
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
Waypoint2SelectedLogHelper = {}
package.loaded['org.allbinary.game.layer.waypoint.Waypoint2SelectedLogHelper'] = Waypoint2SelectedLogHelper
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
PathFindingLayerInterface = java_lazy('org.allbinary.game.layer.PathFindingLayerInterface')
WaypointBehaviorBase = java_lazy('org.allbinary.game.layer.WaypointBehaviorBase')
CollidableDestroyableDamageableLayer = java_lazy('org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
PositionStrings = java_lazy('org.allbinary.math.PositionStrings')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
Waypoint2LogHelper = require('org.allbinary.game.layer.waypoint.Waypoint2LogHelper')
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
Waypoint2SelectedLogHelper.__index = Waypoint2SelectedLogHelper
Waypoint2SelectedLogHelper.className = 'Waypoint2SelectedLogHelper'
Waypoint2SelectedLogHelper.javaClassName = 'org.allbinary.game.layer.waypoint.Waypoint2SelectedLogHelper'
setmetatable(Waypoint2SelectedLogHelper, {__index: Waypoint2LogHelper})
Waypoint2SelectedLogHelper._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonSeps = CommonSeps.getInstance()
  self.positionStrings = PositionStrings.getInstance()
  self.stringUtil = StringUtil.getInstance()
  self.ENEMY_POSSIBLE_TARGET = ' Enemy Possible Target: '
  self.CLOSE_RANGE = 'closeRange: '
  self.SENSOR_RANGE = ' sensorRange: '
  self.ONLY_TARGETS = ' Only Targets: '
  self.SHORTER_THAN_CURRENT_TARGET_DISTANCE = ' isShorterThanCurrentTargetDistance: '
  self.CURRENT_TARGET_DESTROYED = ' isCurrentTargetDestroyed: '
  self.CURRENT_TARGET_NOT_AVAILABLE = ' isCurrentTargetNotAvailable: '
  self.PROCESS_POSSIBLE_TARGET = 'selected: processPossibleTarget1'
  return
Waypoint2SelectedLogHelper._jinit = (self) ->
  java_super_init(Waypoint2LogHelper, self)
  Waypoint2SelectedLogHelper._init_fields(self)
  return self
Waypoint2SelectedLogHelper.new = ->
  return Waypoint2SelectedLogHelper._jinit(setmetatable({}, Waypoint2SelectedLogHelper))
Waypoint2SelectedLogHelper.getInstance = ->
  return Waypoint2SelectedLogHelper.instanceC
Waypoint2SelectedLogHelper.initRange = (associatedAdvancedRTSGameLayer, closeRange, sensorRange) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(associatedAdvancedRTSGameLayer\getName())
  stringBuffer\append(self.CLOSE_RANGE)
  stringBuffer\appendint(closeRange)
  stringBuffer\append(self.SENSOR_RANGE)
  stringBuffer\appendint(sensorRange)
  self.logUtil\putF(tostring(stringBuffer), self, 'selected: initRange')
  return
do
  jm_fn_3 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(Waypoint2SelectedLogHelper, 'initRange', 3, jm_fn_3)
Waypoint2SelectedLogHelper.processPossibleTarget = (associatedAdvancedRTSGameLayer, waypointBehaviorBase, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed) =>
  if waypointBehaviorBase\isWaypointListEmptyOrOnlyTargets() and waypointBehaviorBase\isInSensorRange(layerInterface, anotherTargetDistance)
    stringBuffer = StringMaker.new()
    stringBuffer\append(associatedAdvancedRTSGameLayer\getName())
    stringBuffer\append(self.ONLY_TARGETS)
    stringBuffer\appendboolean(waypointBehaviorBase\isWaypointListEmptyOrOnlyTargets())
    stringBuffer\append(self.SHORTER_THAN_CURRENT_TARGET_DISTANCE)
    stringBuffer\appendboolean(isShorterThanCurrentTargetDistance)
    stringBuffer\append(self.CURRENT_TARGET_DESTROYED)
    stringBuffer\appendboolean(isCurrentTargetDestroyed)
    stringBuffer\append(self.CURRENT_TARGET_NOT_AVAILABLE)
    stringBuffer\appendboolean((rawequal(waypointBehaviorBase\getCurrentTargetLayerInterface(), nil)))
    self.logUtil\putF(tostring(stringBuffer), self, self.PROCESS_POSSIBLE_TARGET)
  return
do
  jm_fn_4 = (java_a1, java_a2, java_a3, java_a4, java_a5, java_a6) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'WaypointBehaviorBase')) and (java_a3 == nil or java_is(java_a3, 'PathFindingLayerInterface')) and type(java_a4) == 'number' and type(java_a5) == 'boolean' and type(java_a6) == 'boolean'
  java_overload(Waypoint2SelectedLogHelper, 'processPossibleTarget', 6, jm_fn_4)
Waypoint2SelectedLogHelper.processSetTarget = (associatedAdvancedRTSGameLayer, waypointBehaviorBase, layerInterface, anotherTargetDistance) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(associatedAdvancedRTSGameLayer\getName())
  stringBuffer\append(self.commonSeps.SPACE)
  stringBuffer\append(waypointBehaviorBase\getCurrentTargetingStateString())
  stringBuffer\append(self.ENEMY_POSSIBLE_TARGET)
  stringBuffer\append(layerInterface\getName())
  stringBuffer\append(' anotherTargetDistance: ')
  stringBuffer\appendint(anotherTargetDistance)
  self.logUtil\putF(tostring(stringBuffer), self, 'selected: processPossibleTarget2')
  return
do
  jm_fn_5 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'WaypointBehaviorBase')) and (java_a3 == nil or java_is(java_a3, 'PathFindingLayerInterface')) and type(java_a4) == 'number'
  java_overload(Waypoint2SelectedLogHelper, 'processSetTarget', 4, jm_fn_5)
Waypoint2SelectedLogHelper.processPossibleTargetCloser = (associatedAdvancedRTSGameLayer, waypointBehaviorBase, layerInterface, anotherTargetDistance) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(associatedAdvancedRTSGameLayer\getName())
  stringBuffer\append(self.commonSeps.SPACE)
  stringBuffer\append(waypointBehaviorBase\getCurrentTargetingStateString())
  stringBuffer\append(self.ENEMY_POSSIBLE_TARGET)
  stringBuffer\append(layerInterface\getName())
  stringBuffer\append(' anotherTargetDistance: ')
  stringBuffer\appendint(anotherTargetDistance)
  self.logUtil\putF(tostring(stringBuffer), self, 'selected: processPossibleTarget3')
  return
do
  jm_fn_6 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'WaypointBehaviorBase')) and (java_a3 == nil or java_is(java_a3, 'PathFindingLayerInterface')) and type(java_a4) == 'number'
  java_overload(Waypoint2SelectedLogHelper, 'processPossibleTargetCloser', 4, jm_fn_6)
Waypoint2SelectedLogHelper.setTarget = (associatedAdvancedRTSGameLayer, waypointBehaviorBase, layerInterface, anotherTargetDistance) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(associatedAdvancedRTSGameLayer\getName())
  stringBuffer\append(self.commonSeps.SPACE)
  stringBuffer\append(waypointBehaviorBase\getName())
  stringBuffer\append(' targeting: ')
  stringBuffer\append(layerInterface\getName())
  stringBuffer\append(' at: ')
  stringBuffer\appendint(anotherTargetDistance)
  stringBuffer\append(' instead of: ')
  stringBuffer\append(waypointBehaviorBase\getCurrentTargetingStateString())
  self.logUtil\putF(tostring(stringBuffer), self, 'selected: setTarget')
  return
do
  jm_fn_7 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'WaypointBehaviorBase')) and (java_a3 == nil or java_is(java_a3, 'PathFindingLayerInterface')) and type(java_a4) == 'number'
  java_overload(Waypoint2SelectedLogHelper, 'setTarget', 4, jm_fn_7)
Waypoint2SelectedLogHelper.setTargetPath = (associatedAdvancedRTSGameLayer) =>
  self.logUtil\putF('Target Destroyed', self, 'selected: setTargetPath')
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface'))
  java_overload(Waypoint2SelectedLogHelper, 'setTargetPath', 1, jm_fn_8)
Waypoint2SelectedLogHelper.setTargetPathIgnoreNewPath = (associatedAdvancedRTSGameLayer, waypointBehaviorBase) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(associatedAdvancedRTSGameLayer\getName())
  stringBuffer\append(' Set Path To Target: ')
  stringBuffer\append(waypointBehaviorBase\getCurrentTargetLayerInterface()\getName())
  stringBuffer\append(self.commonSeps.SPACE)
  stringBuffer\append(self.stringUtil\toString(waypointBehaviorBase\getCurrentTargetLayerInterface()))
  self.logUtil\putF(tostring(stringBuffer), self, 'selected: setTargetPath')
  return
do
  jm_fn_9 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'WaypointBehaviorBase'))
  java_overload(Waypoint2SelectedLogHelper, 'setTargetPathIgnoreNewPath', 2, jm_fn_9)
Waypoint2SelectedLogHelper.processWaypoint = (associatedAdvancedRTSGameLayer, waypointBehaviorBase, targetLayer, size) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(associatedAdvancedRTSGameLayer\getName())
  stringBuffer\append(' Size: ')
  stringBuffer\appendint(size)
  stringBuffer\append(' Waypoint: ')
  stringBuffer\append(targetLayer\getName())
  stringBuffer\append(' Target: ')
  stringBuffer\append(self.stringUtil\toString(waypointBehaviorBase\getCurrentTargetLayerInterface()))
  stringBuffer\append(' isTrackingWaypoint: ')
  stringBuffer\appendboolean(waypointBehaviorBase\isTrackingWaypoint())
  stringBuffer\append(' WaypointOverridesAttacking: ')
  stringBuffer\appendboolean(waypointBehaviorBase\isWaypointOverridesAttacking())
  self.logUtil\putF(tostring(stringBuffer), self, 'selected: processWaypoint')
  return
do
  jm_fn_10 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'WaypointBehaviorBase')) and (java_a3 == nil or java_is(java_a3, 'PathFindingLayerInterface')) and type(java_a4) == 'number'
  java_overload(Waypoint2SelectedLogHelper, 'processWaypoint', 4, jm_fn_10)
Waypoint2SelectedLogHelper.processWaypointTracked = (associatedAdvancedRTSGameLayer, waypointBehaviorBase) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(associatedAdvancedRTSGameLayer\getName())
  stringBuffer\append(' currentPathGeographicMapCellPosition: ')
  stringBuffer\append(self.stringUtil\toString(waypointBehaviorBase\getCurrentPathGeographicMapCellPosition()))
  stringBuffer\append(' nextUnvisitedPathGeographicMapCellPosition: ')
  stringBuffer\append(self.stringUtil\toString(waypointBehaviorBase\getNextUnvisitedPathGeographicMapCellPosition()))
  stringBuffer\append(' Tracked: ')
  stringBuffer\append(self.stringUtil\toString(waypointBehaviorBase\getCurrentGeographicMapCellHistory()\getTracked()))
  self.logUtil\putF(tostring(stringBuffer), self, 'selected: processWaypoint')
  return
do
  jm_fn_11 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'WaypointBehaviorBase'))
  java_overload(Waypoint2SelectedLogHelper, 'processWaypointTracked', 2, jm_fn_11)
Waypoint2SelectedLogHelper.processWaypointTrackedVisit = (associatedAdvancedRTSGameLayer, geographicMapCellPosition) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(associatedAdvancedRTSGameLayer\getName())
  stringBuffer\append(' Visited: ')
  stringBuffer\append(self.stringUtil\toString(geographicMapCellPosition))
  self.logUtil\putF(tostring(stringBuffer), self, 'selected: processWaypoint')
  return
do
  jm_fn_12 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'GeographicMapCellPosition'))
  java_overload(Waypoint2SelectedLogHelper, 'processWaypointTrackedVisit', 2, jm_fn_12)
Waypoint2SelectedLogHelper.processWaypointTrackedWithoutProgress = (associatedAdvancedRTSGameLayer, reason) =>
  self.logUtil\putF(tostring(StringMaker.new()\append(associatedAdvancedRTSGameLayer\getName())\append(reason)), self, 'turnTo')
  return
do
  jm_fn_13 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and (java_a2 == nil or type(java_a2) == 'string')
  java_overload(Waypoint2SelectedLogHelper, 'processWaypointTrackedWithoutProgress', 2, jm_fn_13)
Waypoint2SelectedLogHelper.wander = (associatedAdvancedRTSGameLayer) =>
  self.logUtil\putF(associatedAdvancedRTSGameLayer\getName(), self, 'wander')
  return
do
  jm_fn_14 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface'))
  java_overload(Waypoint2SelectedLogHelper, 'wander', 1, jm_fn_14)
Waypoint2SelectedLogHelper.targetDestroyed = (associatedAdvancedRTSGameLayer) =>
  self.logUtil\putF(tostring(StringMaker.new()\append(associatedAdvancedRTSGameLayer\getName())\append(' Target Destroyed')), self, 'selected: processTargeting')
  return
do
  jm_fn_15 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface'))
  java_overload(Waypoint2SelectedLogHelper, 'targetDestroyed', 1, jm_fn_15)
Waypoint2SelectedLogHelper.processTargeting = (associatedAdvancedRTSGameLayer, dx, dy) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(associatedAdvancedRTSGameLayer\getName())
  stringBuffer\append(self.commonSeps.SPACE)
  stringBuffer\append(self.positionStrings.DX_LABEL)
  stringBuffer\appendint(dx)
  stringBuffer\append(self.commonSeps.SPACE)
  stringBuffer\append(self.positionStrings.DY_LABEL)
  stringBuffer\appendint(dy)
  self.logUtil\putF(tostring(stringBuffer), self, 'selected: processTargeting')
  return
do
  jm_fn_16 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(Waypoint2SelectedLogHelper, 'processTargeting', 3, jm_fn_16)
Waypoint2SelectedLogHelper.processTargetingNonWayPoint = (associatedAdvancedRTSGameLayer, dx, dy) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(associatedAdvancedRTSGameLayer\getName())
  stringBuffer\append(' Targeting Non Waypoint ')
  stringBuffer\append(self.positionStrings.DX_LABEL)
  stringBuffer\appendint(dx)
  stringBuffer\append(self.commonSeps.SPACE)
  stringBuffer\append(self.positionStrings.DY_LABEL)
  stringBuffer\appendint(dy)
  self.logUtil\putF(tostring(stringBuffer), self, 'selected: processTargeting')
  return
do
  jm_fn_17 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(Waypoint2SelectedLogHelper, 'processTargetingNonWayPoint', 3, jm_fn_17)
Waypoint2SelectedLogHelper.removeWaypoint = (associatedAdvancedRTSGameLayer, unitWaypointBehavior2, waypointLayer, reason) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(associatedAdvancedRTSGameLayer\getName())
  stringBuffer\append(self.commonSeps.SPACE)
  stringBuffer\append(unitWaypointBehavior2\getName())
  stringBuffer\append(' remove: ')
  stringBuffer\append(waypointLayer\getName())
  stringBuffer\append(' because: ')
  stringBuffer\append(reason)
  self.logUtil\putF(tostring(stringBuffer), self, 'selected: removeWaypoint')
  return
do
  jm_fn_18 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'WaypointBehaviorBase')) and (java_a3 == nil or java_is(java_a3, 'PathFindingLayerInterface')) and (java_a4 == nil or type(java_a4) == 'string')
  java_overload(Waypoint2SelectedLogHelper, 'removeWaypoint', 4, jm_fn_18)
Waypoint2SelectedLogHelper.removeWaypointList = (associatedAdvancedRTSGameLayer, unitWaypointBehavior2, list) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(associatedAdvancedRTSGameLayer\getName())
  stringBuffer\append(self.commonSeps.SPACE)
  stringBuffer\append(unitWaypointBehavior2\getName())
  stringBuffer\append(' Waypoints: ')
  stringBuffer\append(self.stringUtil\toString(list))
  self.logUtil\putF(tostring(stringBuffer), self, 'selected: removeWaypoint')
  return
do
  jm_fn_19 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'WaypointBehaviorBase')) and (java_a3 == nil or java_is(java_a3, 'BasicArrayList'))
  java_overload(Waypoint2SelectedLogHelper, 'removeWaypointList', 3, jm_fn_19)
Waypoint2SelectedLogHelper.removeWaypointClear = (associatedAdvancedRTSGameLayer) =>
  self.logUtil\putF(tostring(StringMaker.new()\append(associatedAdvancedRTSGameLayer\getName())\append(' Clearing removed waypoint')), self, 'selected: removeWaypoint')
  return
do
  jm_fn_20 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface'))
  java_overload(Waypoint2SelectedLogHelper, 'removeWaypointClear', 1, jm_fn_20)
Waypoint2SelectedLogHelper.clearTarget = (associatedAdvancedRTSGameLayer) =>
  self.logUtil\putF(tostring(StringMaker.new()\append(associatedAdvancedRTSGameLayer\getName())\append(' Cleared Target')), self, 'selected: clearTarget')
  return
do
  jm_fn_21 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface'))
  java_overload(Waypoint2SelectedLogHelper, 'clearTarget', 1, jm_fn_21)
Waypoint2SelectedLogHelper.addWaypointFromUser = (associatedAdvancedRTSGameLayer, advancedRTSGameLayer) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(associatedAdvancedRTSGameLayer\getName())
  stringBuffer\append(' Adding Waypoint to Selected: ')
  stringBuffer\append(advancedRTSGameLayer\getName())
  if not rawequal(advancedRTSGameLayer\getParentLayer(), nil)
    stringBuffer\append(' With Parent: ')
    stringBuffer\append(advancedRTSGameLayer\getParentLayer()\getName())
  self.logUtil\putF(tostring(stringBuffer), self, 'selected: onWaypointEvent')
  return
do
  jm_fn_22 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'PathFindingLayerInterface'))
  java_overload(Waypoint2SelectedLogHelper, 'addWaypointFromUser', 2, jm_fn_22)
Waypoint2SelectedLogHelper.targetMovedSoRetarget = (associatedAdvancedRTSGameLayer) =>
  self.logUtil\putF(tostring(StringMaker.new()\append(associatedAdvancedRTSGameLayer\getName())\append(' - target moved so retargeting')), self, 'turnTo')
  return
do
  jm_fn_23 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface'))
  java_overload(Waypoint2SelectedLogHelper, 'targetMovedSoRetarget', 1, jm_fn_23)
Waypoint2SelectedLogHelper.instanceC = Waypoint2SelectedLogHelper.new()
return Waypoint2SelectedLogHelper

