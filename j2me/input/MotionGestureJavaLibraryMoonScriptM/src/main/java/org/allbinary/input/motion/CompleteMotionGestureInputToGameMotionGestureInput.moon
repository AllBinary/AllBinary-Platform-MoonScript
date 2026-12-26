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
-- package org.allbinary.input.motion
CompleteMotionGestureInputToGameMotionGestureInput = {}
package.loaded['org.allbinary.input.motion.CompleteMotionGestureInputToGameMotionGestureInput'] = CompleteMotionGestureInputToGameMotionGestureInput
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
TouchMotionGestureFactory = java_lazy('org.allbinary.input.motion.gesture.TouchMotionGestureFactory')
MotionGestureConfiguration = java_lazy('org.allbinary.input.motion.gesture.configuration.MotionGestureConfiguration')
MotionGestureConfigurationFactory = java_lazy('org.allbinary.input.motion.gesture.configuration.MotionGestureConfigurationFactory')
DiagonalDownLeftTouchInputToGameKeyEventAction = java_lazy('org.allbinary.input.motion.touch.action.DiagonalDownLeftTouchInputToGameKeyEventAction')
DiagonalDownRightTouchInputToGameKeyEventAction = java_lazy('org.allbinary.input.motion.touch.action.DiagonalDownRightTouchInputToGameKeyEventAction')
DiagonalUpLeftTouchInputToGameKeyEventAction = java_lazy('org.allbinary.input.motion.touch.action.DiagonalUpLeftTouchInputToGameKeyEventAction')
DiagonalUpRightTouchInputToGameKeyEventAction = java_lazy('org.allbinary.input.motion.touch.action.DiagonalUpRightTouchInputToGameKeyEventAction')
DownTouchInputToGameKeyEventAction = java_lazy('org.allbinary.input.motion.touch.action.DownTouchInputToGameKeyEventAction')
LeftTouchInputToGameKeyEventAction = java_lazy('org.allbinary.input.motion.touch.action.LeftTouchInputToGameKeyEventAction')
ReleaseTouchInputToGameKeyEventAction = java_lazy('org.allbinary.input.motion.touch.action.ReleaseTouchInputToGameKeyEventAction')
RightTouchInputToGameKeyEventAction = java_lazy('org.allbinary.input.motion.touch.action.RightTouchInputToGameKeyEventAction')
UpTouchInputToGameKeyEventAction = java_lazy('org.allbinary.input.motion.touch.action.UpTouchInputToGameKeyEventAction')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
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
CompleteMotionGestureInputToGameMotionGestureInput.__index = CompleteMotionGestureInputToGameMotionGestureInput
CompleteMotionGestureInputToGameMotionGestureInput.className = 'CompleteMotionGestureInputToGameMotionGestureInput'
CompleteMotionGestureInputToGameMotionGestureInput.javaClassName = 'org.allbinary.input.motion.CompleteMotionGestureInputToGameMotionGestureInput'
CompleteMotionGestureInputToGameMotionGestureInput._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
CompleteMotionGestureInputToGameMotionGestureInput._jinit = (self) ->
  CompleteMotionGestureInputToGameMotionGestureInput._init_fields(self)
  return self
CompleteMotionGestureInputToGameMotionGestureInput.new = ->
  return CompleteMotionGestureInputToGameMotionGestureInput._jinit(setmetatable({}, CompleteMotionGestureInputToGameMotionGestureInput))
CompleteMotionGestureInputToGameMotionGestureInput.getInstance = ->
  return CompleteMotionGestureInputToGameMotionGestureInput.instance_f
CompleteMotionGestureInputToGameMotionGestureInput.init = =>
  commonStrings = CommonStrings.getInstance()
  jm_fn_3 = ->
    PreLogUtil.put('Compound Motion Gestures', self, commonStrings.INIT)
    motionGestureConfiguration = MotionGestureConfigurationFactory.getInstance()
    touchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
    list = BasicArrayListD.new()
    list\add(touchMotionGestureFactory.DIAGONAL_DOWN_LEFT)
    motionGestureConfiguration\addMotionGestureAction(list, DiagonalDownLeftTouchInputToGameKeyEventAction.getInstance())
    list = BasicArrayListD.new()
    list\add(touchMotionGestureFactory.DIAGONAL_DOWN_RIGHT)
    motionGestureConfiguration\addMotionGestureAction(list, DiagonalDownRightTouchInputToGameKeyEventAction.getInstance())
    list = BasicArrayListD.new()
    list\add(touchMotionGestureFactory.DIAGONAL_UP_LEFT)
    motionGestureConfiguration\addMotionGestureAction(list, DiagonalUpLeftTouchInputToGameKeyEventAction.getInstance())
    list = BasicArrayListD.new()
    list\add(touchMotionGestureFactory.DIAGONAL_UP_RIGHT)
    motionGestureConfiguration\addMotionGestureAction(list, DiagonalUpRightTouchInputToGameKeyEventAction.getInstance())
    list = BasicArrayListD.new()
    list\add(touchMotionGestureFactory.LEFT)
    motionGestureConfiguration\addMotionGestureAction(list, LeftTouchInputToGameKeyEventAction.getInstance())
    list = BasicArrayListD.new()
    list\add(touchMotionGestureFactory.RIGHT)
    motionGestureConfiguration\addMotionGestureAction(list, RightTouchInputToGameKeyEventAction.getInstance())
    list = BasicArrayListD.new()
    list\add(touchMotionGestureFactory.DOWN)
    motionGestureConfiguration\addMotionGestureAction(list, DownTouchInputToGameKeyEventAction.getInstance())
    list = BasicArrayListD.new()
    list\add(touchMotionGestureFactory.UP)
    motionGestureConfiguration\addMotionGestureAction(list, UpTouchInputToGameKeyEventAction.getInstance())
    list = BasicArrayListD.new()
    list\add(touchMotionGestureFactory.RELEASED)
    motionGestureConfiguration\addMotionGestureAction(list, ReleaseTouchInputToGameKeyEventAction.getInstance())
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.INIT, e)
  if not try_ok
    error(try_error, 0)
  return
CompleteMotionGestureInputToGameMotionGestureInput.instance_f = CompleteMotionGestureInputToGameMotionGestureInput.new()
return CompleteMotionGestureInputToGameMotionGestureInput

