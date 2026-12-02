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
WaypointSelectedLogHelper = {}
package.loaded['org.allbinary.game.layer.waypoint.WaypointSelectedLogHelper'] = WaypointSelectedLogHelper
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
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
WaypointLogHelper = require('org.allbinary.game.layer.waypoint.WaypointLogHelper')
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
WaypointSelectedLogHelper.__index = WaypointSelectedLogHelper
WaypointSelectedLogHelper.className = 'WaypointSelectedLogHelper'
WaypointSelectedLogHelper.javaClassName = 'org.allbinary.game.layer.waypoint.WaypointSelectedLogHelper'
setmetatable(WaypointSelectedLogHelper, {__index: WaypointLogHelper})
WaypointSelectedLogHelper._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonSeps = CommonSeps.getInstance()
  self.stringUtil = StringUtil.getInstance()
  return
WaypointSelectedLogHelper._jinit = (self) ->
  java_super_init(WaypointLogHelper, self)
  WaypointSelectedLogHelper._init_fields(self)
  return self
WaypointSelectedLogHelper.new = ->
  return WaypointSelectedLogHelper._jinit(setmetatable({}, WaypointSelectedLogHelper))
WaypointSelectedLogHelper.getInstance = ->
  return WaypointSelectedLogHelper.instanceC
WaypointSelectedLogHelper.onWaypointEvent = (associatedAdvancedRTSGameLayer, advancedRTSGameLayer) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(associatedAdvancedRTSGameLayer\getName())
  stringBuffer\append(' onWaypointEvent: ')
  stringBuffer\append(advancedRTSGameLayer\getName())
  if not rawequal(advancedRTSGameLayer\getParentLayer(), nil)
    stringBuffer\append(' With Parent: ')
    stringBuffer\append(advancedRTSGameLayer\getParentLayer()\getName())
  self.logUtil\putF(tostring(stringBuffer), self, 'onWaypointEvent')
  return
do
  jm_fn_3 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'PathFindingLayerInterface'))
  java_overload(WaypointSelectedLogHelper, 'onWaypointEvent', 2, jm_fn_3)
WaypointSelectedLogHelper.addWaypointFromBuilding = (associatedAdvancedRTSGameLayer, advancedRTSGameLayer) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(associatedAdvancedRTSGameLayer\getName())
  stringBuffer\append(' Adding Waypoint: ')
  stringBuffer\append(advancedRTSGameLayer\getName())
  if not rawequal(advancedRTSGameLayer\getParentLayer(), nil)
    stringBuffer\append(' With Parent: ')
    stringBuffer\append(advancedRTSGameLayer\getParentLayer()\getName())
  self.logUtil\putF(tostring(stringBuffer), self, 'selected: onWaypointEvent')
  return
do
  jm_fn_4 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'PathFindingLayerInterface'))
  java_overload(WaypointSelectedLogHelper, 'addWaypointFromBuilding', 2, jm_fn_4)
WaypointSelectedLogHelper.addWaypointFromBuildingList = (associatedAdvancedRTSGameLayer, advancedRTSGameLayer, list) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(associatedAdvancedRTSGameLayer\getName())
  stringBuffer\append(' Waypoints: ')
  stringBuffer\append(self.stringUtil\toString(list))
  self.logUtil\putF(tostring(stringBuffer), self, 'selected: onWaypointEvent')
  return
do
  jm_fn_5 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'PathFindingLayerInterface')) and (java_a3 == nil or java_is(java_a3, 'BasicArrayList'))
  java_overload(WaypointSelectedLogHelper, 'addWaypointFromBuildingList', 3, jm_fn_5)
WaypointSelectedLogHelper.insertWaypoint = (associatedAdvancedRTSGameLayer, index, rtsLayer, waypointName) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(associatedAdvancedRTSGameLayer\getName())
  stringBuffer\append(self.commonSeps.SPACE)
  stringBuffer\append(waypointName)
  stringBuffer\append(' Insert: ')
  stringBuffer\append(rtsLayer\getName())
  stringBuffer\append(' for Waypoint: ')
  self.logUtil\putF(tostring(stringBuffer), self, 'selected: insertWaypoint')
  return
do
  jm_fn_6 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and type(java_a2) == 'number' and (java_a3 == nil or java_is(java_a3, 'CollidableDestroyableDamageableLayer')) and (java_a4 == nil or type(java_a4) == 'string')
  java_overload(WaypointSelectedLogHelper, 'insertWaypoint', 4, jm_fn_6)
WaypointSelectedLogHelper.insertWaypointList = (associatedAdvancedRTSGameLayer, index, rtsLayer, waypointName, list) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(associatedAdvancedRTSGameLayer\getName())
  stringBuffer\append(self.commonSeps.SPACE)
  stringBuffer\append(waypointName)
  stringBuffer\append(' Insert: ')
  stringBuffer\append(rtsLayer\getName())
  stringBuffer\append(' Waypoints: ')
  stringBuffer\append(self.stringUtil\toString(list))
  self.logUtil\putF(tostring(stringBuffer), self, 'selected: insertWaypoint')
  return
