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
NullCompleteMotionGestureReceiver = {}
package.loaded['org.allbinary.input.motion.gesture.observer.NullCompleteMotionGestureReceiver'] = NullCompleteMotionGestureReceiver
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
CompleteMotionGestureListenerInterface = require('org.allbinary.input.motion.gesture.observer.CompleteMotionGestureListenerInterface')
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
NullCompleteMotionGestureReceiver.__index = NullCompleteMotionGestureReceiver
NullCompleteMotionGestureReceiver.className = 'NullCompleteMotionGestureReceiver'
NullCompleteMotionGestureReceiver.javaClassName = 'org.allbinary.input.motion.gesture.observer.NullCompleteMotionGestureReceiver'
NullCompleteMotionGestureReceiver.java_implements = ' CompleteMotionGestureListenerInterface '
NullCompleteMotionGestureReceiver.java_interfaces = ->
  return {CompleteMotionGestureListenerInterface}
NullCompleteMotionGestureReceiver._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
NullCompleteMotionGestureReceiver._jinit = (self) ->
  NullCompleteMotionGestureReceiver._init_fields(self)
  commonStrings = CommonStrings.getInstance()
  self.logUtil\putF('Null Gesture Reciever', self, commonStrings.CONSTRUCTOR)
  return self
NullCompleteMotionGestureReceiver.new = (...) ->
  self = setmetatable({}, NullCompleteMotionGestureReceiver)
  NullCompleteMotionGestureReceiver._jinit(self, ...)
  return self
NullCompleteMotionGestureReceiver.onMotionGestureCompleted = (list) =>
  return
return NullCompleteMotionGestureReceiver

