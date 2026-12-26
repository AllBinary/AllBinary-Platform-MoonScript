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
SmallLongFactory = {}
package.loaded['org.allbinary.logic.math.SmallLongFactory'] = SmallLongFactory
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
SmallLongFactory.__index = SmallLongFactory
SmallLongFactory.className = 'SmallLongFactory'
SmallLongFactory.javaClassName = 'org.allbinary.logic.math.SmallLongFactory'
SmallLongFactory._init_fields = =>
  self.NEGATIVE_MAX = 500
  self.POSITIVE_MAX = 0x2D1
  self.INTEGER_ARRAY_pSmallLongFactory = java_new_array(nil, (((self.NEGATIVE_MAX + self.POSITIVE_MAX) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  self.STRING_ARRAY_pSmallLongFactory = java_new_array(nil, (((self.NEGATIVE_MAX + self.POSITIVE_MAX) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  self.MIN = 0
  self.lastMin = 0
  self.lastNegativeMin = 0
  return
SmallLongFactory.getInstance = ->
  return SmallLongFactory.instance_f
SmallLongFactory.initWithRange = (value, negativeValue) =>
  for index = (((value - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.lastMin, -1
    self.INTEGER_ARRAY_pSmallLongFactory[index + self.NEGATIVE_MAX + 1] = index
  for index = (((negativeValue - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.lastNegativeMin, -1
    self.INTEGER_ARRAY_pSmallLongFactory[index + 1] = (((-(index)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  if self.lastMin < value
    self.lastMin = value
    self.MIN = value
  if self.lastNegativeMin < negativeValue
    self.lastNegativeMin = negativeValue
  return
SmallLongFactory.init = =>
  if rawequal(self.INTEGER_ARRAY_pSmallLongFactory[1], nil)
    if self.lastMin < self.POSITIVE_MAX or self.lastNegativeMin < self.NEGATIVE_MAX
      for index = (((self.POSITIVE_MAX - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.lastMin, -1
        self.INTEGER_ARRAY_pSmallLongFactory[index + self.NEGATIVE_MAX + 1] = index
      for index = (((self.NEGATIVE_MAX - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.lastNegativeMin, -1
        self.INTEGER_ARRAY_pSmallLongFactory[index + 1] = (((-(index)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      self.lastMin = self.POSITIVE_MAX
      self.lastNegativeMin = self.NEGATIVE_MAX
  return
SmallLongFactory._jinit = (self) ->
  SmallLongFactory._init_fields(self)
  return self
SmallLongFactory.new = (...) ->
  self = setmetatable({}, SmallLongFactory)
  SmallLongFactory._jinit(self, ...)
  return self
SmallLongFactory.getInstanceNoThrow = (index) =>
  if index + self.NEGATIVE_MAX > (self.INTEGER_ARRAY_pSmallLongFactory.n or (#self.INTEGER_ARRAY_pSmallLongFactory)) - 1
    return self.INTEGER_ARRAY_pSmallLongFactory[(-(1)) + self.NEGATIVE_MAX + 1]
  return self.INTEGER_ARRAY_pSmallLongFactory[((((index) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + self.NEGATIVE_MAX + 1]
SmallLongFactory.getString = (index) =>
  i = (((index + self.NEGATIVE_MAX) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  if rawequal(self.STRING_ARRAY_pSmallLongFactory[i + 1], nil)
    self.STRING_ARRAY_pSmallLongFactory[i + 1] = require('allbinary_java').to_string(self.INTEGER_ARRAY_pSmallLongFactory[i + 1])
  return self.STRING_ARRAY_pSmallLongFactory[i + 1]
SmallLongFactory.instance_f = SmallLongFactory.new()
return SmallLongFactory

