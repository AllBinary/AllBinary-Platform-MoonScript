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
-- package org.allbinary.input
TouchJ2ME = {}
package.loaded['org.allbinary.input.TouchJ2ME'] = TouchJ2ME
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
AllMotionRecognizer = java_lazy('org.allbinary.input.motion.AllMotionRecognizer')
BasicMotionGesturesHandler = java_lazy('org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler')
GameMotionGestureListener = java_lazy('org.allbinary.input.motion.gesture.observer.GameMotionGestureListener')
MotionGestureReceiveInterfaceFactory = java_lazy('org.allbinary.input.motion.gesture.observer.MotionGestureReceiveInterfaceFactory')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
TouchJ2ME.__index = TouchJ2ME
TouchJ2ME.className = 'TouchJ2ME'
TouchJ2ME.javaClassName = 'org.allbinary.input.TouchJ2ME'
TouchJ2ME._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.DEVICE_ID = 0
  self.motionRecognizer = AllMotionRecognizer.new()
  return
TouchJ2ME._jinit = (self) ->
  TouchJ2ME._init_fields(self)
  motionGesturesHandler = self.motionRecognizer\getMotionGestureRecognizer()\getMotionGesturesHandler()
  motionGesturesHandler\addListenerInterface(GameMotionGestureListener.new(MotionGestureReceiveInterfaceFactory.getInstance()))
  return self
TouchJ2ME.new = (...) ->
  self = setmetatable({}, TouchJ2ME)
  TouchJ2ME._jinit(self, ...)
  return self
TouchJ2ME.pointerDragged = (x, y) =>
  jm_fn_3 = ->
    self.motionRecognizer\processDraggedMotionEvent(x, y, self.DEVICE_ID, 0)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    self.logUtil\put(commonStrings.EXCEPTION, self, 'pointerDragged', e)
  return
TouchJ2ME.pointerPressed = (x, y) =>
  jm_fn_4 = ->
    self.motionRecognizer\processStartMotionEvent(x, y, self.DEVICE_ID, 0)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    self.logUtil\put(commonStrings.EXCEPTION, self, 'pointerPressed', e)
  return
TouchJ2ME.pointerReleased = (x, y) =>
  jm_fn_5 = ->
    self.motionRecognizer\processEndMotionEvent(x, y, self.DEVICE_ID, 0)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    self.logUtil\put(commonStrings.EXCEPTION, self, 'pointerReleased', e)
  return
return TouchJ2ME