do
  jm_fn_7 = (java_a1, java_a2, java_a3, java_a4, java_a5) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and type(java_a2) == 'number' and (java_a3 == nil or java_is(java_a3, 'CollidableDestroyableDamageableLayer')) and (java_a4 == nil or type(java_a4) == 'string') and (java_a5 == nil or java_is(java_a5, 'BasicArrayList'))
  java_overload(WaypointSelectedLogHelper, 'insertWaypointList', 5, jm_fn_7)
WaypointSelectedLogHelper.setRandomGeographicMapCellHistoryList = (associatedAdvancedRTSGameLayer, pathsList) =>
  size = pathsList\size()
  stringBuffer = StringMaker.new()
  stringBuffer\append(associatedAdvancedRTSGameLayer\getName())
  stringBuffer\append(self.commonSeps.SPACE)
  stringBuffer\append(CommonLabels.getInstance().START)
  stringBuffer\appendint(size)
  stringBuffer\append(' -> ')
  stringBuffer\append(self.stringUtil\toString(pathsList))
  self.logUtil\putF(tostring(stringBuffer), self, 'selected: setRandomGeographicMapCellHistory')
  return
do
  jm_fn_8 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'BasicArrayList'))
  java_overload(WaypointSelectedLogHelper, 'setRandomGeographicMapCellHistoryList', 2, jm_fn_8)
WaypointSelectedLogHelper.moveAwayFromBuilding = (associatedAdvancedRTSGameLayer) =>
  self.logUtil\putF(tostring(StringMaker.new()\append(associatedAdvancedRTSGameLayer\getName())\append(' Trying to move away from building')), self, 'selected: moveAwayFromBuilding')
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface'))
  java_overload(WaypointSelectedLogHelper, 'moveAwayFromBuilding', 1, jm_fn_9)
WaypointSelectedLogHelper.needToMove = (associatedAdvancedRTSGameLayer, unitWaypointBehavior) =>
  self.logUtil\putF(tostring(StringMaker.new()\append(associatedAdvancedRTSGameLayer\getName())\append(unitWaypointBehavior\getMovementLogicAsString())), self, 'needToMove')
  return
do
  jm_fn_10 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'WaypointBehaviorBase'))
  java_overload(WaypointSelectedLogHelper, 'needToMove', 2, jm_fn_10)
WaypointSelectedLogHelper.setRandomGeographicMapCellHistory = (associatedAdvancedRTSGameLayer) =>
  self.logUtil\putF(tostring(StringMaker.new()\append(associatedAdvancedRTSGameLayer\getName())\append(' pathsList is null')), self, 'setRandomGeographicMapCellHistory')
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface'))
  java_overload(WaypointSelectedLogHelper, 'setRandomGeographicMapCellHistory', 1, jm_fn_11)
WaypointSelectedLogHelper.setCurrentPathGeographicMapCellPosition = (associatedAdvancedRTSGameLayer, existingCurrentPathGeographicMapCellPosition, currentPathGeographicMapCellPosition) =>
  if rawequal(existingCurrentPathGeographicMapCellPosition, nil)
    self.logUtil\putF(tostring(StringMaker.new()\append(associatedAdvancedRTSGameLayer\getName())\append(' currentPathGeographicMapCellPosition: ')\append(self.stringUtil\toString(currentPathGeographicMapCellPosition))), self, 'setCurrentPathGeographicMapCellPosition')
  return
do
  jm_fn_12 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'GeographicMapCellPosition')) and (java_a3 == nil or java_is(java_a3, 'GeographicMapCellPosition'))
  java_overload(WaypointSelectedLogHelper, 'setCurrentPathGeographicMapCellPosition', 3, jm_fn_12)
WaypointSelectedLogHelper.setNextUnvisitedPathGeographicMapCellPosition = (associatedAdvancedRTSGameLayer, existingNextUnvisitedPathGeographicMapCellPosition, nextUnvisitedPathGeographicMapCellPosition) =>
  if not rawequal(existingNextUnvisitedPathGeographicMapCellPosition, nextUnvisitedPathGeographicMapCellPosition)
    self.logUtil\putF(tostring(StringMaker.new()\append(associatedAdvancedRTSGameLayer\getName())\append(' nextUnvisitedPathGeographicMapCellPosition: ')\append(self.stringUtil\toString(nextUnvisitedPathGeographicMapCellPosition))), self, 'setNextUnvisitedPathGeographicMapCellPosition')
  return
do
  jm_fn_13 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'GeographicMapCellPosition')) and (java_a3 == nil or java_is(java_a3, 'GeographicMapCellPosition'))
  java_overload(WaypointSelectedLogHelper, 'setNextUnvisitedPathGeographicMapCellPosition', 3, jm_fn_13)
WaypointSelectedLogHelper.instanceC = WaypointSelectedLogHelper.new()
return WaypointSelectedLogHelper

