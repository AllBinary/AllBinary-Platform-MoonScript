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
MotionGestureRecognizer = {}
package.loaded['org.allbinary.input.motion.gesture.MotionGestureRecognizer'] = MotionGestureRecognizer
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
Line = java_lazy('org.allbinary.graphics.Line')
PointFactory = java_lazy('org.allbinary.graphics.PointFactory')
MotionGestureConfiguration = java_lazy('org.allbinary.input.motion.gesture.configuration.MotionGestureConfiguration')
MotionGestureConfigurationFactory = java_lazy('org.allbinary.input.motion.gesture.configuration.MotionGestureConfigurationFactory')
BasicMotionGesturesHandler = java_lazy('org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler')
MotionEventCircularPool = java_lazy('org.allbinary.input.motion.gesture.observer.MotionEventCircularPool')
MotionGestureEvent = java_lazy('org.allbinary.input.motion.gesture.observer.MotionGestureEvent')
MovedMotionGesturesHandler = java_lazy('org.allbinary.input.motion.gesture.observer.MovedMotionGesturesHandler')
ScrolledMotionGesturesHandler = java_lazy('org.allbinary.input.motion.gesture.observer.ScrolledMotionGesturesHandler')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
J2SEMath = java_lazy('org.allbinary.logic.math.J2SEMath')
BasicEventHandler = java_lazy('org.allbinary.logic.util.event.handler.BasicEventHandler')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
MotionGestureInput = java_lazy('org.allbinary.input.motion.gesture.MotionGestureInput')
TouchMotionGestureFactory = java_lazy('org.allbinary.input.motion.gesture.TouchMotionGestureFactory')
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
MotionGestureRecognizer.__index = MotionGestureRecognizer
MotionGestureRecognizer.className = 'MotionGestureRecognizer'
MotionGestureRecognizer.javaClassName = 'org.allbinary.input.motion.gesture.MotionGestureRecognizer'
MotionGestureRecognizer._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.j2seMath = J2SEMath.getInstance()
  self.origin = PointFactory.getInstance().ZERO_ZERO
  self.previous = self.origin
  self.intermediate = self.origin
  self.line = Line.new(self.origin, self.origin)
  if self.motionGesturesHandler == nil
    self.motionGesturesHandler = nil
  if self.movedMotionGesturesHandler == nil
    self.movedMotionGesturesHandler = nil
  if self.scrolledMotionGesturesHandler == nil
    self.scrolledMotionGesturesHandler = nil
  if self.motionEventCircularPool == nil
    self.motionEventCircularPool = nil
  return
MotionGestureRecognizer._jinit = (self, id) ->
  MotionGestureRecognizer._init_fields(self)
  self.motionEventCircularPool = MotionEventCircularPool.createPool(id)
  motionGesturesHandler = BasicEventHandler.new()
  movedMotionGesturesHandler = motionGesturesHandler
  scrolledMotionGesturesHandler = motionGesturesHandler
  jm_fn_3 = ->
    motionGesturesHandler = BasicMotionGesturesHandler.getInstance()
    movedMotionGesturesHandler = MovedMotionGesturesHandler.getInstance()
    scrolledMotionGesturesHandler = ScrolledMotionGesturesHandler.getInstance()
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.CONSTRUCTOR, e)
  self.motionGesturesHandler = motionGesturesHandler
  self.movedMotionGesturesHandler = movedMotionGesturesHandler
  self.scrolledMotionGesturesHandler = scrolledMotionGesturesHandler
  return self
MotionGestureRecognizer.new = (...) ->
  self = setmetatable({}, MotionGestureRecognizer)
  MotionGestureRecognizer._jinit(self, ...)
  return self
MotionGestureRecognizer.processPressedMotionEvent = (current, deviceId, button) =>
  self.intermediate = self.origin
  self.previous = self.origin
  event = self.motionEventCircularPool\getInstance(TouchMotionGestureFactory.getInstance().PRESSED)
  event\setPreviousPoint(self.previous)
  event\setCurrentPoint(current)
  self.motionGesturesHandler\fireEvent(event)
  return true
