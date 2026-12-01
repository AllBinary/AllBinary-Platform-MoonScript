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
-- package org.allbinary.input.motion
CompleteMotionGestureInputToGameMotionGestureInput = {}
package.loaded['org.allbinary.input.motion.CompleteMotionGestureInputToGameMotionGestureInput'] = CompleteMotionGestureInputToGameMotionGestureInput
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
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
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
CompleteMotionGestureInputToGameMotionGestureInput.__index = CompleteMotionGestureInputToGameMotionGestureInput
CompleteMotionGestureInputToGameMotionGestureInput.className = 'CompleteMotionGestureInputToGameMotionGestureInput'
CompleteMotionGestureInputToGameMotionGestureInput.javaClassName = 'org.allbinary.input.motion.CompleteMotionGestureInputToGameMotionGestureInput'
CompleteMotionGestureInputToGameMotionGestureInput._init_fields = =>
  self.commonStrings = CommonStrings.getInstance()
  return
CompleteMotionGestureInputToGameMotionGestureInput._jinit = (self) ->
  CompleteMotionGestureInputToGameMotionGestureInput._init_fields(self)
  return self
CompleteMotionGestureInputToGameMotionGestureInput.new = ->
  return CompleteMotionGestureInputToGameMotionGestureInput._jinit(setmetatable({}, CompleteMotionGestureInputToGameMotionGestureInput))
CompleteMotionGestureInputToGameMotionGestureInput.getInstance = ->
  return CompleteMotionGestureInputToGameMotionGestureInput.instance_f
CompleteMotionGestureInputToGameMotionGestureInput.init = =>
  PreLogUtil.put('No Touch Button = No Compound Motion Gestures', self, self.commonStrings.INIT)
  return
CompleteMotionGestureInputToGameMotionGestureInput.instance_f = CompleteMotionGestureInputToGameMotionGestureInput.new()
return CompleteMotionGestureInputToGameMotionGestureInput

