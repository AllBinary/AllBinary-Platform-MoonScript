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
MotionEventFactory = {}
package.loaded['org.allbinary.input.motion.gesture.observer.MotionEventFactory'] = MotionEventFactory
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
Input = java_lazy('org.allbinary.game.input.Input')
InputFactory = java_lazy('org.allbinary.game.input.InputFactory')
MotionGestureInput = java_lazy('org.allbinary.input.motion.gesture.MotionGestureInput')
TouchMotionGestureFactory = java_lazy('org.allbinary.input.motion.gesture.TouchMotionGestureFactory')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
AllBinaryEventObjectFactoryInterface = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObjectFactoryInterface')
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
MotionEventFactory.__index = MotionEventFactory
MotionEventFactory.className = 'MotionEventFactory'
MotionEventFactory.javaClassName = 'org.allbinary.input.motion.gesture.observer.MotionEventFactory'
MotionEventFactory.java_implements = ' AllBinaryEventObjectFactoryInterface '
MotionEventFactory.java_interfaces = ->
  return {AllBinaryEventObjectFactoryInterface}
MotionEventFactory._init_fields = =>
  if self.source == nil
    self.source = nil
  if self.id == nil
    self.id = 0
  return
MotionEventFactory._jinit = (self, source, id) ->
  MotionEventFactory._init_fields(self)
  self.source = source
  self.id = id
  MotionEventFactory.index = TouchMotionGestureFactory.getInstance().LAST_MOTION\getId()
  return self
MotionEventFactory.new = (...) ->
  self = setmetatable({}, MotionEventFactory)
  MotionEventFactory._jinit(self, ...)
  return self
MotionEventFactory.getInstance = =>
  inputFactory = InputFactory.getInstance()
  jm_fn_3 = ->
    value = MotionEventFactory.index
    MotionEventFactory.index = value + 1
    return value
  input = inputFactory\getInstanceById((jm_fn_3)())
  if rawequal(input, inputFactory.NO_INPUT)
    return MotionGestureEvent.new(self.source, self.id, TouchMotionGestureFactory.getInstance().NO_MOTION)
  else
    return MotionGestureEvent.new(self.source, self.id, input)
  return
MotionEventFactory.index = 0
return MotionEventFactory

