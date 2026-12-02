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
-- package org.allbinary.game.layer
RTSLayerSelectedLogHelper = {}
package.loaded['org.allbinary.game.layer.RTSLayerSelectedLogHelper'] = RTSLayerSelectedLogHelper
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
AngleInfo = java_lazy('org.allbinary.math.AngleInfo')
NamedAngle = java_lazy('org.allbinary.math.NamedAngle')
PositionStrings = java_lazy('org.allbinary.math.PositionStrings')
GeographicMapCellHistory = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellHistory')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
RTSLayerLogHelper = require('org.allbinary.game.layer.RTSLayerLogHelper')
PathFindingLayerInterface = java_lazy('org.allbinary.game.layer.PathFindingLayerInterface')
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
RTSLayerSelectedLogHelper.__index = RTSLayerSelectedLogHelper
RTSLayerSelectedLogHelper.className = 'RTSLayerSelectedLogHelper'
RTSLayerSelectedLogHelper.javaClassName = 'org.allbinary.game.layer.RTSLayerSelectedLogHelper'
setmetatable(RTSLayerSelectedLogHelper, {__index: RTSLayerLogHelper})
RTSLayerSelectedLogHelper._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonSeps = CommonSeps.getInstance()
  self.positionStrings = PositionStrings.getInstance()
  self.TRACKTO_TURNTO = 'trackTo:turnTo'
  return
RTSLayerSelectedLogHelper._jinit = (self) ->
  java_super_init(RTSLayerLogHelper, self)
  RTSLayerSelectedLogHelper._init_fields(self)
  return self
RTSLayerSelectedLogHelper.new = ->
  return RTSLayerSelectedLogHelper._jinit(setmetatable({}, RTSLayerSelectedLogHelper))
RTSLayerSelectedLogHelper.getInstance = ->
  return RTSLayerSelectedLogHelper.instanceC
RTSLayerSelectedLogHelper.setClosestGeographicMapCellHistory = (associatedAdvancedRTSGameLayer, pathsList) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(associatedAdvancedRTSGameLayer\getName())
  stringBuffer\append(self.commonSeps.SPACE)
  stringBuffer\append(CommonLabels.getInstance().START)
  stringBuffer\appendint(pathsList\size())
  stringBuffer\append(' -> ')
  stringBuffer\append(StringUtil.getInstance()\toString(pathsList))
  self.logUtil\putF(tostring(stringBuffer), self, 'selected: setClosestGeographicMapCellHistory')
  return
do
  jm_fn_3 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'BasicArrayList'))
  java_overload(RTSLayerSelectedLogHelper, 'setClosestGeographicMapCellHistory', 2, jm_fn_3)
RTSLayerSelectedLogHelper.trackTo = (associatedAdvancedRTSGameLayer, nextUnvisitedPathGeographicMapCellPosition, dx, dy, reason) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(associatedAdvancedRTSGameLayer\getName())
  stringBuffer\append(self.commonSeps.SPACE)
  stringBuffer\append(StringUtil.getInstance()\toString(nextUnvisitedPathGeographicMapCellPosition))
  stringBuffer\append(self.positionStrings.DX_LABEL)
  stringBuffer\appendint(dx)
  stringBuffer\append(self.commonSeps.SPACE)
  stringBuffer\append(self.positionStrings.DY_LABEL)
  stringBuffer\appendint(dy)
  stringBuffer\append(self.commonSeps.SPACE)
  stringBuffer\append(reason)
  self.logUtil\putF(tostring(stringBuffer), self, 'selected: trackTo')
  return
do
  jm_fn_4 = (java_a1, java_a2, java_a3, java_a4, java_a5) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'GeographicMapCellPosition')) and type(java_a3) == 'number' and type(java_a4) == 'number' and (java_a5 == nil or type(java_a5) == 'string')
  java_overload(RTSLayerSelectedLogHelper, 'trackTo', 5, jm_fn_4)
