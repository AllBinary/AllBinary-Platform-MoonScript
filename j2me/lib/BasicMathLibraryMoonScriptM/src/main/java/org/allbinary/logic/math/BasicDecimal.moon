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
ScaleFactorFactory = java_lazy('org.allbinary.logic.math.ScaleFactorFactory')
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
BasicDecimal.__index = BasicDecimal
BasicDecimal.className = 'BasicDecimal'
BasicDecimal.javaClassName = 'org.allbinary.logic.math.BasicDecimal'
BasicDecimal._init_fields = =>
  if self.units == nil
    self.units = 0
  if self.scaled == nil
    self.scaled = 0
  self.factor = ScaleFactorFactory.getInstance().DEFAULT_SCALE_FACTOR
  self.factorValue = ScaleFactorFactory.getInstance().DEFAULT_SCALE_VALUE
  return
BasicDecimal.createBigDecimal = (bigDecimal) ->
  return BasicDecimal.new(bigDecimal\getUnscaled())
BasicDecimal._jinit = (self, units) ->
  BasicDecimal._init_fields(self)
  self.units = units
  self\updateScaled()
  return self
BasicDecimal.new = (...) ->
  self = setmetatable({}, BasicDecimal)
  BasicDecimal._jinit(self, ...)
  return self
BasicDecimal.setint = (value) =>
  self.units = value
  self\updateScaled()
  return
BasicDecimal.setlong = (value) =>
  self.units = value
  self\updateScaled()
  return
BasicDecimal.set = (bigDecimal) =>
  self.units = bigDecimal\getUnscaled()
  self\updateScaled()
  return
BasicDecimal.addint = (value) =>
  self.units = self.units + value
  self\updateScaled()
  return
BasicDecimal.addlong = (value) =>
  self.units = self.units + value
  self\updateScaled()
  return
BasicDecimal.add = (bigDecimal) =>
  self.units = self.units + bigDecimal\getUnscaled()
  self\updateScaled()
  return
BasicDecimal.subtractint = (value) =>
  self.units = self.units - value
  self\updateScaled()
  return
BasicDecimal.subtractlong = (value) =>
  self.units = self.units - value
  self\updateScaled()
  return
BasicDecimal.subtract = (bigDecimal) =>
  self.units = self.units - bigDecimal\getUnscaled()
  self\updateScaled()
  return
BasicDecimal.multiplyint = (value) =>
  self.units = self.units * value
  self\updateScaled()
  return
BasicDecimal.multiplylong = (value) =>
  self.units = self.units * value
  self\updateScaled()
  return
BasicDecimal.multiply = (bigDecimal) =>
  self.units = self.units * bigDecimal\getUnscaled()
  self\updateScaled()
  return
BasicDecimal.divideint = (value) =>
  self.units = java_idiv(self.units, value)
  self\updateScaled()
  return
BasicDecimal.dividelong = (value) =>
  self.units = java_idiv(self.units, value)
  self\updateScaled()
  return
BasicDecimal.divide = (bigDecimal) =>
  self.units = self.units / bigDecimal\getUnscaled()
  self\updateScaled()
  return
BasicDecimal.getUnscaled = =>
  return self.units
BasicDecimal.updateScaled = =>
  self.scaled = (java_idiv(self.units, self.factorValue))
  return
BasicDecimal.getScaled = =>
  return self.scaled
BasicDecimal.toString = =>
  return tostring(self.units)
BasicDecimal.__tostring = (self) ->
  return self\toString()
BasicDecimal.getScaledFactor = =>
  return self.factor
BasicDecimal.getScaledFactorValue = =>
  return self.factorValue
BasicDecimal.ZERO_BIGDECIMAL = BasicDecimal.new(0)
return BasicDecimal

