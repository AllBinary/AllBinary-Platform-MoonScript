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
-- package org.allbinary.game.input.form
AssignWaypointsUtil = {}
package.loaded['org.allbinary.game.input.form.AssignWaypointsUtil'] = AssignWaypointsUtil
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
AdvancedRTSGameLayer = java_lazy('org.allbinary.game.layer.AdvancedRTSGameLayer')
NullPathFindingLayer = java_lazy('org.allbinary.game.layer.NullPathFindingLayer')
PathFindingLayerInterface = java_lazy('org.allbinary.game.layer.PathFindingLayerInterface')
RTSLayer = java_lazy('org.allbinary.game.layer.RTSLayer')
RTSLayerEvent = java_lazy('org.allbinary.game.layer.RTSLayerEvent')
UnitLayer = java_lazy('org.allbinary.game.layer.unit.UnitLayer')
UnitWaypointBehavior = java_lazy('org.allbinary.game.layer.unit.UnitWaypointBehavior')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
PrimaryWaypointHelper = java_lazy('org.allbinary.game.input.form.PrimaryWaypointHelper')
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
AssignWaypointsUtil.__index = AssignWaypointsUtil
AssignWaypointsUtil.className = 'AssignWaypointsUtil'
AssignWaypointsUtil.javaClassName = 'org.allbinary.game.input.form.AssignWaypointsUtil'
AssignWaypointsUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.WAYPOINT_EVENT = RTSLayerEvent.new(NullPathFindingLayer.NULL_PATH_FINDING_LAYER)
  return
AssignWaypointsUtil._jinit = (self) ->
  AssignWaypointsUtil._init_fields(self)
  return self
AssignWaypointsUtil.new = ->
  return AssignWaypointsUtil._jinit(setmetatable({}, AssignWaypointsUtil))
AssignWaypointsUtil.getInstance = ->
  return AssignWaypointsUtil.instance_f
AssignWaypointsUtil.set = (unitLayer, ownerAdvancedRTSGameLayer) =>
  jm_fn_3 = ->
    list = ownerAdvancedRTSGameLayer\getWaypointBehavior()\getOwnedWaypointList()
    unitWaypointBehavior = unitLayer\getWaypointBehavior()
    for index = list\size() - 1, 0, -1
      ownedWaypointLayer = list\get(index)
      self.WAYPOINT_EVENT\setRtsLayer(ownedWaypointLayer)
      unitWaypointBehavior\onWaypointEvent(self.WAYPOINT_EVENT)
    waypointLayer = PrimaryWaypointHelper.getInstance()\getWaypointLayer()
    if not rawequal(waypointLayer, NullPathFindingLayer.NULL_PATH_FINDING_LAYER)
      self.WAYPOINT_EVENT\setRtsLayer(waypointLayer)
      unitWaypointBehavior\onWaypointEvent(self.WAYPOINT_EVENT)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    self.logUtil\put(commonStrings.EXCEPTION, self, 'set', e)
  return
AssignWaypointsUtil.instance_f = AssignWaypointsUtil.new()
return AssignWaypointsUtil

