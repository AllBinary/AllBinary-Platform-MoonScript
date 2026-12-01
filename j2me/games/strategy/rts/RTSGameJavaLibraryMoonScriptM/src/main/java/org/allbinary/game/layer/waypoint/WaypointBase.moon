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
WaypointBase.__index = WaypointBase
WaypointBase.className = 'WaypointBase'
WaypointBase.javaClassName = 'org.allbinary.game.layer.waypoint.WaypointBase'
WaypointBase.java_implements = ' EventListenerInterface '
WaypointBase.java_interfaces = ->
  return {EventListenerInterface}
WaypointBase._init_fields = =>
  self.connectedWaypointList = BasicArrayListD.new()
  if self.sound == nil
    self.sound = nil
  self.allBinaryGameLayerManagerP = AllBinaryGameLayerManager.getNullInstance()
  return
WaypointBase._jinit = (self, sound) ->
  WaypointBase._init_fields(self)
  self.sound = sound
  return self
WaypointBase.new = (...) ->
  self = setmetatable({}, WaypointBase)
  WaypointBase._jinit(self, ...)
  return self
WaypointBase.getSound = =>
  return self.sound
WaypointBase.setAllBinaryGameLayerManager = (allBinaryGameLayerManager) =>
  self.allBinaryGameLayerManagerP = allBinaryGameLayerManager
  return
WaypointBase.getConnectedWaypointList = =>
  return self.connectedWaypointList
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

