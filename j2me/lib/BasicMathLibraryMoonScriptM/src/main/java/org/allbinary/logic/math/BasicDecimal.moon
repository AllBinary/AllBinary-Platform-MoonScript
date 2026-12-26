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
BasicDecimal = {}
package.loaded['org.allbinary.logic.math.BasicDecimal'] = BasicDecimal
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
ScaleFactorFactory = java_lazy('org.allbinary.logic.math.ScaleFactorFactory')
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
BasicDecimal.__index = BasicDecimal
BasicDecimal.className = 'BasicDecimal'
BasicDecimal.javaClassName = 'org.allbinary.logic.math.BasicDecimal'
BasicDecimal._init_fields = =>
  if self.units_pBasicDecimal == nil
    self.units_pBasicDecimal = 0
  if self.scaled_pBasicDecimal == nil
    self.scaled_pBasicDecimal = 0
  self.factor_pBasicDecimal = ScaleFactorFactory.getInstance().DEFAULT_SCALE_FACTOR
  self.factorValue_pBasicDecimal = ScaleFactorFactory.getInstance().DEFAULT_SCALE_VALUE
  return
BasicDecimal.createBigDecimal = (bigDecimal) ->
  return BasicDecimal.new(bigDecimal\getUnscaled())
BasicDecimal._jinit = (self, units) ->
  BasicDecimal._init_fields(self)
  self.units_pBasicDecimal = units
  self\updateScaled()
  return self
BasicDecimal.new = (...) ->
  self = setmetatable({}, BasicDecimal)
  BasicDecimal._jinit(self, ...)
  return self
BasicDecimal.setint = (value) =>
  self.units_pBasicDecimal = value
  self\updateScaled()
  return
BasicDecimal.setlong = (value) =>
  self.units_pBasicDecimal = value
  self\updateScaled()
  return
BasicDecimal.set = (bigDecimal) =>
  self.units_pBasicDecimal = bigDecimal\getUnscaled()
  self\updateScaled()
  return
BasicDecimal.addint = (value) =>
  self.units_pBasicDecimal = self.units_pBasicDecimal + value
  self\updateScaled()
  return
BasicDecimal.addlong = (value) =>
  self.units_pBasicDecimal = self.units_pBasicDecimal + value
  self\updateScaled()
  return
BasicDecimal.add = (bigDecimal) =>
  self.units_pBasicDecimal = self.units_pBasicDecimal + bigDecimal\getUnscaled()
  self\updateScaled()
  return
BasicDecimal.subtractint = (value) =>
  self.units_pBasicDecimal = self.units_pBasicDecimal - value
  self\updateScaled()
  return
BasicDecimal.subtractlong = (value) =>
  self.units_pBasicDecimal = self.units_pBasicDecimal - value
  self\updateScaled()
  return
BasicDecimal.subtract = (bigDecimal) =>
  self.units_pBasicDecimal = self.units_pBasicDecimal - bigDecimal\getUnscaled()
  self\updateScaled()
  return
BasicDecimal.multiplyint = (value) =>
  self.units_pBasicDecimal = self.units_pBasicDecimal * value
  self\updateScaled()
  return
BasicDecimal.multiplylong = (value) =>
  self.units_pBasicDecimal = self.units_pBasicDecimal * value
  self\updateScaled()
  return
BasicDecimal.multiply = (bigDecimal) =>
  self.units_pBasicDecimal = self.units_pBasicDecimal * bigDecimal\getUnscaled()
  self\updateScaled()
  return
BasicDecimal.divideint = (value) =>
  self.units_pBasicDecimal = java_ldiv(self.units_pBasicDecimal, value)
  self\updateScaled()
  return
BasicDecimal.dividelong = (value) =>
  self.units_pBasicDecimal = java_ldiv(self.units_pBasicDecimal, value)
  self\updateScaled()
  return
BasicDecimal.divide = (bigDecimal) =>
  self.units_pBasicDecimal = java_ldiv(self.units_pBasicDecimal, bigDecimal\getUnscaled())
  self\updateScaled()
  return
BasicDecimal.getUnscaled = =>
  return self.units_pBasicDecimal
BasicDecimal.updateScaled = =>
  self.scaled_pBasicDecimal = ((((java_ldiv(self.units_pBasicDecimal, self.factorValue_pBasicDecimal))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return
BasicDecimal.getScaled = =>
  return self.scaled_pBasicDecimal
BasicDecimal.toString = =>
  return require('java.lang.Long').toString(self.units_pBasicDecimal)
BasicDecimal.__tostring = (self) ->
  return self\toString()
BasicDecimal.getScaledFactor = =>
  return self.factor_pBasicDecimal
BasicDecimal.getScaledFactorValue = =>
  return self.factorValue_pBasicDecimal
BasicDecimal.ZERO_BIGDECIMAL = BasicDecimal.new(0)
return BasicDecimal

