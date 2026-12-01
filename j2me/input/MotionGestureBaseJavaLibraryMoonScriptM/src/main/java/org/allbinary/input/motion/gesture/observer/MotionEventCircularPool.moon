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
MotionEventCircularPool = {}
package.loaded['org.allbinary.input.motion.gesture.observer.MotionEventCircularPool'] = MotionEventCircularPool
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
InputFactory = java_lazy('org.allbinary.game.input.InputFactory')
MotionGestureInput = java_lazy('org.allbinary.input.motion.gesture.MotionGestureInput')
TouchMotionGestureFactory = java_lazy('org.allbinary.input.motion.gesture.TouchMotionGestureFactory')
AllBinaryEventCircularPool = java_lazy('org.allbinary.logic.util.event.AllBinaryEventCircularPool')
MotionEventFactory = java_lazy('org.allbinary.input.motion.gesture.observer.MotionEventFactory')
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
MotionEventCircularPool.__index = MotionEventCircularPool
MotionEventCircularPool.className = 'MotionEventCircularPool'
MotionEventCircularPool.javaClassName = 'org.allbinary.input.motion.gesture.observer.MotionEventCircularPool'
MotionEventCircularPool._init_fields = =>
  self.MIN = TouchMotionGestureFactory.getInstance().LAST_MOTION\getId()
  self.eventPool = AllBinaryEventCircularPool.new((InputFactory.getInstance().MAX - 1) - self.MIN)
  return
MotionEventCircularPool.createPool = (id) ->
  return MotionEventCircularPool.new(id)
MotionEventCircularPool._jinit = (self, id) ->
  MotionEventCircularPool._init_fields(self)
  self.eventPool\initAllBinaryEventCircularPool(MotionEventFactory.new(self.eventPool, id))
  return self
MotionEventCircularPool.new = (...) ->
  self = setmetatable({}, MotionEventCircularPool)
  MotionEventCircularPool._jinit(self, ...)
  return self
MotionEventCircularPool.getInstance = (motionGestureInput) =>
  return self.eventPool\getInstance(motionGestureInput\getId() - self.MIN)
return MotionEventCircularPool

