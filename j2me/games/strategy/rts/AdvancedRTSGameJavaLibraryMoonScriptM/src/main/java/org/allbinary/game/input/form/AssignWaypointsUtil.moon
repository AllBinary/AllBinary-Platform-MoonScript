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
AssignWaypointsUtil.__index = AssignWaypointsUtil
AssignWaypointsUtil.className = 'AssignWaypointsUtil'
AssignWaypointsUtil.javaClassName = 'org.allbinary.game.input.form.AssignWaypointsUtil'
AssignWaypointsUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.WAYPOINT_EVENT_pAssignWaypointsUtil = RTSLayerEvent.new(NullPathFindingLayer.NULL_PATH_FINDING_LAYER)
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
      self.WAYPOINT_EVENT_pAssignWaypointsUtil\setRtsLayer(ownedWaypointLayer)
      unitWaypointBehavior\onWaypointEvent(self.WAYPOINT_EVENT_pAssignWaypointsUtil)
    waypointLayer = PrimaryWaypointHelper.getInstance()\getWaypointLayer()
    if not rawequal(waypointLayer, NullPathFindingLayer.NULL_PATH_FINDING_LAYER)
      self.WAYPOINT_EVENT_pAssignWaypointsUtil\setRtsLayer(waypointLayer)
      unitWaypointBehavior\onWaypointEvent(self.WAYPOINT_EVENT_pAssignWaypointsUtil)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      commonStrings = CommonStrings.getInstance()
      self.logUtil\put(commonStrings.EXCEPTION, self, 'set', e)
  if not try_ok
    error(try_error, 0)
  return
AssignWaypointsUtil.instance_f = AssignWaypointsUtil.new()
return AssignWaypointsUtil

