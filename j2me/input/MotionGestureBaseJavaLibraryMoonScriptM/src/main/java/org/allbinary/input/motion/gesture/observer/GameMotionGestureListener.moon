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
-- package org.allbinary.input.motion.gesture.observer
GameMotionGestureListener = {}
package.loaded['org.allbinary.input.motion.gesture.observer.GameMotionGestureListener'] = GameMotionGestureListener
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
MotionGestureInput = java_lazy('org.allbinary.input.motion.gesture.MotionGestureInput')
TouchMotionGestureFactory = java_lazy('org.allbinary.input.motion.gesture.TouchMotionGestureFactory')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
MotionGestureEventListener = require('org.allbinary.input.motion.gesture.observer.MotionGestureEventListener')
CompleteMotionGestureListenerInterface = java_lazy('org.allbinary.input.motion.gesture.observer.CompleteMotionGestureListenerInterface')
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
GameMotionGestureListener.__index = GameMotionGestureListener
GameMotionGestureListener.className = 'GameMotionGestureListener'
GameMotionGestureListener.javaClassName = 'org.allbinary.input.motion.gesture.observer.GameMotionGestureListener'
GameMotionGestureListener.java_implements = ' MotionGestureEventListener '
GameMotionGestureListener.java_interfaces = ->
  return {MotionGestureEventListener}
GameMotionGestureListener._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.motionGestureCollection = BasicArrayListD.new()
  self.touchGestureCollection = BasicArrayListD.new()
  if self.signed == nil
    self.signed = nil
  return
GameMotionGestureListener._jinit = (self, signed) ->
  GameMotionGestureListener._init_fields(self)
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
  self.signed = signed
  return self
GameMotionGestureListener.new = (...) ->
  self = setmetatable({}, GameMotionGestureListener)
  GameMotionGestureListener._jinit(self, ...)
  return self
GameMotionGestureListener.onEvent = (eventObject) =>
  ForcedLogUtil.log(self.commonStrings.NOT_IMPLEMENTED, self)
  return
GameMotionGestureListener.onUpMotionGestureEvent = (ev) =>
  self\onMotionGestureEvent(ev)
  return
GameMotionGestureListener.onDownMotionGestureEvent = (ev) =>
  self\onMotionGestureEvent(ev)
  return
GameMotionGestureListener.onLeftMotionGestureEvent = (ev) =>
  self\onMotionGestureEvent(ev)
  return
GameMotionGestureListener.onRightMotionGestureEvent = (ev) =>
  self\onMotionGestureEvent(ev)
  return
GameMotionGestureListener.onDiagonalDownRightMotionGestureEvent = (ev) =>
  self\onMotionGestureEvent(ev)
  return
GameMotionGestureListener.onDiagonalDownLeftMotionGestureEvent = (ev) =>
  self\onMotionGestureEvent(ev)
  return
GameMotionGestureListener.onDiagonalUpRightMotionGestureEvent = (ev) =>
  self\onMotionGestureEvent(ev)
  return
GameMotionGestureListener.onDiagonalUpLeftMotionGestureEvent = (ev) =>
  self\onMotionGestureEvent(ev)
  return
GameMotionGestureListener.onPressedMotionGestureEvent = (ev) =>
  self.touchGestureCollection\add(ev\getMotionGesture())
  return
GameMotionGestureListener.released = (ev) =>
  jm_fn_3 = ->
    self.touchGestureCollection\add(ev\getMotionGesture())
    self.signed\onMotionGestureCompleted(self.touchGestureCollection)
    self.touchGestureCollection\clear()
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    stringBuffer = StringMaker.new()
    stringBuffer\append(self.commonStrings.EXCEPTION_LABEL)
    stringBuffer\append(StringUtil.getInstance()\toString(ev\getMotionGesture()))
    self.logUtil\put(tostring(stringBuffer), self, 'release', e)
  return
GameMotionGestureListener.onScrolledMotionGestureEvent = (motionGestureEvent) =>
  return
GameMotionGestureListener.onMotionGestureEvent = (ev) =>
  jm_fn_4 = ->
    motionGestureInput = ev\getMotionGesture()
    if rawequal(motionGestureInput, TouchMotionGestureFactory.getInstance().PRESSED)
      self\onPressedMotionGestureEvent(ev)
    elseif rawequal(motionGestureInput, TouchMotionGestureFactory.getInstance().RELEASED)
      self\released(ev)
    else
      self.motionGestureCollection\add(motionGestureInput)
      self.signed\onMotionGestureCompleted(self.motionGestureCollection)
      self.motionGestureCollection\clear()
      self.touchGestureCollection\clear()
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    stringBuffer = StringMaker.new()
    stringBuffer\append(self.commonStrings.EXCEPTION_LABEL)
    stringBuffer\append(StringUtil.getInstance()\toString(ev\getMotionGesture()))
    self.logUtil\put(tostring(stringBuffer), self, 'onMotionGestureEvent', e)
  return
return GameMotionGestureListener

