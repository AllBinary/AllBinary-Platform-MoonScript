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
-- package org.allbinary.graphics.color
SmallBasicColorCacheFactory = {}
package.loaded['org.allbinary.graphics.color.SmallBasicColorCacheFactory'] = SmallBasicColorCacheFactory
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
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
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
SmallBasicColorCacheFactory.__index = SmallBasicColorCacheFactory
SmallBasicColorCacheFactory.className = 'SmallBasicColorCacheFactory'
SmallBasicColorCacheFactory.javaClassName = 'org.allbinary.graphics.color.SmallBasicColorCacheFactory'
SmallBasicColorCacheFactory._init_fields = =>
  self.SIZE_pSmallBasicColorCacheFactory = 255
  self.INDEX_TO_COLOR_pSmallBasicColorCacheFactory = java_typed_array('I', java_new_array(0, self.SIZE_pSmallBasicColorCacheFactory))
  self.BASIC_COLOR_ARRAY_pSmallBasicColorCacheFactory = java_new_array(nil, self.SIZE_pSmallBasicColorCacheFactory)
  self.colorIndex_pSmallBasicColorCacheFactory = 0
  return
SmallBasicColorCacheFactory.getInstance = ->
  return SmallBasicColorCacheFactory.instance_f
SmallBasicColorCacheFactory._jinit = (self) ->
  SmallBasicColorCacheFactory._init_fields(self)
  return self
SmallBasicColorCacheFactory.new = (...) ->
  self = setmetatable({}, SmallBasicColorCacheFactory)
  SmallBasicColorCacheFactory._jinit(self, ...)
  return self
SmallBasicColorCacheFactory.add = (basicDefaultColor) =>
  self.BASIC_COLOR_ARRAY_pSmallBasicColorCacheFactory[self.colorIndex_pSmallBasicColorCacheFactory + 1] = basicDefaultColor
  self.INDEX_TO_COLOR_pSmallBasicColorCacheFactory[self.colorIndex_pSmallBasicColorCacheFactory + 1] = require('allbinary_java').number_value(basicDefaultColor, 'intValue')
  self.colorIndex_pSmallBasicColorCacheFactory = (((self.colorIndex_pSmallBasicColorCacheFactory + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return
SmallBasicColorCacheFactory.getAndOrCreate = (colorAsInt) =>
  basicColor = nil
  for index = 0, self.SIZE_pSmallBasicColorCacheFactory - 1
    if rawequal(self.INDEX_TO_COLOR_pSmallBasicColorCacheFactory[index + 1], colorAsInt)
      return self.BASIC_COLOR_ARRAY_pSmallBasicColorCacheFactory[index + 1]
  ALPHA_MASK = (0xFF000000 - 0x100000000)
  basicColor = BasicColorFactory.getInstance()\createInstanceAN(colorAsInt & ALPHA_MASK, colorAsInt & 0x00FFFFFF, StringUtil.getInstance().EMPTY_STRING)
  self\add(basicColor)
  return basicColor
SmallBasicColorCacheFactory.instance_f = SmallBasicColorCacheFactory.new()
return SmallBasicColorCacheFactory

