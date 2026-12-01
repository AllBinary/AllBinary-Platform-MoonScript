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
WaypointPathRunnableBase = {}
package.loaded['org.allbinary.game.layer.WaypointPathRunnableBase'] = WaypointPathRunnableBase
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
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
LayerDistanceUtil = java_lazy('org.allbinary.math.LayerDistanceUtil')
PriorityRunnable = java_lazy('org.allbinary.thread.PriorityRunnable')
RunnableInterface = java_lazy('org.allbinary.thread.RunnableInterface')
NullPathFindingLayer = java_lazy('org.allbinary.game.layer.NullPathFindingLayer')
PathFindingLayerInterface = java_lazy('org.allbinary.game.layer.PathFindingLayerInterface')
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
WaypointPathRunnableBase.__index = WaypointPathRunnableBase
WaypointPathRunnableBase.className = 'WaypointPathRunnableBase'
WaypointPathRunnableBase.javaClassName = 'org.allbinary.game.layer.WaypointPathRunnableBase'
WaypointPathRunnableBase.java_implements = ' RunnableInterface PriorityRunnable '
WaypointPathRunnableBase.java_interfaces = ->
  return {RunnableInterface, PriorityRunnable}
WaypointPathRunnableBase._init_fields = =>
  self.layerDistanceUtil = LayerDistanceUtil.getInstance()
  self.pathFindingLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYER
  self.targetPathFindingLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYER
  self.priorityP = require('java.lang.Integer').MAX_VALUE
  if self.runningP == nil
    self.runningP = false
  return
WaypointPathRunnableBase._jinit = (self) ->
  WaypointPathRunnableBase._init_fields(self)
  return self
WaypointPathRunnableBase.new = ->
  return WaypointPathRunnableBase._jinit(setmetatable({}, WaypointPathRunnableBase))
WaypointPathRunnableBase.isRunning = =>
  return self.runningP
WaypointPathRunnableBase.setRunning = (isRunning) =>
  self.runningP = isRunning
  return
WaypointPathRunnableBase.setThread = (thread) =>
  return
WaypointPathRunnableBase.setTargetLayer = (waypointLayer) =>
  self.targetPathFindingLayer = waypointLayer
  self\setPriority()
  return
WaypointPathRunnableBase.setPriority = =>
  pathFindingLayer = self.pathFindingLayer
  targetLayer = self.targetPathFindingLayer
  if not rawequal(targetLayer, nil)
    distance = self.layerDistanceUtil\getDistance(targetLayer, pathFindingLayer)
    distanceCategory = java_idiv(distance, 70)
    self.priorityP = distanceCategory
  return
WaypointPathRunnableBase.getTargetLayer = =>
  return self.targetPathFindingLayer
WaypointPathRunnableBase.setUnitLayer = (unitLayer) =>
  self.pathFindingLayer = unitLayer
  return
WaypointPathRunnableBase.getPriority = =>
  return self.priorityP
WaypointPathRunnableBase.isDone = =>
  return true
WaypointPathRunnableBase.run = =>
  return
WaypointPathRunnableBase.reset = =>
  return
return WaypointPathRunnableBase

