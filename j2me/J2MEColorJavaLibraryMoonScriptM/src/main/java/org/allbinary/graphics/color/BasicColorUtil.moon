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
BasicColorUtil = {}
package.loaded['org.allbinary.graphics.color.BasicColorUtil'] = BasicColorUtil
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
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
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
BasicColorUtil.__index = BasicColorUtil
BasicColorUtil.className = 'BasicColorUtil'
BasicColorUtil.javaClassName = 'org.allbinary.graphics.color.BasicColorUtil'
BasicColorUtil._init_fields = =>
  self.ZERO_ARRAY = java_new_array(nil, 0)
  self.ALPHA = (0xFF000000 - 0x100000000)
  self.isAlpha = true
  self.ffOpaque = true
  return
BasicColorUtil._jinit = (self) ->
  BasicColorUtil._init_fields(self)
  return self
BasicColorUtil.new = ->
  return BasicColorUtil._jinit(setmetatable({}, BasicColorUtil))
BasicColorUtil.getInstance = ->
  return BasicColorUtil.instance_f
BasicColorUtil.getRGB = (red, green, blue) =>
  value = 0
  if self.isAlpha
    if self.ffOpaque
      value = self.ALPHA
  value = ((((((red) << ((16) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) | value
  value = ((((((green) << ((8) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) | value
  value = blue | value
  return value
BasicColorUtil.getARGB = (alphaValue, r, g, b) =>
  return ((((((((((alphaValue) << ((24) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) & self.ALPHA) + (((((((r) << ((16) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) & 0x00FF0000) + (((((((g) << ((8) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) & 0x0000FF00) + (b & 0x000000FF)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
BasicColorUtil.get = (alphaValue, color) =>
  return ((((((((((alphaValue) << ((24) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) & self.ALPHA) + color) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
BasicColorUtil.invert = (color) =>
  return ((((0xFFFFFF - color) | self.ALPHA) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
BasicColorUtil.instance_f = BasicColorUtil.new()
return BasicColorUtil

