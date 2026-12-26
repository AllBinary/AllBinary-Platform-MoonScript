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
TouchMotionGestureFactory = {}
package.loaded['org.allbinary.input.motion.gesture.TouchMotionGestureFactory'] = TouchMotionGestureFactory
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
InputFactory = java_lazy('org.allbinary.game.input.InputFactory')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
MotionGestureInput = java_lazy('org.allbinary.input.motion.gesture.MotionGestureInput')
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
TouchMotionGestureFactory.__index = TouchMotionGestureFactory
TouchMotionGestureFactory.className = 'TouchMotionGestureFactory'
TouchMotionGestureFactory.javaClassName = 'org.allbinary.input.motion.gesture.TouchMotionGestureFactory'
TouchMotionGestureFactory._init_fields = =>
  if self.LEFT == nil
    self.LEFT = nil
  if self.RIGHT == nil
    self.RIGHT = nil
  if self.UP == nil
    self.UP = nil
  if self.DOWN == nil
    self.DOWN = nil
  if self.PRESSED == nil
    self.PRESSED = nil
  if self.RELEASED == nil
    self.RELEASED = nil
  if self.DIAGONAL_DOWN_RIGHT == nil
    self.DIAGONAL_DOWN_RIGHT = nil
  if self.DIAGONAL_DOWN_LEFT == nil
    self.DIAGONAL_DOWN_LEFT = nil
  if self.DIAGONAL_UP_RIGHT == nil
    self.DIAGONAL_UP_RIGHT = nil
  if self.DIAGONAL_UP_LEFT == nil
    self.DIAGONAL_UP_LEFT = nil
  if self.SCROLL_UP == nil
    self.SCROLL_UP = nil
  if self.SCROLL_DOWN == nil
    self.SCROLL_DOWN = nil
  if self.NO_MOTION == nil
    self.NO_MOTION = nil
  if self.LAST_MOTION == nil
    self.LAST_MOTION = nil
  return
TouchMotionGestureFactory.getInstance = ->
  if rawequal(TouchMotionGestureFactory.instance_f, NullUtil.getInstance().NULL_OBJECT)
    TouchMotionGestureFactory.instance_f = TouchMotionGestureFactory.new()
  return TouchMotionGestureFactory.instance_f
TouchMotionGestureFactory._jinit = (self) ->
  TouchMotionGestureFactory._init_fields(self)
  MAX = InputFactory.getInstance().MAX
  self.LEFT = MotionGestureInput.new((((MAX - 3) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 'Left Touch')
  self.RIGHT = MotionGestureInput.new((((MAX - 4) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 'Right Touch')
  self.UP = MotionGestureInput.new((((MAX - 5) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 'Up Touch')
  self.DOWN = MotionGestureInput.new((((MAX - 6) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 'Down Touch')
  self.PRESSED = MotionGestureInput.new((((MAX - 7) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 'Screen Press')
  self.RELEASED = MotionGestureInput.new((((MAX - 8) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 'Released')
  self.DIAGONAL_DOWN_RIGHT = MotionGestureInput.new((((MAX - 9) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 'Diagonal Dn R')
  self.DIAGONAL_DOWN_LEFT = MotionGestureInput.new((((MAX - 10) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 'Diagonal Dn L')
  self.DIAGONAL_UP_RIGHT = MotionGestureInput.new((((MAX - 11) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 'Diagonal Up R')
  self.DIAGONAL_UP_LEFT = MotionGestureInput.new((((MAX - 12) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 'Diagonal Up L')
  self.SCROLL_UP = MotionGestureInput.new((((MAX - 13) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 'Scroll Up')
  self.SCROLL_DOWN = MotionGestureInput.new((((MAX - 14) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 'Scroll Down')
  self.NO_MOTION = MotionGestureInput.new((((MAX - 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 'No Motion')
  self.LAST_MOTION = MotionGestureInput.new((((MAX - 19) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 'Last Motion')
  return self
TouchMotionGestureFactory.new = (...) ->
  self = setmetatable({}, TouchMotionGestureFactory)
  TouchMotionGestureFactory._jinit(self, ...)
  return self
TouchMotionGestureFactory.instance_f = NullUtil.getInstance().NULL_OBJECT
return TouchMotionGestureFactory

