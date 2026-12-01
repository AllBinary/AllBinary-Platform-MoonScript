-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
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
-- package org.allbinary.input.motion.gesture
MirrorMotionGestureEventUtil = {}
package.loaded['org.allbinary.input.motion.gesture.MirrorMotionGestureEventUtil'] = MirrorMotionGestureEventUtil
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
GPoint = java_lazy('org.allbinary.graphics.GPoint')
PointFactory = java_lazy('org.allbinary.graphics.PointFactory')
MotionEventCircularPool = java_lazy('org.allbinary.input.motion.gesture.observer.MotionEventCircularPool')
MotionGestureEvent = java_lazy('org.allbinary.input.motion.gesture.observer.MotionGestureEvent')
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
MirrorMotionGestureEventUtil.__index = MirrorMotionGestureEventUtil
MirrorMotionGestureEventUtil.className = 'MirrorMotionGestureEventUtil'
MirrorMotionGestureEventUtil.javaClassName = 'org.allbinary.input.motion.gesture.MirrorMotionGestureEventUtil'
MirrorMotionGestureEventUtil._init_fields = =>
  if self.motionEventCircularPool == nil
    self.motionEventCircularPool = nil
  return
MirrorMotionGestureEventUtil._jinit = (self) ->
  MirrorMotionGestureEventUtil._init_fields(self)
  self.motionEventCircularPool = MotionEventCircularPool.createPool(require('java.lang.Integer').MAX_VALUE)
  return self
MirrorMotionGestureEventUtil.new = (...) ->
  self = setmetatable({}, MirrorMotionGestureEventUtil)
  MirrorMotionGestureEventUtil._jinit(self, ...)
  return self
MirrorMotionGestureEventUtil.mirrorVerticle = (motionGestureEvent, halfWidth) =>
  event = self.motionEventCircularPool\getInstance(motionGestureEvent\getMotionGesture())
  previousNewX = self\getNewX(motionGestureEvent\getPreviousPoint()\getX(), halfWidth)
  currentNewX = self\getNewX(motionGestureEvent\getCurrentPoint()\getX(), halfWidth)
  pointFactory = PointFactory.getInstance()
  mirroredPreviousPoint = pointFactory\createXY(previousNewX, motionGestureEvent\getPreviousPoint()\getY())
  mirroredCurrentPoint = pointFactory\createXY(currentNewX, motionGestureEvent\getCurrentPoint()\getY())
  event\setPreviousPoint(mirroredPreviousPoint)
  event\setCurrentPoint(mirroredCurrentPoint)
  return event
MirrorMotionGestureEventUtil.getNewX = (x, halfWidth) =>
  newX = 0
  if x > halfWidth
    newX = halfWidth - (x - halfWidth)
  else
    newX = halfWidth + (halfWidth - x)
  return newX
MirrorMotionGestureEventUtil.getInstance = ->
  return MirrorMotionGestureEventUtil.instance_f
MirrorMotionGestureEventUtil.instance_f = MirrorMotionGestureEventUtil.new()
return MirrorMotionGestureEventUtil