MotionGestureRecognizer.processReleasedMotionEvent = (current, deviceId, button) =>
  event = self.motionEventCircularPool\getInstance(TouchMotionGestureFactory.getInstance().RELEASED)
  event\setPreviousPoint(self.previous)
  event\setCurrentPoint(current)
  self.motionGesturesHandler\fireEvent(event)
  return true
MotionGestureRecognizer.processDraggedMotionEvent = (current, deviceId, buttonMask) =>
  if rawequal(self.previous, self.origin) or rawequal(self.intermediate, self.origin)
    self.previous = current
    self.intermediate = current
    return
  self.line\setP1(self.previous)
  self.line\setP2(current)
  minimumMotionGesture = MotionGestureConfigurationFactory.getInstance()\getMinimumMotionGesture()
  if self.j2seMath\abs((self.line\getDeltaX() + 0.0)) < minimumMotionGesture and self.j2seMath\abs((self.line\getDeltaY() + 0.0)) < minimumMotionGesture
    self.intermediate = current
    return
  gradient = self.line\getGradient()
  absGradient = (self.j2seMath\abs(gradient) + 0.0)
  conf = MotionGestureConfigurationFactory.getInstance()
  touchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
  newMotionGesture = touchMotionGestureFactory.NO_MOTION
  diagonalToleranceHigher = 12.0
  diagonalToleranceLower = 12.0
  if conf\isDiagonalMotionGestureAllowed()
    diagonalToleranceHigher = ((90 - conf\getDiagonalTolerance()) + 0.0)
    diagonalToleranceLower = (conf\getDiagonalTolerance() + 0.0)
  if absGradient > math.tan(math.rad(diagonalToleranceHigher))
    if self.line\getDeltaY() > 0
      newMotionGesture = touchMotionGestureFactory.UP
    else
      newMotionGesture = touchMotionGestureFactory.DOWN
  else
    if absGradient < math.tan(math.rad(diagonalToleranceLower))
      if self.line\getDeltaX() > 0
        newMotionGesture = touchMotionGestureFactory.LEFT
      else
        newMotionGesture = touchMotionGestureFactory.RIGHT
    else
      if gradient > 0.0
        if self.line\getDeltaX() > 0
          newMotionGesture = touchMotionGestureFactory.DIAGONAL_UP_LEFT
        else
          newMotionGesture = touchMotionGestureFactory.DIAGONAL_DOWN_RIGHT
      else
        if self.line\getDeltaX() > 0
          newMotionGesture = touchMotionGestureFactory.DIAGONAL_DOWN_LEFT
        else
          newMotionGesture = touchMotionGestureFactory.DIAGONAL_UP_RIGHT
  self.previous = current
  self.intermediate = current
  event = self.motionEventCircularPool\getInstance(newMotionGesture)
  event\setPreviousPoint(self.previous)
  event\setCurrentPoint(current)
  self.motionGesturesHandler\fireEvent(event)
  return
MotionGestureRecognizer.processMovedMotionEvent = (current, deviceId, button) =>
  event = self.motionEventCircularPool\getInstance(TouchMotionGestureFactory.getInstance().NO_MOTION)
  event\setPreviousPoint(self.previous)
  event\setCurrentPoint(current)
  self.movedMotionGesturesHandler\fireEvent(event)
  return true
MotionGestureRecognizer.processScrolledMotionEvent = (current, deviceId, button) =>
  touchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
  newMotionGesture = touchMotionGestureFactory.NO_MOTION
  if button > 0
    newMotionGesture = touchMotionGestureFactory.SCROLL_UP
  elseif button < 0
    newMotionGesture = touchMotionGestureFactory.SCROLL_DOWN
  event = self.motionEventCircularPool\getInstance(newMotionGesture)
  event\setPreviousPoint(self.previous)
  event\setCurrentPoint(current)
  self.scrolledMotionGesturesHandler\fireEvent(event)
  return true
MotionGestureRecognizer.getMotionGesturesHandler = =>
  return self.motionGesturesHandler
return MotionGestureRecognizer

