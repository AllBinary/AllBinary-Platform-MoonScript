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
-- package org.allbinary.input.gyro
OrientationMotionGestureFactory = {}
package.loaded['org.allbinary.input.gyro.OrientationMotionGestureFactory'] = OrientationMotionGestureFactory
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
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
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
OrientationMotionGestureFactory.__index = OrientationMotionGestureFactory
OrientationMotionGestureFactory.className = 'OrientationMotionGestureFactory'
OrientationMotionGestureFactory.javaClassName = 'org.allbinary.input.gyro.OrientationMotionGestureFactory'
OrientationMotionGestureFactory._init_fields = =>
  if self.LEFT == nil
    self.LEFT = nil
  if self.RIGHT == nil
    self.RIGHT = nil
  if self.UP == nil
    self.UP = nil
  if self.DOWN == nil
    self.DOWN = nil
  if self.ROLL_LEFT == nil
    self.ROLL_LEFT = nil
  if self.ROLL_RIGHT == nil
    self.ROLL_RIGHT = nil
  return
OrientationMotionGestureFactory.getInstance = ->
  if rawequal(OrientationMotionGestureFactory.instance_f, NullUtil.getInstance().NULL_OBJECT)
    OrientationMotionGestureFactory.instance_f = OrientationMotionGestureFactory.new()
  return OrientationMotionGestureFactory.instance_f
OrientationMotionGestureFactory._jinit = (self) ->
  OrientationMotionGestureFactory._init_fields(self)
  MAX = InputFactory.getInstance().MAX
  self.LEFT = MotionGestureInput.new(MAX - 20, 'Left Orient')
  self.RIGHT = MotionGestureInput.new(MAX - 21, 'Right Orient')
  self.UP = MotionGestureInput.new(MAX - 22, 'Up Orient')
  self.DOWN = MotionGestureInput.new(MAX - 23, 'Down Orient')
  self.ROLL_LEFT = MotionGestureInput.new(MAX - 24, 'Roll Left')
  self.ROLL_RIGHT = MotionGestureInput.new(MAX - 25, 'Roll Right')
  return self
OrientationMotionGestureFactory.new = (...) ->
  self = setmetatable({}, OrientationMotionGestureFactory)
  OrientationMotionGestureFactory._jinit(self, ...)
  return self
OrientationMotionGestureFactory.instance_f = NullUtil.getInstance().NULL_OBJECT
return OrientationMotionGestureFactory

