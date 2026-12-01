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
-- package org.allbinary.input.motion.gesture
MotionGestureToMotionGestureActionAssociation = {}
package.loaded['org.allbinary.input.motion.gesture.MotionGestureToMotionGestureActionAssociation'] = MotionGestureToMotionGestureActionAssociation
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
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
MotionGestureToMotionGestureActionAssociation.__index = MotionGestureToMotionGestureActionAssociation
MotionGestureToMotionGestureActionAssociation.className = 'MotionGestureToMotionGestureActionAssociation'
MotionGestureToMotionGestureActionAssociation.javaClassName = 'org.allbinary.input.motion.gesture.MotionGestureToMotionGestureActionAssociation'
MotionGestureToMotionGestureActionAssociation._init_fields = =>
  if self.list == nil
    self.list = nil
  if self.motionGestureAction == nil
    self.motionGestureAction = nil
  return
MotionGestureToMotionGestureActionAssociation._jinit = (self, list, commandAction) ->
  MotionGestureToMotionGestureActionAssociation._init_fields(self)
  self.list = list
  self.motionGestureAction = commandAction
  return self
MotionGestureToMotionGestureActionAssociation.new = (...) ->
  self = setmetatable({}, MotionGestureToMotionGestureActionAssociation)
  MotionGestureToMotionGestureActionAssociation._jinit(self, ...)
  return self
MotionGestureToMotionGestureActionAssociation.getMotionGesture = =>
  return self.list
MotionGestureToMotionGestureActionAssociation.setMotionGestures = (list) =>
  self.list = list
  return
MotionGestureToMotionGestureActionAssociation.getCommandAction = =>
  return self.motionGestureAction
MotionGestureToMotionGestureActionAssociation.setMotionGestureAction = (commandAction) =>
  self.motionGestureAction = commandAction
  return
MotionGestureToMotionGestureActionAssociation.isMotionGestureArrayEquals = (aList) =>
  size = aList\size()
  if not rawequal(self.list\size(), size)
    return false
  for i = size - 1, 0, -1
    if not rawequal(aList.objectArray[i + 1], self.list.objectArray[i + 1])
      return false
  return true
return MotionGestureToMotionGestureActionAssociation

