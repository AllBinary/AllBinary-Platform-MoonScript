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
Waypoint2SelectedLogHelper.__index = Waypoint2SelectedLogHelper
Waypoint2SelectedLogHelper.className = 'Waypoint2SelectedLogHelper'
Waypoint2SelectedLogHelper.javaClassName = 'org.allbinary.game.layer.waypoint.Waypoint2SelectedLogHelper'
setmetatable(Waypoint2SelectedLogHelper, {__index: Waypoint2LogHelper})
Waypoint2SelectedLogHelper._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonSeps_pWaypoint2SelectedLogHelper = CommonSeps.getInstance()
  self.positionStrings_pWaypoint2SelectedLogHelper = PositionStrings.getInstance()
  self.stringUtil_pWaypoint2SelectedLogHelper = StringUtil.getInstance()
  self.ENEMY_POSSIBLE_TARGET_pWaypoint2SelectedLogHelper = ' Enemy Possible Target: '
  self.CLOSE_RANGE_pWaypoint2SelectedLogHelper = 'closeRange: '
  self.SENSOR_RANGE_pWaypoint2SelectedLogHelper = ' sensorRange: '
  self.ONLY_TARGETS_pWaypoint2SelectedLogHelper = ' Only Targets: '
  self.SHORTER_THAN_CURRENT_TARGET_DISTANCE_pWaypoint2SelectedLogHelper = ' isShorterThanCurrentTargetDistance: '
  self.CURRENT_TARGET_DESTROYED_pWaypoint2SelectedLogHelper = ' isCurrentTargetDestroyed: '
  self.CURRENT_TARGET_NOT_AVAILABLE_pWaypoint2SelectedLogHelper = ' isCurrentTargetNotAvailable: '
  self.PROCESS_POSSIBLE_TARGET_pWaypoint2SelectedLogHelper = 'selected: processPossibleTarget1'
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
  stringBuffer\append(self.CLOSE_RANGE_pWaypoint2SelectedLogHelper)
  stringBuffer\appendint(closeRange)
  stringBuffer\append(self.SENSOR_RANGE_pWaypoint2SelectedLogHelper)
  stringBuffer\appendint(sensorRange)
  self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'selected: initRange')
  return
do
  jm_fn_3 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(Waypoint2SelectedLogHelper, 'initRange', 3, jm_fn_3, 'ClassOrInterfaceType:PathFindingLayerInterface,INT:,INT:')
Waypoint2SelectedLogHelper.processPossibleTarget = (associatedAdvancedRTSGameLayer, waypointBehaviorBase, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed) =>
  if waypointBehaviorBase\isWaypointListEmptyOrOnlyTargets() and waypointBehaviorBase\isInSensorRange(layerInterface, anotherTargetDistance)
    stringBuffer = StringMaker.new()
    stringBuffer\append(associatedAdvancedRTSGameLayer\getName())
    stringBuffer\append(self.ONLY_TARGETS_pWaypoint2SelectedLogHelper)
    stringBuffer\appendboolean(waypointBehaviorBase\isWaypointListEmptyOrOnlyTargets())
    stringBuffer\append(self.SHORTER_THAN_CURRENT_TARGET_DISTANCE_pWaypoint2SelectedLogHelper)
    stringBuffer\appendboolean(isShorterThanCurrentTargetDistance)
    stringBuffer\append(self.CURRENT_TARGET_DESTROYED_pWaypoint2SelectedLogHelper)
    stringBuffer\appendboolean(isCurrentTargetDestroyed)
    stringBuffer\append(self.CURRENT_TARGET_NOT_AVAILABLE_pWaypoint2SelectedLogHelper)
    stringBuffer\appendboolean((rawequal(waypointBehaviorBase\getCurrentTargetLayerInterface(), nil)))
    self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, self.PROCESS_POSSIBLE_TARGET_pWaypoint2SelectedLogHelper)
  return
do
  jm_fn_4 = (java_a1, java_a2, java_a3, java_a4, java_a5, java_a6) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'WaypointBehaviorBase')) and (java_a3 == nil or java_is(java_a3, 'PathFindingLayerInterface')) and type(java_a4) == 'number' and type(java_a5) == 'boolean' and type(java_a6) == 'boolean'
  java_overload(Waypoint2SelectedLogHelper, 'processPossibleTarget', 6, jm_fn_4, 'ClassOrInterfaceType:PathFindingLayerInterface,ClassOrInterfaceType:WaypointBehaviorBase,ClassOrInterfaceType:PathFindingLayerInterface,INT:,BOOLEAN:,BOOLEAN:')
