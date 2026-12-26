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
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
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
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
MotionGestureToMotionGestureActionAssociation.__index = MotionGestureToMotionGestureActionAssociation
MotionGestureToMotionGestureActionAssociation.className = 'MotionGestureToMotionGestureActionAssociation'
MotionGestureToMotionGestureActionAssociation.javaClassName = 'org.allbinary.input.motion.gesture.MotionGestureToMotionGestureActionAssociation'
MotionGestureToMotionGestureActionAssociation._init_fields = =>
  if self.list_pMotionGestureToMotionGestureActionAssociation == nil
    self.list_pMotionGestureToMotionGestureActionAssociation = nil
  if self.motionGestureAction_pMotionGestureToMotionGestureActionAssociation == nil
    self.motionGestureAction_pMotionGestureToMotionGestureActionAssociation = nil
  return
MotionGestureToMotionGestureActionAssociation._jinit = (self, list, commandAction) ->
  MotionGestureToMotionGestureActionAssociation._init_fields(self)
  self.list_pMotionGestureToMotionGestureActionAssociation = list
  self.motionGestureAction_pMotionGestureToMotionGestureActionAssociation = commandAction
  return self
MotionGestureToMotionGestureActionAssociation.new = (...) ->
  self = setmetatable({}, MotionGestureToMotionGestureActionAssociation)
  MotionGestureToMotionGestureActionAssociation._jinit(self, ...)
  return self
MotionGestureToMotionGestureActionAssociation.getMotionGesture = =>
  return self.list_pMotionGestureToMotionGestureActionAssociation
MotionGestureToMotionGestureActionAssociation.setMotionGestures = (list) =>
  self.list_pMotionGestureToMotionGestureActionAssociation = list
  return
MotionGestureToMotionGestureActionAssociation.getCommandAction = =>
  return self.motionGestureAction_pMotionGestureToMotionGestureActionAssociation
MotionGestureToMotionGestureActionAssociation.setMotionGestureAction = (commandAction) =>
  self.motionGestureAction_pMotionGestureToMotionGestureActionAssociation = commandAction
  return
MotionGestureToMotionGestureActionAssociation.isMotionGestureArrayEquals = (aList) =>
  size = aList\size()
  if not rawequal(self.list_pMotionGestureToMotionGestureActionAssociation\size(), size)
    return false
  for i = size - 1, 0, -1
    if not rawequal(aList.objectArray[i + 1], self.list_pMotionGestureToMotionGestureActionAssociation.objectArray[i + 1])
      return false
  return true
return MotionGestureToMotionGestureActionAssociation

