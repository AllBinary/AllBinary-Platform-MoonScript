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
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.INIT, e)
  return
CompleteMotionGestureInputToGameMotionGestureInput.instance_f = CompleteMotionGestureInputToGameMotionGestureInput.new()
return CompleteMotionGestureInputToGameMotionGestureInput

