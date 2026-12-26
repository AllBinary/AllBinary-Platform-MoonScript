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
BasicColorFactory = {}
package.loaded['org.allbinary.graphics.color.BasicColorFactory'] = BasicColorFactory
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
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
JsMethod = java_lazy('jsinterop.annotations.JsMethod')
JsProperty = java_lazy('jsinterop.annotations.JsProperty')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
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
BasicColorFactory.__index = BasicColorFactory
BasicColorFactory.className = 'BasicColorFactory'
BasicColorFactory.javaClassName = 'org.allbinary.graphics.color.BasicColorFactory'
BasicColorFactory._init_fields = =>
  self.NULL_COLOR = self\createInstanceARGB(255, 255, 255, 255, 'null color')
  self.TAN = self\createInstance(0xE9D8B5)
  self.SKIN_PINK = self\createInstance(0xFDCECE)
  self.RED = self\createInstanceAN(BasicColorUtil.getInstance().ALPHA, 0xFF0000, 'red')
  self.LIGHT_RED = self\createInstanceAN(BasicColorUtil.getInstance().ALPHA, 0xFFA0A0, 'light red')
  self.DARK_GREEN = self\createInstance(0x00FF00)
  self.GREEN = self\createInstanceAN(BasicColorUtil.getInstance().ALPHA, 0x00DD00, 'green')
  self.LIGHT_GREEN = self\createInstance(0x007700)
  self.PURPLE = self\createInstanceAN(BasicColorUtil.getInstance().ALPHA, 0x400040, 'purple')
  self.BLUE = self\createInstanceAN(BasicColorUtil.getInstance().ALPHA, 0x0000FF, 'blue')
  self.LIGHT_BLUE = self\createInstance(0x00aaff)
  self.VERY_LIGHT_BLUE = self\createInstance(0x000033)
  self.PUCE = self\createInstance(0xFF00AA)
  self.AQUA = self\createInstance(0x00FFFF)
  self.YELLOW = self\createInstanceAN(BasicColorUtil.getInstance().ALPHA, 0xFFFF00, 'yellow')
  self.PINK = self\createInstance(0xFF00FF)
  self.BLACK = self\createInstanceAN(BasicColorUtil.getInstance().ALPHA, 0x000000, 'black')
  self.GREY = self\createInstanceAN(BasicColorUtil.getInstance().ALPHA, 0xAAAAAA, 'grey')
  self.LIGHT_GREY = self\createInstance(0xC0C0C0)
  self.DARK_GREY = self\createInstance(0x404040)
  self.ORANGE = self\createInstance(0xe07718)
  self.BROWN = self\createInstance(0x956B00)
  self.WHITE = self\createInstance(0xFFFFFF)
  self.TRANSPARENT_COLOR = self\createInstanceAN(0x00000000, 0x000000, StringUtil.getInstance().EMPTY_STRING)
  self.TRANSPARENT_GREY = self\createInstanceAN(0x52000000, 0xECECEC, StringUtil.getInstance().EMPTY_STRING)
  self.TRANSPARENT_BLACK = self\createInstanceAN(0x52000000, 0x000000, StringUtil.getInstance().EMPTY_STRING)
  self.TRANSPARENT_RED = self\createInstanceAN(0x52000000, 0xFF0000, StringUtil.getInstance().EMPTY_STRING)
  self.CLEAR_COLOR = self.BLACK
  self.BORDER_COLOR = self.WHITE
  return
BasicColorFactory._jinit = (self) ->
  BasicColorFactory._init_fields(self)
  return self
BasicColorFactory.new = ->
  return BasicColorFactory._jinit(setmetatable({}, BasicColorFactory))
BasicColorFactory.getInstance = ->
  return BasicColorFactory.instance_f
BasicColorFactory.createInstance = (value) =>
  return BasicColor.new(BasicColorUtil.getInstance().ALPHA, value, StringUtil.getInstance().EMPTY_STRING)
BasicColorFactory.createInstanceA = (alphaValue, value) =>
  return BasicColor.new(alphaValue, value, StringUtil.getInstance().EMPTY_STRING)
BasicColorFactory.createInstanceAN = (alphaValue, value, name) =>
  return BasicColor.new(alphaValue, value, name)
BasicColorFactory.createInstanceARGB = (alphaValue, r, g, b, name) =>
  ALPHA_MASK = (0xFF000000 - 0x100000000)
  return BasicColor.new(alphaValue, ((((((((((alphaValue) << ((24) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) & ALPHA_MASK) + (((((((r) << ((16) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) & 0x00FF0000) + (((((((g) << ((8) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) & 0x0000FF00) + (b & 0x000000FF)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), StringUtil.getInstance().EMPTY_STRING)
BasicColorFactory.instance_f = BasicColorFactory.new()
return BasicColorFactory

