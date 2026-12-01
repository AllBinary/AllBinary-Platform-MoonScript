-- Generated Code Do Not Modify
-- package org.allbinary.game.input
CompleteMotionGestureInputEventListener = {}
package.loaded['org.allbinary.game.input.CompleteMotionGestureInputEventListener'] = CompleteMotionGestureInputEventListener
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
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
CompleteMotionGestureInputEventListenerInterface = require('org.allbinary.game.input.CompleteMotionGestureInputEventListenerInterface')
CompleteMotionGestureInputEvent = java_lazy('org.allbinary.game.input.CompleteMotionGestureInputEvent')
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
CompleteMotionGestureInputEventListener.__index = CompleteMotionGestureInputEventListener
CompleteMotionGestureInputEventListener.className = 'CompleteMotionGestureInputEventListener'
CompleteMotionGestureInputEventListener.javaClassName = 'org.allbinary.game.input.CompleteMotionGestureInputEventListener'
CompleteMotionGestureInputEventListener.java_implements = ' CompleteMotionGestureInputEventListenerInterface '
CompleteMotionGestureInputEventListener.java_interfaces = ->
  return {CompleteMotionGestureInputEventListenerInterface}
CompleteMotionGestureInputEventListener._jinit = (self) ->
  return self
CompleteMotionGestureInputEventListener.new = ->
  return CompleteMotionGestureInputEventListener._jinit(setmetatable({}, CompleteMotionGestureInputEventListener))
CompleteMotionGestureInputEventListener.onEvent = (eventObject) =>
  return
CompleteMotionGestureInputEventListener.onCompleteMotionGestureInputEvent = (completeMotionGestureInputEvent) =>
  return
return CompleteMotionGestureInputEventListener

