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
-- package org.allbinary.game.input.motion.action
NoCompleteMotionGestureInputEventListener = {}
package.loaded['org.allbinary.game.input.motion.action.NoCompleteMotionGestureInputEventListener'] = NoCompleteMotionGestureInputEventListener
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
CompleteMotionGestureInputEvent = java_lazy('org.allbinary.game.input.CompleteMotionGestureInputEvent')
CompleteMotionGestureInputEventListenerInterface = java_lazy('org.allbinary.game.input.CompleteMotionGestureInputEventListenerInterface')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
EventStrings = java_lazy('org.allbinary.logic.util.event.EventStrings')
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
NoCompleteMotionGestureInputEventListener.__index = NoCompleteMotionGestureInputEventListener
NoCompleteMotionGestureInputEventListener.className = 'NoCompleteMotionGestureInputEventListener'
NoCompleteMotionGestureInputEventListener.javaClassName = 'org.allbinary.game.input.motion.action.NoCompleteMotionGestureInputEventListener'
NoCompleteMotionGestureInputEventListener.java_implements = ' CompleteMotionGestureInputEventListenerInterface '
NoCompleteMotionGestureInputEventListener.java_interfaces = ->
  return {CompleteMotionGestureInputEventListenerInterface}
NoCompleteMotionGestureInputEventListener._jinit = (self) ->
  return self
NoCompleteMotionGestureInputEventListener.new = (...) ->
  self = setmetatable({}, NoCompleteMotionGestureInputEventListener)
  NoCompleteMotionGestureInputEventListener._jinit(self, ...)
  return self
NoCompleteMotionGestureInputEventListener.onEvent = (eventObject) =>
  ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
  return
NoCompleteMotionGestureInputEventListener.onCompleteMotionGestureInputEvent = (completeMotionGestureInputEvent) =>
  return
NoCompleteMotionGestureInputEventListener.getInstance = ->
  return NoCompleteMotionGestureInputEventListener.instance_f
NoCompleteMotionGestureInputEventListener.instance_f = NoCompleteMotionGestureInputEventListener.new()
return NoCompleteMotionGestureInputEventListener