Waypoint2SelectedLogHelper.processSetTarget = (associatedAdvancedRTSGameLayer, waypointBehaviorBase, layerInterface, anotherTargetDistance) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(associatedAdvancedRTSGameLayer\getName())
  stringBuffer\append(self.commonSeps_pWaypoint2SelectedLogHelper.SPACE)
  stringBuffer\append(waypointBehaviorBase\getCurrentTargetingStateString())
  stringBuffer\append(self.ENEMY_POSSIBLE_TARGET_pWaypoint2SelectedLogHelper)
  stringBuffer\append(layerInterface\getName())
  stringBuffer\append(' anotherTargetDistance: ')
  stringBuffer\appendint(anotherTargetDistance)
  self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'selected: processPossibleTarget2')
  return
do
  jm_fn_5 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'WaypointBehaviorBase')) and (java_a3 == nil or java_is(java_a3, 'PathFindingLayerInterface')) and type(java_a4) == 'number'
  java_overload(Waypoint2SelectedLogHelper, 'processSetTarget', 4, jm_fn_5, 'ClassOrInterfaceType:PathFindingLayerInterface,ClassOrInterfaceType:WaypointBehaviorBase,ClassOrInterfaceType:PathFindingLayerInterface,INT:')
Waypoint2SelectedLogHelper.processPossibleTargetCloser = (associatedAdvancedRTSGameLayer, waypointBehaviorBase, layerInterface, anotherTargetDistance) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(associatedAdvancedRTSGameLayer\getName())
  stringBuffer\append(self.commonSeps_pWaypoint2SelectedLogHelper.SPACE)
  stringBuffer\append(waypointBehaviorBase\getCurrentTargetingStateString())
  stringBuffer\append(self.ENEMY_POSSIBLE_TARGET_pWaypoint2SelectedLogHelper)
  stringBuffer\append(layerInterface\getName())
  stringBuffer\append(' anotherTargetDistance: ')
  stringBuffer\appendint(anotherTargetDistance)
  self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'selected: processPossibleTarget3')
  return
do
  jm_fn_6 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'WaypointBehaviorBase')) and (java_a3 == nil or java_is(java_a3, 'PathFindingLayerInterface')) and type(java_a4) == 'number'
  java_overload(Waypoint2SelectedLogHelper, 'processPossibleTargetCloser', 4, jm_fn_6, 'ClassOrInterfaceType:PathFindingLayerInterface,ClassOrInterfaceType:WaypointBehaviorBase,ClassOrInterfaceType:PathFindingLayerInterface,INT:')
Waypoint2SelectedLogHelper.setTarget = (associatedAdvancedRTSGameLayer, waypointBehaviorBase, layerInterface, anotherTargetDistance) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(associatedAdvancedRTSGameLayer\getName())
  stringBuffer\append(self.commonSeps_pWaypoint2SelectedLogHelper.SPACE)
  stringBuffer\append(waypointBehaviorBase\getName())
  stringBuffer\append(' targeting: ')
  stringBuffer\append(layerInterface\getName())
  stringBuffer\append(' at: ')
  stringBuffer\appendint(anotherTargetDistance)
  stringBuffer\append(' instead of: ')
  stringBuffer\append(waypointBehaviorBase\getCurrentTargetingStateString())
  self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'selected: setTarget')
  return
do
  jm_fn_7 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'WaypointBehaviorBase')) and (java_a3 == nil or java_is(java_a3, 'PathFindingLayerInterface')) and type(java_a4) == 'number'
  java_overload(Waypoint2SelectedLogHelper, 'setTarget', 4, jm_fn_7, 'ClassOrInterfaceType:PathFindingLayerInterface,ClassOrInterfaceType:WaypointBehaviorBase,ClassOrInterfaceType:PathFindingLayerInterface,INT:')
