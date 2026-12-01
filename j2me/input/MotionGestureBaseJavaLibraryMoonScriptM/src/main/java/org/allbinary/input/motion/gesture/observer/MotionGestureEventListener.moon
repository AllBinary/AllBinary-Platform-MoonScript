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
MotionGestureEventListener = {}
package.loaded['org.allbinary.input.motion.gesture.observer.MotionGestureEventListener'] = MotionGestureEventListener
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
BaseMotionGestureEventListener = require('org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener')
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
MotionGestureEventListener.__index = MotionGestureEventListener
MotionGestureEventListener.className = 'MotionGestureEventListener'
MotionGestureEventListener.javaClassName = 'org.allbinary.input.motion.gesture.observer.MotionGestureEventListener'
setmetatable(MotionGestureEventListener, {__index: BaseMotionGestureEventListener})
MotionGestureEventListener.java_interfaces = ->
  return {BaseMotionGestureEventListener}
MotionGestureEventListener.onPressedMotionGestureEvent = (ev) =>
  error('abstract method onPressedMotionGestureEvent')
  return
MotionGestureEventListener.onUpMotionGestureEvent = (ev) =>
  error('abstract method onUpMotionGestureEvent')
  return
MotionGestureEventListener.onDownMotionGestureEvent = (ev) =>
  error('abstract method onDownMotionGestureEvent')
  return
MotionGestureEventListener.onLeftMotionGestureEvent = (ev) =>
  error('abstract method onLeftMotionGestureEvent')
  return
MotionGestureEventListener.onRightMotionGestureEvent = (ev) =>
  error('abstract method onRightMotionGestureEvent')
  return
MotionGestureEventListener.onDiagonalDownRightMotionGestureEvent = (ev) =>
  error('abstract method onDiagonalDownRightMotionGestureEvent')
  return
MotionGestureEventListener.onDiagonalDownLeftMotionGestureEvent = (ev) =>
  error('abstract method onDiagonalDownLeftMotionGestureEvent')
  return
MotionGestureEventListener.onDiagonalUpRightMotionGestureEvent = (ev) =>
  error('abstract method onDiagonalUpRightMotionGestureEvent')
  return
MotionGestureEventListener.onDiagonalUpLeftMotionGestureEvent = (ev) =>
  error('abstract method onDiagonalUpLeftMotionGestureEvent')
  return
MotionGestureEventListener.released = (ev) =>
  error('abstract method released')
  return
return MotionGestureEventListener

