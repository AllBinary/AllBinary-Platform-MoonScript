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
-- package org.allbinary.logic.math
PrimitiveLongUtil = {}
package.loaded['org.allbinary.logic.math.PrimitiveLongUtil'] = PrimitiveLongUtil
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
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
MathUtil = java_lazy('org.allbinary.logic.math.MathUtil')
PrimitiveLongSingleton = java_lazy('org.allbinary.logic.math.PrimitiveLongSingleton')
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
PrimitiveLongUtil.__index = PrimitiveLongUtil
PrimitiveLongUtil.className = 'PrimitiveLongUtil'
PrimitiveLongUtil.javaClassName = 'org.allbinary.logic.math.PrimitiveLongUtil'
PrimitiveLongUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.powerOfTen_pPrimitiveLongUtil == nil
    self.powerOfTen_pPrimitiveLongUtil = 0
  if self.maxValue_pPrimitiveLongUtil == nil
    self.maxValue_pPrimitiveLongUtil = 0
  if self.maxDigits_pPrimitiveLongUtil == nil
    self.maxDigits_pPrimitiveLongUtil = 0
  if self.charArray_pPrimitiveLongUtil == nil
    self.charArray_pPrimitiveLongUtil = nil
  if self.currentTotalDigits_pPrimitiveLongUtil == nil
    self.currentTotalDigits_pPrimitiveLongUtil = 0
  self.primitiveLongSingleton_pPrimitiveLongUtil = PrimitiveLongSingleton.getInstance()
  return
PrimitiveLongUtil.createPowerOfTen = (powerOfTen) ->
  primitiveLongUtil = PrimitiveLongUtil.new(powerOfTen, NullUtil.getInstance().NULL_OBJECT)
  if not rawequal(java_fmod(powerOfTen, 10), 0)
    logUtil = LogUtil.getInstance()
    commonStrings = CommonStrings.getInstance()
    logUtil\put(commonStrings.EXCEPTION, primitiveLongUtil, commonStrings.CONSTRUCTOR, require('java.lang.Exception').new('Max must be power of 10'))
  return primitiveLongUtil
PrimitiveLongUtil._jinit = (self, powerOfTen, unused) ->
  PrimitiveLongUtil._init_fields(self)
  self.maxDigits_pPrimitiveLongUtil = MathUtil.getInstance()\getTotalDigits(powerOfTen)
  self.powerOfTen_pPrimitiveLongUtil = powerOfTen
  self.maxValue_pPrimitiveLongUtil = ((((powerOfTen * 10) - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.charArray_pPrimitiveLongUtil = java_new_array('\0', self.maxDigits_pPrimitiveLongUtil)
  return self
PrimitiveLongUtil.new = (...) ->
  self = setmetatable({}, PrimitiveLongUtil)
  PrimitiveLongUtil._jinit(self, ...)
  return self
PrimitiveLongUtil.getCharArray = (value) =>
  if value < 10
    self\setCurrentTotalDigits(1)
    return self.primitiveLongSingleton_pPrimitiveLongUtil.NUMBER_CHAR_ARRAYS[value + 1]
  if value > self.maxValue_pPrimitiveLongUtil
    self\setCurrentTotalDigits(3)
    return self.primitiveLongSingleton_pPrimitiveLongUtil.UNK
  index = 0
  div = self.powerOfTen_pPrimitiveLongUtil
  lastValue = 0
  while div >= 1
    digit = java_idiv(((((value - lastValue) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), div)
    if digit >= 0 and digit < 10
      if rawequal(digit, 0) and rawequal(index, 0)
        nil
      else
        do
          jm_fn_4 = ->
            java_v = index
            index = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            return java_v
          java_a, java_i = self.charArray_pPrimitiveLongUtil, (jm_fn_4)()
          java_a[java_i + 1] = self.primitiveLongSingleton_pPrimitiveLongUtil.NUMBER_CHAR_ARRAY[digit + 1]
      lastValue = (((lastValue + (digit * div)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    div = java_idiv(div, 10)
  self\setCurrentTotalDigits(index)
  return self.charArray_pPrimitiveLongUtil
PrimitiveLongUtil.setCurrentTotalDigits = (currentTotalDigits) =>
  self.currentTotalDigits_pPrimitiveLongUtil = currentTotalDigits
  return
PrimitiveLongUtil.getCurrentTotalDigits = =>
  return self.currentTotalDigits_pPrimitiveLongUtil
PrimitiveLongUtil.getMaxDigits = =>
  return self.maxDigits_pPrimitiveLongUtil
return PrimitiveLongUtil