Waypoint2SelectedLogHelper.setTargetPath = (associatedAdvancedRTSGameLayer) =>
  self.logUtil\putF('Target Destroyed', self, 'selected: setTargetPath')
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface'))
  java_overload(Waypoint2SelectedLogHelper, 'setTargetPath', 1, jm_fn_8, 'ClassOrInterfaceType:PathFindingLayerInterface')
Waypoint2SelectedLogHelper.setTargetPathIgnoreNewPath = (associatedAdvancedRTSGameLayer, waypointBehaviorBase) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(associatedAdvancedRTSGameLayer\getName())
  stringBuffer\append(' Set Path To Target: ')
  stringBuffer\append(waypointBehaviorBase\getCurrentTargetLayerInterface()\getName())
  stringBuffer\append(self.commonSeps_pWaypoint2SelectedLogHelper.SPACE)
  stringBuffer\append(self.stringUtil_pWaypoint2SelectedLogHelper\toString(waypointBehaviorBase\getCurrentTargetLayerInterface()))
  self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'selected: setTargetPath')
  return
do
  jm_fn_9 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'WaypointBehaviorBase'))
  java_overload(Waypoint2SelectedLogHelper, 'setTargetPathIgnoreNewPath', 2, jm_fn_9, 'ClassOrInterfaceType:PathFindingLayerInterface,ClassOrInterfaceType:WaypointBehaviorBase')
Waypoint2SelectedLogHelper.processWaypoint = (associatedAdvancedRTSGameLayer, waypointBehaviorBase, targetLayer, size) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(associatedAdvancedRTSGameLayer\getName())
  stringBuffer\append(' Size: ')
  stringBuffer\appendint(size)
  stringBuffer\append(' Waypoint: ')
  stringBuffer\append(targetLayer\getName())
  stringBuffer\append(' Target: ')
  stringBuffer\append(self.stringUtil_pWaypoint2SelectedLogHelper\toString(waypointBehaviorBase\getCurrentTargetLayerInterface()))
  stringBuffer\append(' isTrackingWaypoint: ')
  stringBuffer\appendboolean(waypointBehaviorBase\isTrackingWaypoint())
  stringBuffer\append(' WaypointOverridesAttacking: ')
  stringBuffer\appendboolean(waypointBehaviorBase\isWaypointOverridesAttacking())
  self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'selected: processWaypoint')
  return
do
  jm_fn_10 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'WaypointBehaviorBase')) and (java_a3 == nil or java_is(java_a3, 'PathFindingLayerInterface')) and type(java_a4) == 'number'
  java_overload(Waypoint2SelectedLogHelper, 'processWaypoint', 4, jm_fn_10, 'ClassOrInterfaceType:PathFindingLayerInterface,ClassOrInterfaceType:WaypointBehaviorBase,ClassOrInterfaceType:PathFindingLayerInterface,INT:')
Waypoint2SelectedLogHelper.processWaypointTracked = (associatedAdvancedRTSGameLayer, waypointBehaviorBase) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(associatedAdvancedRTSGameLayer\getName())
  stringBuffer\append(' currentPathGeographicMapCellPosition: ')
  stringBuffer\append(self.stringUtil_pWaypoint2SelectedLogHelper\toString(waypointBehaviorBase\getCurrentPathGeographicMapCellPosition()))
  stringBuffer\append(' nextUnvisitedPathGeographicMapCellPosition: ')
  stringBuffer\append(self.stringUtil_pWaypoint2SelectedLogHelper\toString(waypointBehaviorBase\getNextUnvisitedPathGeographicMapCellPosition()))
  stringBuffer\append(' Tracked: ')
  stringBuffer\append(self.stringUtil_pWaypoint2SelectedLogHelper\toString(waypointBehaviorBase\getCurrentGeographicMapCellHistory()\getTracked()))
  self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'selected: processWaypoint')
  return
do
  jm_fn_11 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'WaypointBehaviorBase'))
  java_overload(Waypoint2SelectedLogHelper, 'processWaypointTracked', 2, jm_fn_11, 'ClassOrInterfaceType:PathFindingLayerInterface,ClassOrInterfaceType:WaypointBehaviorBase')