RTSLayerSelectedLogHelper.turnTo = (associatedAdvancedRTSGameLayer, dx, dy, angleInfo, angle, movementAngle, evading, targetAngle) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(associatedAdvancedRTSGameLayer\getName())
  stringBuffer\append(' steering - ')
  stringBuffer\append(self.positionStrings.DX_LABEL)
  stringBuffer\appendint(dx)
  stringBuffer\append(self.commonSeps.SPACE)
  stringBuffer\append(self.positionStrings.DY_LABEL)
  stringBuffer\appendint(dy)
  stringBuffer\append(' angle: ')
  stringBuffer\appendint(angle)
  stringBuffer\append(' movementAngle: ')
  stringBuffer\append(movementAngle.name_f)
  stringBuffer\append(self.commonSeps.FORWARD_SLASH)
  stringBuffer\appendshort(java_int(movementAngle\getValue()))
  if not rawequal(angleInfo, nil)
    angleIncrement = angleInfo\getAngleIncrementInfo()\getAngleIncrement()
    stringBuffer\append(' angleIncrement: ')
    stringBuffer\appendshort(angleIncrement)
  stringBuffer\append(' Evading: ')
  stringBuffer\appendboolean(evading)
  self.logUtil\putF(tostring(stringBuffer), self, self.TRACKTO_TURNTO)
  return
do
  jm_fn_5 = (java_a1, java_a2, java_a3, java_a4, java_a5, java_a6, java_a7, java_a8) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and type(java_a2) == 'number' and type(java_a3) == 'number' and (java_a4 == nil or java_is(java_a4, 'AngleInfo')) and type(java_a5) == 'number' and (java_a6 == nil or java_is(java_a6, 'NamedAngle')) and type(java_a7) == 'boolean' and type(java_a8) == 'number'
  java_overload(RTSLayerSelectedLogHelper, 'turnTo', 8, jm_fn_5)
RTSLayerSelectedLogHelper.doneMoving = (associatedAdvancedRTSGameLayer) =>
  self.logUtil\putF(tostring(StringMaker.new()\append(associatedAdvancedRTSGameLayer\getName())\append(' steering - done moving 0,0')), self, self.TRACKTO_TURNTO)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface'))
  java_overload(RTSLayerSelectedLogHelper, 'doneMoving', 1, jm_fn_6)
RTSLayerSelectedLogHelper.closeEnough = (associatedAdvancedRTSGameLayer) =>
  self.logUtil\putF(tostring(StringMaker.new()\append(associatedAdvancedRTSGameLayer\getName())\append(' steering - close enough')), self, self.TRACKTO_TURNTO)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface'))
  java_overload(RTSLayerSelectedLogHelper, 'closeEnough', 1, jm_fn_7)
RTSLayerSelectedLogHelper.movingLeft = (associatedAdvancedRTSGameLayer) =>
  self.logUtil\putF(tostring(StringMaker.new()\append(associatedAdvancedRTSGameLayer\getName())\append(' steering - allow movingLeft')), self, self.TRACKTO_TURNTO)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface'))
  java_overload(RTSLayerSelectedLogHelper, 'movingLeft', 1, jm_fn_8)
RTSLayerSelectedLogHelper.movingRight = (associatedAdvancedRTSGameLayer) =>
  self.logUtil\putF(tostring(StringMaker.new()\append(associatedAdvancedRTSGameLayer\getName())\append(' steering - allow movingRight')), self, self.TRACKTO_TURNTO)
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface'))
  java_overload(RTSLayerSelectedLogHelper, 'movingRight', 1, jm_fn_9)
RTSLayerSelectedLogHelper.movingUp = (associatedAdvancedRTSGameLayer) =>
  self.logUtil\putF(tostring(StringMaker.new()\append(associatedAdvancedRTSGameLayer\getName())\append(' steering - allow movingUp')), self, self.TRACKTO_TURNTO)
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface'))
  java_overload(RTSLayerSelectedLogHelper, 'movingUp', 1, jm_fn_10)
RTSLayerSelectedLogHelper.movingDown = (associatedAdvancedRTSGameLayer) =>
  self.logUtil\putF(tostring(StringMaker.new()\append(associatedAdvancedRTSGameLayer\getName())\append(' steering - allow movingDown')), self, self.TRACKTO_TURNTO)
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface'))
  java_overload(RTSLayerSelectedLogHelper, 'movingDown', 1, jm_fn_11)
