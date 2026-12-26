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
MotionGestureRecognizer.__index = MotionGestureRecognizer
MotionGestureRecognizer.className = 'MotionGestureRecognizer'
MotionGestureRecognizer.javaClassName = 'org.allbinary.input.motion.gesture.MotionGestureRecognizer'
MotionGestureRecognizer._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.j2seMath_pMotionGestureRecognizer = J2SEMath.getInstance()
  self.origin_pMotionGestureRecognizer = PointFactory.getInstance().ZERO_ZERO
  self.previous_pMotionGestureRecognizer = self.origin_pMotionGestureRecognizer
  self.intermediate_pMotionGestureRecognizer = self.origin_pMotionGestureRecognizer
  self.line_pMotionGestureRecognizer = Line.new(self.origin_pMotionGestureRecognizer, self.origin_pMotionGestureRecognizer)
  if self.motionGesturesHandler_pMotionGestureRecognizer == nil
    self.motionGesturesHandler_pMotionGestureRecognizer = nil
  if self.movedMotionGesturesHandler_pMotionGestureRecognizer == nil
    self.movedMotionGesturesHandler_pMotionGestureRecognizer = nil
  if self.scrolledMotionGesturesHandler_pMotionGestureRecognizer == nil
    self.scrolledMotionGesturesHandler_pMotionGestureRecognizer = nil
  if self.motionEventCircularPool_pMotionGestureRecognizer == nil
    self.motionEventCircularPool_pMotionGestureRecognizer = nil
  return
MotionGestureRecognizer._jinit = (self, id) ->
  MotionGestureRecognizer._init_fields(self)
  self.motionEventCircularPool_pMotionGestureRecognizer = MotionEventCircularPool.createPool(id)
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
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      commonStrings = CommonStrings.getInstance()
      self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.CONSTRUCTOR, e)
  if not try_ok
    error(try_error, 0)
  self.motionGesturesHandler_pMotionGestureRecognizer = motionGesturesHandler
  self.movedMotionGesturesHandler_pMotionGestureRecognizer = movedMotionGesturesHandler
  self.scrolledMotionGesturesHandler_pMotionGestureRecognizer = scrolledMotionGesturesHandler
  return self
MotionGestureRecognizer.new = (...) ->
  self = setmetatable({}, MotionGestureRecognizer)
  MotionGestureRecognizer._jinit(self, ...)
  return self
MotionGestureRecognizer.processPressedMotionEvent = (current, deviceId, button) =>
  self.intermediate_pMotionGestureRecognizer = self.origin_pMotionGestureRecognizer
  self.previous_pMotionGestureRecognizer = self.origin_pMotionGestureRecognizer
  event = self.motionEventCircularPool_pMotionGestureRecognizer\getInstance(TouchMotionGestureFactory.getInstance().PRESSED)
  event\setPreviousPoint(self.previous_pMotionGestureRecognizer)
  event\setCurrentPoint(current)
  self.motionGesturesHandler_pMotionGestureRecognizer\fireEvent(event)
  return true
MotionGestureRecognizer.processReleasedMotionEvent = (current, deviceId, button) =>
  event = self.motionEventCircularPool_pMotionGestureRecognizer\getInstance(TouchMotionGestureFactory.getInstance().RELEASED)
  event\setPreviousPoint(self.previous_pMotionGestureRecognizer)
  event\setCurrentPoint(current)
  self.motionGesturesHandler_pMotionGestureRecognizer\fireEvent(event)
  return true