Waypoint2SelectedLogHelper.processWaypointTrackedVisit = (associatedAdvancedRTSGameLayer, geographicMapCellPosition) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(associatedAdvancedRTSGameLayer\getName())
  stringBuffer\append(' Visited: ')
  stringBuffer\append(self.stringUtil_pWaypoint2SelectedLogHelper\toString(geographicMapCellPosition))
  self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'selected: processWaypoint')
  return
do
  jm_fn_12 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'GeographicMapCellPosition'))
  java_overload(Waypoint2SelectedLogHelper, 'processWaypointTrackedVisit', 2, jm_fn_12, 'ClassOrInterfaceType:PathFindingLayerInterface,ClassOrInterfaceType:GeographicMapCellPosition')
Waypoint2SelectedLogHelper.processWaypointTrackedWithoutProgress = (associatedAdvancedRTSGameLayer, reason) =>
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(associatedAdvancedRTSGameLayer\getName())\append(reason)), self, 'turnTo')
  return
do
  jm_fn_13 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and (java_a2 == nil or type(java_a2) == 'string')
  java_overload(Waypoint2SelectedLogHelper, 'processWaypointTrackedWithoutProgress', 2, jm_fn_13, 'ClassOrInterfaceType:PathFindingLayerInterface,ClassOrInterfaceType:String')
Waypoint2SelectedLogHelper.wander = (associatedAdvancedRTSGameLayer) =>
  self.logUtil\putF(associatedAdvancedRTSGameLayer\getName(), self, 'wander')
  return
do
  jm_fn_14 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface'))
  java_overload(Waypoint2SelectedLogHelper, 'wander', 1, jm_fn_14, 'ClassOrInterfaceType:PathFindingLayerInterface')
Waypoint2SelectedLogHelper.targetDestroyed = (associatedAdvancedRTSGameLayer) =>
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(associatedAdvancedRTSGameLayer\getName())\append(' Target Destroyed')), self, 'selected: processTargeting')
  return
do
  jm_fn_15 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface'))
  java_overload(Waypoint2SelectedLogHelper, 'targetDestroyed', 1, jm_fn_15, 'ClassOrInterfaceType:PathFindingLayerInterface')
Waypoint2SelectedLogHelper.processTargeting = (associatedAdvancedRTSGameLayer, dx, dy) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(associatedAdvancedRTSGameLayer\getName())
  stringBuffer\append(self.commonSeps_pWaypoint2SelectedLogHelper.SPACE)
  stringBuffer\append(self.positionStrings_pWaypoint2SelectedLogHelper.DX_LABEL)
  stringBuffer\appendint(dx)
  stringBuffer\append(self.commonSeps_pWaypoint2SelectedLogHelper.SPACE)
  stringBuffer\append(self.positionStrings_pWaypoint2SelectedLogHelper.DY_LABEL)
  stringBuffer\appendint(dy)
  self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'selected: processTargeting')
  return
do
  jm_fn_16 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(Waypoint2SelectedLogHelper, 'processTargeting', 3, jm_fn_16, 'ClassOrInterfaceType:PathFindingLayerInterface,INT:,INT:')
Waypoint2SelectedLogHelper.processTargetingNonWayPoint = (associatedAdvancedRTSGameLayer, dx, dy) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(associatedAdvancedRTSGameLayer\getName())
  stringBuffer\append(' Targeting Non Waypoint ')
  stringBuffer\append(self.positionStrings_pWaypoint2SelectedLogHelper.DX_LABEL)
  stringBuffer\appendint(dx)
  stringBuffer\append(self.commonSeps_pWaypoint2SelectedLogHelper.SPACE)
  stringBuffer\append(self.positionStrings_pWaypoint2SelectedLogHelper.DY_LABEL)
  stringBuffer\appendint(dy)
  self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'selected: processTargeting')
  return
do
  jm_fn_17 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(Waypoint2SelectedLogHelper, 'processTargetingNonWayPoint', 3, jm_fn_17, 'ClassOrInterfaceType:PathFindingLayerInterface,INT:,INT:')
Waypoint2SelectedLogHelper.removeWaypoint = (associatedAdvancedRTSGameLayer, unitWaypointBehavior2, waypointLayer, reason) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(associatedAdvancedRTSGameLayer\getName())
  stringBuffer\append(self.commonSeps_pWaypoint2SelectedLogHelper.SPACE)
  stringBuffer\append(unitWaypointBehavior2\getName())
  stringBuffer\append(' remove: ')
  stringBuffer\append(waypointLayer\getName())
  stringBuffer\append(' because: ')
  stringBuffer\append(reason)
  self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'selected: removeWaypoint')
  return
