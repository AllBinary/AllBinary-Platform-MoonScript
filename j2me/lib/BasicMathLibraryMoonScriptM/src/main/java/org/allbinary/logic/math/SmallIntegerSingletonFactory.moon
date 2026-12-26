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
SmallIntegerSingletonFactory = {}
package.loaded['org.allbinary.logic.math.SmallIntegerSingletonFactory'] = SmallIntegerSingletonFactory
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
AndroidUtil = java_lazy('org.allbinary.AndroidUtil')
J2MEUtil = java_lazy('org.allbinary.J2MEUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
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
SmallIntegerSingletonFactory.__index = SmallIntegerSingletonFactory
SmallIntegerSingletonFactory.className = 'SmallIntegerSingletonFactory'
SmallIntegerSingletonFactory.javaClassName = 'org.allbinary.logic.math.SmallIntegerSingletonFactory'
SmallIntegerSingletonFactory._init_fields = =>
  self.NEGATIVE_MAX = 500
  self.POSITIVE_MAX = 0x2D1
  self.INTEGER_ARRAY_pSmallIntegerSingletonFactory = java_new_array(nil, (((self.NEGATIVE_MAX + self.POSITIVE_MAX) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  self.STRING_ARRAY_pSmallIntegerSingletonFactory = java_new_array(nil, (((self.NEGATIVE_MAX + self.POSITIVE_MAX) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  self.MIN_pSmallIntegerSingletonFactory = 0
  self.lastMin_pSmallIntegerSingletonFactory = 0
  self.lastNegativeMin_pSmallIntegerSingletonFactory = 0
  return
SmallIntegerSingletonFactory.getInstance = ->
  return SmallIntegerSingletonFactory.instance_f
SmallIntegerSingletonFactory.getMin = =>
  minAllowed = self\getMinAllowed()
  if self.MIN_pSmallIntegerSingletonFactory <= minAllowed
    if J2MEUtil.isJ2ME()
      nil
    elseif AndroidUtil.isAndroid()
      logUtil = LogUtil.getInstance()
      logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('Android InputFactory was initialized before GameMidlet: ')\appendint(self.MIN_pSmallIntegerSingletonFactory)), self, 'getMin')
      self\initWithRange(0x291, 6)
    else
      logUtil = LogUtil.getInstance()
      logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('InputFactory was initialized before GameMidlet or KeyFactoryInitializer - Currently this is occurs on JS build by TouchMotionGestureFactory constructor: ')\appendint(self.MIN_pSmallIntegerSingletonFactory)), self, 'getMin')
      self\initWithRange(0x2D0, 6)
  if self.MIN_pSmallIntegerSingletonFactory <= minAllowed
    logUtil = LogUtil.getInstance()
    logUtil\put('This means you loaded the InputFactory before determining the platform input size requirements.', self, 'getMin', require('java.lang.Exception').new())
  return self.MIN_pSmallIntegerSingletonFactory
SmallIntegerSingletonFactory.getMinAllowed = =>
  if J2MEUtil.isJ2ME()
    return 0
  else
    if AndroidUtil.isAndroid()
      return 0x101
    else
      return 23
  return
SmallIntegerSingletonFactory.initWithRange = (value, negativeValue) =>
  for index = (((value - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.lastMin_pSmallIntegerSingletonFactory, -1
    self.INTEGER_ARRAY_pSmallIntegerSingletonFactory[index + self.NEGATIVE_MAX + 1] = index
  for index = (((negativeValue - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.lastNegativeMin_pSmallIntegerSingletonFactory, -1
    self.INTEGER_ARRAY_pSmallIntegerSingletonFactory[index + 1] = (((-(index)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  if self.lastMin_pSmallIntegerSingletonFactory < value
    self.lastMin_pSmallIntegerSingletonFactory = value
    self.MIN_pSmallIntegerSingletonFactory = value
  if self.lastNegativeMin_pSmallIntegerSingletonFactory < negativeValue
    self.lastNegativeMin_pSmallIntegerSingletonFactory = negativeValue
  return
SmallIntegerSingletonFactory.init = =>
  if self.lastMin_pSmallIntegerSingletonFactory < self.POSITIVE_MAX or self.lastNegativeMin_pSmallIntegerSingletonFactory < self.NEGATIVE_MAX
    for index = (((self.POSITIVE_MAX - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.lastMin_pSmallIntegerSingletonFactory, -1
      self.INTEGER_ARRAY_pSmallIntegerSingletonFactory[index + self.NEGATIVE_MAX + 1] = index
    for index = (((self.NEGATIVE_MAX - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.lastNegativeMin_pSmallIntegerSingletonFactory, -1
      self.INTEGER_ARRAY_pSmallIntegerSingletonFactory[index + 1] = (((-(index)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    self.lastMin_pSmallIntegerSingletonFactory = self.POSITIVE_MAX
    self.MIN_pSmallIntegerSingletonFactory = self.lastMin_pSmallIntegerSingletonFactory
    self.lastNegativeMin_pSmallIntegerSingletonFactory = self.NEGATIVE_MAX
  return
SmallIntegerSingletonFactory._jinit = (self) ->
  SmallIntegerSingletonFactory._init_fields(self)
  self\initWithRange(23, 0)
  return self
SmallIntegerSingletonFactory.new = (...) ->
  self = setmetatable({}, SmallIntegerSingletonFactory)
  SmallIntegerSingletonFactory._jinit(self, ...)
  return self
SmallIntegerSingletonFactory.getAt = (index) =>
  return self.INTEGER_ARRAY_pSmallIntegerSingletonFactory[index + self.NEGATIVE_MAX + 1]
SmallIntegerSingletonFactory.getAtNoThrow = (index) =>
  if (((index + self.NEGATIVE_MAX) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) > (self.INTEGER_ARRAY_pSmallIntegerSingletonFactory.n or (#self.INTEGER_ARRAY_pSmallIntegerSingletonFactory)) - 1
    return self.INTEGER_ARRAY_pSmallIntegerSingletonFactory[(-(1)) + self.NEGATIVE_MAX + 1]
  return self.INTEGER_ARRAY_pSmallIntegerSingletonFactory[index + self.NEGATIVE_MAX + 1]
SmallIntegerSingletonFactory.createInstance = (index) =>
  integer = self\getAt(index)
  if rawequal(integer, nil)
    integer = index
  return integer
SmallIntegerSingletonFactory.getString = (index) =>
  i = (((index + self.NEGATIVE_MAX) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  if rawequal(self.STRING_ARRAY_pSmallIntegerSingletonFactory[i + 1], nil)
    self.STRING_ARRAY_pSmallIntegerSingletonFactory[i + 1] = require('allbinary_java').to_string(self.INTEGER_ARRAY_pSmallIntegerSingletonFactory[i + 1])
  return self.STRING_ARRAY_pSmallIntegerSingletonFactory[i + 1]
SmallIntegerSingletonFactory.instance_f = SmallIntegerSingletonFactory.new()
return SmallIntegerSingletonFactory