MotionGestureRecognizer.processDraggedMotionEvent = (current, deviceId, buttonMask) =>
  if rawequal(self.previous_pMotionGestureRecognizer, self.origin_pMotionGestureRecognizer) or rawequal(self.intermediate_pMotionGestureRecognizer, self.origin_pMotionGestureRecognizer)
    self.previous_pMotionGestureRecognizer = current
    self.intermediate_pMotionGestureRecognizer = current
    return
  self.line_pMotionGestureRecognizer\setP1(self.previous_pMotionGestureRecognizer)
  self.line_pMotionGestureRecognizer\setP2(current)
  minimumMotionGesture = MotionGestureConfigurationFactory.getInstance()\getMinimumMotionGesture()
  if self.j2seMath_pMotionGestureRecognizer\abs(self.line_pMotionGestureRecognizer\getDeltaX()) < (minimumMotionGesture + 0.0) and self.j2seMath_pMotionGestureRecognizer\abs(self.line_pMotionGestureRecognizer\getDeltaY()) < (minimumMotionGesture + 0.0)
    self.intermediate_pMotionGestureRecognizer = current
    return
  gradient = self.line_pMotionGestureRecognizer\getGradient()
  absGradient = self.j2seMath_pMotionGestureRecognizer\abs(gradient)
  conf = MotionGestureConfigurationFactory.getInstance()
  touchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
  newMotionGesture = touchMotionGestureFactory.NO_MOTION
  diagonalToleranceHigher = 12.0
  diagonalToleranceLower = 12.0
  if conf\isDiagonalMotionGestureAllowed()
    diagonalToleranceHigher = (((((90 - conf\getDiagonalTolerance()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0.0)
    diagonalToleranceLower = (conf\getDiagonalTolerance() + 0.0)
  if absGradient > math.tan(math.rad(diagonalToleranceHigher))
    if self.line_pMotionGestureRecognizer\getDeltaY() > 0.0
      newMotionGesture = touchMotionGestureFactory.UP
    else
      newMotionGesture = touchMotionGestureFactory.DOWN
  else
    if absGradient < math.tan(math.rad(diagonalToleranceLower))
      if self.line_pMotionGestureRecognizer\getDeltaX() > 0.0
        newMotionGesture = touchMotionGestureFactory.LEFT
      else
        newMotionGesture = touchMotionGestureFactory.RIGHT
    else
      if gradient > 0.0
        if self.line_pMotionGestureRecognizer\getDeltaX() > 0.0
          newMotionGesture = touchMotionGestureFactory.DIAGONAL_UP_LEFT
        else
          newMotionGesture = touchMotionGestureFactory.DIAGONAL_DOWN_RIGHT
      else
        if self.line_pMotionGestureRecognizer\getDeltaX() > 0.0
          newMotionGesture = touchMotionGestureFactory.DIAGONAL_DOWN_LEFT
        else
          newMotionGesture = touchMotionGestureFactory.DIAGONAL_UP_RIGHT
  self.previous_pMotionGestureRecognizer = current
  self.intermediate_pMotionGestureRecognizer = current
  event = self.motionEventCircularPool_pMotionGestureRecognizer\getInstance(newMotionGesture)
  event\setPreviousPoint(self.previous_pMotionGestureRecognizer)
  event\setCurrentPoint(current)
  self.motionGesturesHandler_pMotionGestureRecognizer\fireEvent(event)
  return
MotionGestureRecognizer.processMovedMotionEvent = (current, deviceId, button) =>
  event = self.motionEventCircularPool_pMotionGestureRecognizer\getInstance(TouchMotionGestureFactory.getInstance().NO_MOTION)
  event\setPreviousPoint(self.previous_pMotionGestureRecognizer)
  event\setCurrentPoint(current)
  self.movedMotionGesturesHandler_pMotionGestureRecognizer\fireEvent(event)
  return true
MotionGestureRecognizer.processScrolledMotionEvent = (current, deviceId, button) =>
  touchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
  newMotionGesture = touchMotionGestureFactory.NO_MOTION
  if button > 0
    newMotionGesture = touchMotionGestureFactory.SCROLL_UP
  elseif button < 0
    newMotionGesture = touchMotionGestureFactory.SCROLL_DOWN
  event = self.motionEventCircularPool_pMotionGestureRecognizer\getInstance(newMotionGesture)
  event\setPreviousPoint(self.previous_pMotionGestureRecognizer)
  event\setCurrentPoint(current)
  self.scrolledMotionGesturesHandler_pMotionGestureRecognizer\fireEvent(event)
  return true
MotionGestureRecognizer.getMotionGesturesHandler = =>
  return self.motionGesturesHandler_pMotionGestureRecognizer
return MotionGestureRecognizer

