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
-- package org.allbinary.input.motion.button
CancelTouchButtonInputFactory = {}
package.loaded['org.allbinary.input.motion.button.CancelTouchButtonInputFactory'] = CancelTouchButtonInputFactory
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
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
BasicTouchInputFactory = java_lazy('org.allbinary.input.motion.button.BasicTouchInputFactory')
TouchButtonInput = java_lazy('org.allbinary.input.motion.button.TouchButtonInput')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
CancelTouchButtonInputFactory.__index = CancelTouchButtonInputFactory
CancelTouchButtonInputFactory.className = 'CancelTouchButtonInputFactory'
CancelTouchButtonInputFactory.javaClassName = 'org.allbinary.input.motion.button.CancelTouchButtonInputFactory'
CancelTouchButtonInputFactory._init_fields = =>
  self.cancelInputArray = java_new_array(nil, InputFactory.getInstance().MAX)
  return
CancelTouchButtonInputFactory.getInstance = ->
  if rawequal(CancelTouchButtonInputFactory.instance_f, NullUtil.getInstance().NULL_OBJECT)
    CancelTouchButtonInputFactory.instance_f = CancelTouchButtonInputFactory.new()
  return CancelTouchButtonInputFactory.instance_f
CancelTouchButtonInputFactory._jinit = (self) ->
  CancelTouchButtonInputFactory._init_fields(self)
  basicTouchInputFactory = BasicTouchInputFactory.getInstance()
  for index = (self.cancelInputArray.n or (#self.cancelInputArray)) - 1, 0, -1
    self.cancelInputArray[index + 1] = basicTouchInputFactory.NONE
  self.cancelInputArray[basicTouchInputFactory.UP\getSourceId() + 1] = basicTouchInputFactory.DOWN
  self.cancelInputArray[basicTouchInputFactory.DOWN\getSourceId() + 1] = basicTouchInputFactory.UP
  self.cancelInputArray[basicTouchInputFactory.LEFT\getSourceId() + 1] = basicTouchInputFactory.RIGHT
  self.cancelInputArray[basicTouchInputFactory.RIGHT\getSourceId() + 1] = basicTouchInputFactory.LEFT
  return self
CancelTouchButtonInputFactory.new = (...) ->
  self = setmetatable({}, CancelTouchButtonInputFactory)
  CancelTouchButtonInputFactory._jinit(self, ...)
  return self
CancelTouchButtonInputFactory.getCancel = (touchButtonInput) =>
  return self.cancelInputArray[touchButtonInput\getSourceId() + 1]
CancelTouchButtonInputFactory.instance_f = NullUtil.getInstance().NULL_OBJECT
return CancelTouchButtonInputFactory

