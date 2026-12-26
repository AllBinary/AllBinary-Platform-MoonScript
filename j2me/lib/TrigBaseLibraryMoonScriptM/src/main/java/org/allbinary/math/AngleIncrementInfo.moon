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
-- package org.allbinary.math
AngleIncrementInfo = {}
package.loaded['org.allbinary.math.AngleIncrementInfo'] = AngleIncrementInfo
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
JsType = java_lazy('jsinterop.annotations.JsType')
SmallIntegerSingletonFactory = java_lazy('org.allbinary.logic.math.SmallIntegerSingletonFactory')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
JsProperty = java_lazy('jsinterop.annotations.JsProperty')
JsMethod = java_lazy('jsinterop.annotations.JsMethod')
JsConstructor = java_lazy('jsinterop.annotations.JsConstructor')
AngleFactory = java_lazy('org.allbinary.math.AngleFactory')
FrameUtil = java_lazy('org.allbinary.math.FrameUtil')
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
AngleIncrementInfo.__index = AngleIncrementInfo
AngleIncrementInfo.className = 'AngleIncrementInfo'
AngleIncrementInfo.javaClassName = 'org.allbinary.math.AngleIncrementInfo'
AngleIncrementInfo._init_fields = =>
  if self.angleIncrement_pAngleIncrementInfo == nil
    self.angleIncrement_pAngleIncrementInfo = 0
  if self.DOWN_FRAME == nil
    self.DOWN_FRAME = nil
  if self.UP_FRAME == nil
    self.UP_FRAME = nil
  if self.LEFT_FRAME == nil
    self.LEFT_FRAME = nil
  if self.RIGHT_FRAME == nil
    self.RIGHT_FRAME = nil
  self.frameUtil_pAngleIncrementInfo = FrameUtil.getInstance()
  return
AngleIncrementInfo._jinit = (self, angleIncrement) ->
  AngleIncrementInfo._init_fields(self)
  self.angleIncrement_pAngleIncrementInfo = angleIncrement
  angleFactory = AngleFactory.getInstance()
  smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
  self.DOWN_FRAME = smallIntegerSingletonFactory\getAt(java_idiv(angleFactory.DOWN\getValue(), self.angleIncrement_pAngleIncrementInfo))
  self.UP_FRAME = smallIntegerSingletonFactory\getAt(angleFactory.UP\getValue())
  self.LEFT_FRAME = smallIntegerSingletonFactory\getAt(java_idiv(angleFactory.LEFT\getValue(), self.angleIncrement_pAngleIncrementInfo))
  self.RIGHT_FRAME = smallIntegerSingletonFactory\getAt(java_idiv(angleFactory.RIGHT\getValue(), self.angleIncrement_pAngleIncrementInfo))
  return self
AngleIncrementInfo.new = (...) ->
  self = setmetatable({}, AngleIncrementInfo)
  AngleIncrementInfo._jinit(self, ...)
  return self
AngleIncrementInfo.getFrameAngle = (frame) =>
  return self.frameUtil_pAngleIncrementInfo\getFrameAngle(frame, self.angleIncrement_pAngleIncrementInfo)
AngleIncrementInfo.getAngleIncrement = =>
  return self.angleIncrement_pAngleIncrementInfo
AngleIncrementInfo.toString = =>
  return require('allbinary_java').to_string(StringMaker.new()\append(AngleIncrementInfo.INCREMENT)\appendshort(self.angleIncrement_pAngleIncrementInfo))
AngleIncrementInfo.__tostring = (self) ->
  return self\toString()
AngleIncrementInfo.getClosestGeneralDirection = (angle) =>
  closestDirection = SmallIntegerSingletonFactory.getInstance()\getAt(360)
  if (((require('allbinary_java').number_value(self.UP_FRAME, 'intValue') - angle) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) < (((require('allbinary_java').number_value(closestDirection, 'intValue') - angle) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    closestDirection = self.UP_FRAME
  if (((require('allbinary_java').number_value(self.DOWN_FRAME, 'intValue') - angle) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) < (((require('allbinary_java').number_value(closestDirection, 'intValue') - angle) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    closestDirection = self.DOWN_FRAME
  if (((require('allbinary_java').number_value(self.LEFT_FRAME, 'intValue') - angle) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) < (((require('allbinary_java').number_value(closestDirection, 'intValue') - angle) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    closestDirection = self.LEFT_FRAME
  if (((require('allbinary_java').number_value(self.RIGHT_FRAME, 'intValue') - angle) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) < (((require('allbinary_java').number_value(closestDirection, 'intValue') - angle) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    closestDirection = self.RIGHT_FRAME
  return require('allbinary_java').number_value(closestDirection, 'intValue')
AngleIncrementInfo.INCREMENT = 'Inc: '
return AngleIncrementInfo