RTSLayerSelectedLogHelper.currentMoveEnded = (associatedAdvancedRTSGameLayer) =>
  self.logUtil\putF(tostring(StringMaker.new()\append(associatedAdvancedRTSGameLayer\getName())\append(' steering - correct angle, but movement not needed for current deltas so reseting movement angle')), self, self.TRACKTO_TURNTO)
  return
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface'))
  java_overload(RTSLayerSelectedLogHelper, 'currentMoveEnded', 1, jm_fn_12)
RTSLayerSelectedLogHelper.evade = (associatedAdvancedRTSGameLayer) =>
  self.logUtil\putF(tostring(StringMaker.new()\append(associatedAdvancedRTSGameLayer\getName())\append(' steering - evade')), self, self.TRACKTO_TURNTO)
  return
do
  jm_fn_13 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface'))
  java_overload(RTSLayerSelectedLogHelper, 'evade', 1, jm_fn_13)
RTSLayerSelectedLogHelper.rotateLeft = (associatedAdvancedRTSGameLayer) =>
  self.logUtil\putF(tostring(StringMaker.new()\append(associatedAdvancedRTSGameLayer\getName())\append(' steering - rotating left')), self, self.TRACKTO_TURNTO)
  return
do
  jm_fn_14 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface'))
  java_overload(RTSLayerSelectedLogHelper, 'rotateLeft', 1, jm_fn_14)
RTSLayerSelectedLogHelper.rotateRight = (associatedAdvancedRTSGameLayer) =>
  self.logUtil\putF(tostring(StringMaker.new()\append(associatedAdvancedRTSGameLayer\getName())\append(' steering - rotating right')), self, self.TRACKTO_TURNTO)
  return
do
  jm_fn_15 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface'))
  java_overload(RTSLayerSelectedLogHelper, 'rotateRight', 1, jm_fn_15)
RTSLayerSelectedLogHelper.handle = (associatedAdvancedRTSGameLayer, movementAngle) =>
  self.logUtil\putF(tostring(StringMaker.new()\append(associatedAdvancedRTSGameLayer\getName())\append(' steering - movementAngle: ')\append(movementAngle.name_f)\append(self.commonSeps.FORWARD_SLASH)\appendshort(java_int(movementAngle\getValue()))), self, self.TRACKTO_TURNTO)
  return
do
  jm_fn_16 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'NamedAngle'))
  java_overload(RTSLayerSelectedLogHelper, 'handle', 2, jm_fn_16)
RTSLayerSelectedLogHelper.noRotation = (associatedAdvancedRTSGameLayer) =>
  self.logUtil\putF(tostring(StringMaker.new()\append(associatedAdvancedRTSGameLayer\getName())\append(' steering - Do not rotate')), self, self.TRACKTO_TURNTO)
  return
do
  jm_fn_17 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface'))
  java_overload(RTSLayerSelectedLogHelper, 'noRotation', 1, jm_fn_17)
RTSLayerSelectedLogHelper.notOnPath = (associatedAdvancedRTSGameLayer, geographicMapCellHistory, currentGeographicMapCellPosition, pathList) =>
  stringUtil = StringUtil.getInstance()
  self.logUtil\putF(tostring(StringMaker.new()\append(associatedAdvancedRTSGameLayer\getName())\append(CommonSeps.getInstance().SPACE)\appendint(java_int(geographicMapCellHistory\getTotalVisited()))\append(CommonSeps.getInstance().SPACE)\append(stringUtil\toString(currentGeographicMapCellPosition))\append(' - trying to move but not on path: ')\append(stringUtil\toString(pathList))), self, 'turnTo')
  return
do
  jm_fn_18 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'GeographicMapCellHistory')) and (java_a3 == nil or java_is(java_a3, 'GeographicMapCellPosition')) and (java_a4 == nil or java_is(java_a4, 'BasicArrayList'))
  java_overload(RTSLayerSelectedLogHelper, 'notOnPath', 4, jm_fn_18)
RTSLayerSelectedLogHelper.instanceC = RTSLayerSelectedLogHelper.new()
return RTSLayerSelectedLogHelper

