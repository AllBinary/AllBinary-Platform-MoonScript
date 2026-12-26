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
-- package org.allbinary.input.automation.module
MotionRectangleConstraints = {}
package.loaded['org.allbinary.input.automation.module.MotionRectangleConstraints'] = MotionRectangleConstraints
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
Dimension = java_lazy('java.awt.Dimension')
Rectangle = java_lazy('java.awt.Rectangle')
BufferedImage = java_lazy('java.awt.image.BufferedImage')
MotionRectangleConstraintsInterface = java_lazy('org.allbinary.media.image.comparison.motion.MotionRectangleConstraintsInterface')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
MotionRectangleConstraints.__index = MotionRectangleConstraints
MotionRectangleConstraints.className = 'MotionRectangleConstraints'
MotionRectangleConstraints.javaClassName = 'org.allbinary.input.automation.module.MotionRectangleConstraints'
MotionRectangleConstraints.java_implements = ' MotionRectangleConstraintsInterface '
MotionRectangleConstraints.java_interfaces = ->
  return {MotionRectangleConstraintsInterface}
MotionRectangleConstraints._init_fields = =>
  if self.minDimension_pMotionRectangleConstraints == nil
    self.minDimension_pMotionRectangleConstraints = nil
  if self.maxDimension_pMotionRectangleConstraints == nil
    self.maxDimension_pMotionRectangleConstraints = nil
  if self.maxMotionRectangles_pMotionRectangleConstraints == nil
    self.maxMotionRectangles_pMotionRectangleConstraints = 0
  if self.minArea_pMotionRectangleConstraints == nil
    self.minArea_pMotionRectangleConstraints = 0
  return
MotionRectangleConstraints._jinit = (self) ->
  MotionRectangleConstraints._init_fields(self)
  return self
MotionRectangleConstraints.new = (...) ->
  self = setmetatable({}, MotionRectangleConstraints)
  MotionRectangleConstraints._jinit(self, ...)
  return self
MotionRectangleConstraints.getMinDimension = =>
  return self.minDimension_pMotionRectangleConstraints
MotionRectangleConstraints.getMaxDimension = =>
  return self.maxDimension_pMotionRectangleConstraints
MotionRectangleConstraints.isTooSmall = (rectangle) =>
  if rectangle.width < self\getMinDimension().width or rectangle.height < self\getMinDimension().height
    return true
  else
    return false
  return
MotionRectangleConstraints.isAreaTooSmall = (rectangle) =>
  if rectangle.width * rectangle.height < self\getMinArea()
    return true
  else
    return false
  return
MotionRectangleConstraints.isTooBig = (rectangle) =>
  if rectangle.width > self\getMaxDimension().width or rectangle.height > self\getMaxDimension().height
    return true
  else
    return false
  return
MotionRectangleConstraints.isValid = (frame, bufferedImage, rectangle) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
MotionRectangleConstraints.setMinDimension = (minDimension) =>
  self.minDimension_pMotionRectangleConstraints = minDimension
  return
MotionRectangleConstraints.setMaxDimension = (maxDimension) =>
  self.maxDimension_pMotionRectangleConstraints = maxDimension
  return
MotionRectangleConstraints.getMaxMotionRectangles = =>
  return self.maxMotionRectangles_pMotionRectangleConstraints
MotionRectangleConstraints.setMaxMotionRectangles = (maxMotionRectangles) =>
  self.maxMotionRectangles_pMotionRectangleConstraints = maxMotionRectangles
  return
MotionRectangleConstraints.getMinArea = =>
  return self.minArea_pMotionRectangleConstraints
MotionRectangleConstraints.setMinArea = (minArea) =>
  self.minArea_pMotionRectangleConstraints = minArea
  return
return MotionRectangleConstraints

