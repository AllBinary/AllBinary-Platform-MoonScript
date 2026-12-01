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
PrimitiveLongUtil.__index = PrimitiveLongUtil
PrimitiveLongUtil.className = 'PrimitiveLongUtil'
PrimitiveLongUtil.javaClassName = 'org.allbinary.logic.math.PrimitiveLongUtil'
PrimitiveLongUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.powerOfTen == nil
    self.powerOfTen = 0
  if self.maxValue == nil
    self.maxValue = 0
  if self.maxDigits == nil
    self.maxDigits = 0
  if self.charArray == nil
    self.charArray = nil
  if self.currentTotalDigits == nil
    self.currentTotalDigits = 0
  self.primitiveLongSingleton = PrimitiveLongSingleton.getInstance()
  return
PrimitiveLongUtil.createPowerOfTen = (powerOfTen) ->
  primitiveLongUtil = PrimitiveLongUtil.new(powerOfTen, NullUtil.getInstance().NULL_OBJECT)
  if not rawequal(math.fmod(powerOfTen, 10), 0)
    logUtil = LogUtil.getInstance()
    commonStrings = CommonStrings.getInstance()
    logUtil\put(commonStrings.EXCEPTION, primitiveLongUtil, commonStrings.CONSTRUCTOR, require('java.lang.Exception').new('Max must be power of 10'))
  return primitiveLongUtil
PrimitiveLongUtil._jinit = (self, powerOfTen, unused) ->
  PrimitiveLongUtil._init_fields(self)
  self.maxDigits = MathUtil.getInstance()\getTotalDigits(powerOfTen)
  self.powerOfTen = powerOfTen
  self.maxValue = (powerOfTen * 10) - 1
  self.charArray = java_new_array('\0', self.maxDigits)
  return self
PrimitiveLongUtil.new = (...) ->
  self = setmetatable({}, PrimitiveLongUtil)
  PrimitiveLongUtil._jinit(self, ...)
  return self
PrimitiveLongUtil.getCharArray = (value) =>
  if value < 10
    self\setCurrentTotalDigits(1)
    return self.primitiveLongSingleton.NUMBER_CHAR_ARRAYS[value + 1]
  if value > self.maxValue
    self\setCurrentTotalDigits(3)
    return self.primitiveLongSingleton.UNK
  index = 0
  div = self.powerOfTen
  lastValue = 0
  while div >= 1
    digit = java_idiv((value - lastValue), div)
    if digit >= 0 and digit < 10
      if rawequal(digit, 0) and rawequal(index, 0)
        nil
      else
        jm_fn_4 = ->
          value_jm5 = index
          index = value_jm5 + 1
          return value_jm5
        self.charArray[(jm_fn_4)() + 1] = self.primitiveLongSingleton.NUMBER_CHAR_ARRAY[digit + 1]
      lastValue = lastValue + (digit * div)
    div = java_idiv(div, 10)
  self\setCurrentTotalDigits(index)
  return self.charArray
PrimitiveLongUtil.setCurrentTotalDigits = (currentTotalDigits) =>
  self.currentTotalDigits = currentTotalDigits
  return
PrimitiveLongUtil.getCurrentTotalDigits = =>
  return self.currentTotalDigits
PrimitiveLongUtil.getMaxDigits = =>
  return self.maxDigits
return PrimitiveLongUtil