do
  jm_fn_18 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'WaypointBehaviorBase')) and (java_a3 == nil or java_is(java_a3, 'PathFindingLayerInterface')) and (java_a4 == nil or type(java_a4) == 'string')
  java_overload(Waypoint2SelectedLogHelper, 'removeWaypoint', 4, jm_fn_18, 'ClassOrInterfaceType:PathFindingLayerInterface,ClassOrInterfaceType:WaypointBehaviorBase,ClassOrInterfaceType:PathFindingLayerInterface,ClassOrInterfaceType:String')
Waypoint2SelectedLogHelper.removeWaypointList = (associatedAdvancedRTSGameLayer, unitWaypointBehavior2, list) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(associatedAdvancedRTSGameLayer\getName())
  stringBuffer\append(self.commonSeps_pWaypoint2SelectedLogHelper.SPACE)
  stringBuffer\append(unitWaypointBehavior2\getName())
  stringBuffer\append(' Waypoints: ')
  stringBuffer\append(self.stringUtil_pWaypoint2SelectedLogHelper\toString(list))
  self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'selected: removeWaypoint')
  return
do
  jm_fn_19 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'WaypointBehaviorBase')) and (java_a3 == nil or java_is(java_a3, 'BasicArrayList'))
  java_overload(Waypoint2SelectedLogHelper, 'removeWaypointList', 3, jm_fn_19, 'ClassOrInterfaceType:PathFindingLayerInterface,ClassOrInterfaceType:WaypointBehaviorBase,ClassOrInterfaceType:BasicArrayList')
Waypoint2SelectedLogHelper.removeWaypointClear = (associatedAdvancedRTSGameLayer) =>
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(associatedAdvancedRTSGameLayer\getName())\append(' Clearing removed waypoint')), self, 'selected: removeWaypoint')
  return
do
  jm_fn_20 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface'))
  java_overload(Waypoint2SelectedLogHelper, 'removeWaypointClear', 1, jm_fn_20, 'ClassOrInterfaceType:PathFindingLayerInterface')
Waypoint2SelectedLogHelper.clearTarget = (associatedAdvancedRTSGameLayer) =>
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(associatedAdvancedRTSGameLayer\getName())\append(' Cleared Target')), self, 'selected: clearTarget')
  return
do
  jm_fn_21 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface'))
  java_overload(Waypoint2SelectedLogHelper, 'clearTarget', 1, jm_fn_21, 'ClassOrInterfaceType:PathFindingLayerInterface')
Waypoint2SelectedLogHelper.addWaypointFromUser = (associatedAdvancedRTSGameLayer, advancedRTSGameLayer) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(associatedAdvancedRTSGameLayer\getName())
  stringBuffer\append(' Adding Waypoint to Selected: ')
  stringBuffer\append(advancedRTSGameLayer\getName())
  if not rawequal(advancedRTSGameLayer\getParentLayer(), nil)
    stringBuffer\append(' With Parent: ')
    stringBuffer\append(advancedRTSGameLayer\getParentLayer()\getName())
  self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'selected: onWaypointEvent')
  return
do
  jm_fn_22 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'PathFindingLayerInterface'))
  java_overload(Waypoint2SelectedLogHelper, 'addWaypointFromUser', 2, jm_fn_22, 'ClassOrInterfaceType:PathFindingLayerInterface,ClassOrInterfaceType:PathFindingLayerInterface')
Waypoint2SelectedLogHelper.targetMovedSoRetarget = (associatedAdvancedRTSGameLayer) =>
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(associatedAdvancedRTSGameLayer\getName())\append(' - target moved so retargeting')), self, 'turnTo')
  return
do
  jm_fn_23 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface'))
  java_overload(Waypoint2SelectedLogHelper, 'targetMovedSoRetarget', 1, jm_fn_23, 'ClassOrInterfaceType:PathFindingLayerInterface')
Waypoint2SelectedLogHelper.instanceC = Waypoint2SelectedLogHelper.new()
return Waypoint2SelectedLogHelper

