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
BasicColor = {}
package.loaded['org.allbinary.graphics.color.BasicColor'] = BasicColor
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
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
JsMethod = java_lazy('jsinterop.annotations.JsMethod')
JsConstructor = java_lazy('jsinterop.annotations.JsConstructor')
JsProperty = java_lazy('jsinterop.annotations.JsProperty')
BasicColorUtil = java_lazy('org.allbinary.graphics.color.BasicColorUtil')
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
BasicColor.__index = BasicColor
BasicColor.className = 'BasicColor'
BasicColor.javaClassName = 'org.allbinary.graphics.color.BasicColor'
BasicColor._init_fields = =>
  if self.name_f_pBasicColor == nil
    self.name_f_pBasicColor = nil
  if self.value_pBasicColor == nil
    self.value_pBasicColor = 0
  if self.redComponent_pBasicColor == nil
    self.redComponent_pBasicColor = 0.0
  if self.greenComponent_pBasicColor == nil
    self.greenComponent_pBasicColor = 0.0
  if self.blueComponent_pBasicColor == nil
    self.blueComponent_pBasicColor = 0.0
  if self.alphaComponent_pBasicColor == nil
    self.alphaComponent_pBasicColor = 0.0
  if self.red == nil
    self.red = 0
  if self.green == nil
    self.green = 0
  if self.blue == nil
    self.blue = 0
  if self.alpha == nil
    self.alpha = 0
  return
BasicColor._jinit = (self, alphaValue, value, name) ->
  BasicColor._init_fields(self)
  self.name_f_pBasicColor = name
  tempValue = 0
  basicColorUtil = BasicColorUtil.getInstance()
  if basicColorUtil.isAlpha
    if basicColorUtil.ffOpaque
      tempValue = alphaValue | value
    else
      tempValue = 0x00000000 | value
  else
    tempValue = value
  alphaInt = ((((tempValue) // (1 << ((24) & 31)))) & 255)
  self.alpha = (((alphaInt) + 0x8000 & 0xFFFF) - 0x8000)
  self.alphaComponent_pBasicColor = ((alphaInt + 0.0)) / 255.0
  redInt = ((((tempValue) // (1 << ((16) & 31)))) & 255)
  self.red = (((redInt) + 0x8000 & 0xFFFF) - 0x8000)
  self.redComponent_pBasicColor = ((redInt + 0.0)) / 255.0
  greenInt = ((((tempValue) // (1 << ((8) & 31)))) & 255)
  self.green = (((greenInt) + 0x8000 & 0xFFFF) - 0x8000)
  self.greenComponent_pBasicColor = ((greenInt + 0.0)) / 255.0
  blueInt = ((tempValue) & 255)
  self.blue = (((blueInt) + 0x8000 & 0xFFFF) - 0x8000)
  self.blueComponent_pBasicColor = ((blueInt + 0.0)) / 255.0
  self.value_pBasicColor = tempValue
  return self
BasicColor.new = (...) ->
  self = setmetatable({}, BasicColor)
  BasicColor._jinit(self, ...)
  return self
BasicColor.intValue = =>
  return self.value_pBasicColor
BasicColor.toInt = =>
  return self.value_pBasicColor
BasicColor.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append('BasicColor: ')
  stringBuffer\append('Alpha: ')
  stringBuffer\appendshort(self.alpha)
  stringBuffer\append(' Red: ')
  stringBuffer\appendshort(self.red)
  stringBuffer\append(' Green: ')
  stringBuffer\appendshort(self.green)
  stringBuffer\append(' Blue: ')
  stringBuffer\appendshort(self.blue)
  stringBuffer\append(' Value: ')
  stringBuffer\appendint(self.value_pBasicColor)
  return require('allbinary_java').to_string(stringBuffer)
BasicColor.__tostring = (self) ->
  return self\toString()
BasicColor.getName = =>
  return self.name_f_pBasicColor
BasicColor.getRedComponent = =>
  return self.redComponent_pBasicColor
BasicColor.getGreenComponent = =>
  return self.greenComponent_pBasicColor
BasicColor.getBlueComponent = =>
  return self.blueComponent_pBasicColor
BasicColor.getAlphaComponent = =>
  return self.alphaComponent_pBasicColor
return BasicColor

