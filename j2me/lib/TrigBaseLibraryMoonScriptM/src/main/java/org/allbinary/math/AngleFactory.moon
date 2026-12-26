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
AngleFactory = {}
package.loaded['org.allbinary.math.AngleFactory'] = AngleFactory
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonPhoneStrings = java_lazy('org.allbinary.string.CommonPhoneStrings')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
JsMethod = java_lazy('jsinterop.annotations.JsMethod')
JsConstructor = java_lazy('jsinterop.annotations.JsConstructor')
JsProperty = java_lazy('jsinterop.annotations.JsProperty')
Angle = java_lazy('org.allbinary.math.Angle')
FrameUtil = java_lazy('org.allbinary.math.FrameUtil')
NamedAngle = java_lazy('org.allbinary.math.NamedAngle')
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
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
AngleFactory.__index = AngleFactory
AngleFactory.className = 'AngleFactory'
AngleFactory.javaClassName = 'org.allbinary.math.AngleFactory'
AngleFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.TOTAL_ANGLE = 360
  self.QUARTER_TOTAL_ANGLE = 90
  self.angleArray_pAngleFactory = java_new_array(nil, self.TOTAL_ANGLE)
  self.NEGATIVE_ONE_pAngleFactory = (((-(1)) + 0x8000 & 0xFFFF) - 0x8000)
  self.NOT_ANGLE = NamedAngle.new(self.NEGATIVE_ONE_pAngleFactory, CommonStrings.getInstance().EMPTY)
  if self.DOWN == nil
    self.DOWN = nil
  if self.UP == nil
    self.UP = nil
  if self.LEFT == nil
    self.LEFT = nil
  if self.RIGHT == nil
    self.RIGHT = nil
  self.frameUtil_pAngleFactory = FrameUtil.getInstance()
  return
AngleFactory.getInstance = ->
  return AngleFactory.instance_f
AngleFactory._jinit = (self) ->
  AngleFactory._init_fields(self)
  commonPhoneStrings = CommonPhoneStrings.getInstance()
  total = ((((self.angleArray_pAngleFactory.n or (#self.angleArray_pAngleFactory))) + 0x8000 & 0xFFFF) - 0x8000)
  self.UP = NamedAngle.new((((0) + 0x8000 & 0xFFFF) - 0x8000), commonPhoneStrings.UP)
  self.angleArray_pAngleFactory[1] = self.UP
  for index = 1, 90 - 1
    self.angleArray_pAngleFactory[index + 1] = Angle.new((((index) + 0x8000 & 0xFFFF) - 0x8000))
  self.RIGHT = NamedAngle.new((((90) + 0x8000 & 0xFFFF) - 0x8000), commonPhoneStrings.RIGHT)
  self.angleArray_pAngleFactory[91] = self.RIGHT
  for index = 91, 180 - 1
    self.angleArray_pAngleFactory[index + 1] = Angle.new((((index) + 0x8000 & 0xFFFF) - 0x8000))
  self.DOWN = NamedAngle.new((((180) + 0x8000 & 0xFFFF) - 0x8000), commonPhoneStrings.DOWN)
  self.angleArray_pAngleFactory[181] = self.DOWN
  for index = 181, 270 - 1
    self.angleArray_pAngleFactory[index + 1] = Angle.new((((index) + 0x8000 & 0xFFFF) - 0x8000))
  self.LEFT = NamedAngle.new((((270) + 0x8000 & 0xFFFF) - 0x8000), commonPhoneStrings.LEFT)
  self.angleArray_pAngleFactory[271] = self.LEFT
  for index = 271, total - 1
    self.angleArray_pAngleFactory[index + 1] = Angle.new((((index) + 0x8000 & 0xFFFF) - 0x8000))
  return self
AngleFactory.new = (...) ->
  self = setmetatable({}, AngleFactory)
  AngleFactory._jinit(self, ...)
  return self
AngleFactory.getAt = (index) =>
  adjustedIndex = self.frameUtil_pAngleFactory\adjustAngleToFrameAngle(index)
  return self.angleArray_pAngleFactory[adjustedIndex + 1]
AngleFactory.getClosestDirection = (angle) =>
  if (angle >= 315 and angle < 360) or (angle >= 0 and angle < 45)
    return self.UP
  elseif angle >= 45 and angle < 135
    return self.RIGHT
  elseif angle >= 135 and angle < 225
    return self.DOWN
  elseif angle >= 225 and angle < 315
    return self.LEFT
  error(require('java.lang.RuntimeException').new(), 0)
  return
AngleFactory.getGeneralDirection = =>
  return self.NOT_ANGLE
AngleFactory.main = (args) ->
  stringMaker = StringMaker.new()
  angleFactory = AngleFactory.getInstance()
  for index = 0, 360 - 1
    stringMaker\appendint(index)\append(CommonSeps.getInstance().FORWARD_SLASH)\appendshort(angleFactory\getClosestDirection(index)\getValue())\append(CommonSeps.getInstance().NEW_LINE)
  LogUtil.getInstance()\putF(require('allbinary_java').to_string(stringMaker), 'main', 'main')
  return
AngleFactory.instance_f = AngleFactory.new()
return AngleFactory

