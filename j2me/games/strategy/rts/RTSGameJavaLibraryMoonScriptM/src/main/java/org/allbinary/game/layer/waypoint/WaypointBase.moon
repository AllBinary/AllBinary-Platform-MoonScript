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
WaypointBase = {}
package.loaded['org.allbinary.game.layer.waypoint.WaypointBase'] = WaypointBase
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
AllBinaryGameLayerManager = java_lazy('org.allbinary.game.layer.AllBinaryGameLayerManager')
PathFindingLayerInterface = java_lazy('org.allbinary.game.layer.PathFindingLayerInterface')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
EventListenerInterface = java_lazy('org.allbinary.logic.util.event.EventListenerInterface')
EventStrings = java_lazy('org.allbinary.logic.util.event.EventStrings')
NoSound = java_lazy('org.allbinary.media.audio.NoSound')
Sound = java_lazy('org.allbinary.media.audio.Sound')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
MultipassState = java_lazy('org.allbinary.media.graphics.geography.pathfinding.MultipassState')
PathFindingInfo = java_lazy('org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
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
WaypointBase.__index = WaypointBase
WaypointBase.className = 'WaypointBase'
WaypointBase.javaClassName = 'org.allbinary.game.layer.waypoint.WaypointBase'
WaypointBase.java_implements = ' EventListenerInterface '
WaypointBase.java_interfaces = ->
  return {EventListenerInterface}
WaypointBase._init_fields = =>
  self.connectedWaypointList_pWaypointBase = BasicArrayListD.new()
  if self.sound_pWaypointBase == nil
    self.sound_pWaypointBase = nil
  self.allBinaryGameLayerManagerP = AllBinaryGameLayerManager.getNullInstance()
  return
WaypointBase._jinit = (self, sound) ->
  WaypointBase._init_fields(self)
  self.sound_pWaypointBase = sound
  return self
WaypointBase.new = (...) ->
  self = setmetatable({}, WaypointBase)
  WaypointBase._jinit(self, ...)
  return self
WaypointBase.getSound = =>
  return self.sound_pWaypointBase
WaypointBase.setAllBinaryGameLayerManager = (allBinaryGameLayerManager) =>
  self.allBinaryGameLayerManagerP = allBinaryGameLayerManager
  return
WaypointBase.getConnectedWaypointList = =>
  return self.connectedWaypointList_pWaypointBase
WaypointBase.onEvent = (eventObject) =>
  ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
  return
WaypointBase.getPathFindingInfo = (geographicMapCellPosition) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
WaypointBase.getPathsList = (geographicMapCellPosition, pathFindingInfo, multipassState) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
WaypointBase.getPathsListRunnable = (geographicMapCellPosition) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
WaypointBase.getPathsListFromCacheOnly = (geographicMapCellPosition) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
WaypointBase.visit = (unitLayer) =>
  return
WaypointBase.reset = =>
  return
WaypointBase.getType = =>
  return 0
WaypointBase.NULL_WAYPOINT_BASE = WaypointBase.new(NoSound.getInstance())
return WaypointBase

