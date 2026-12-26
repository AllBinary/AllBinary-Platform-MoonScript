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
-- package org.allbinary.graphics.draw
DrawVerticalStringUtil = {}
package.loaded['org.allbinary.graphics.draw.DrawVerticalStringUtil'] = DrawVerticalStringUtil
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
Font = java_lazy('javax.microedition.lcdui.Font')
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
AndroidUtil = java_lazy('org.allbinary.AndroidUtil')
J2MEUtil = java_lazy('org.allbinary.J2MEUtil')
TextAnimation = java_lazy('org.allbinary.animation.text.TextAnimation')
Anchor = java_lazy('org.allbinary.graphics.Anchor')
OpenGLFeatureUtil = java_lazy('org.allbinary.graphics.opengles.OpenGLFeatureUtil')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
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
DrawVerticalStringUtil.__index = DrawVerticalStringUtil
DrawVerticalStringUtil.className = 'DrawVerticalStringUtil'
DrawVerticalStringUtil.javaClassName = 'org.allbinary.graphics.draw.DrawVerticalStringUtil'
DrawVerticalStringUtil._init_fields = =>
  self.EMPTY_STRING_pDrawVerticalStringUtil = StringUtil.getInstance().EMPTY_STRING
  self.anchor_pDrawVerticalStringUtil = Anchor.TOP_LEFT
  if self.charHeight_pDrawVerticalStringUtil == nil
    self.charHeight_pDrawVerticalStringUtil = 0
  if self.offsetY_pDrawVerticalStringUtil == nil
    self.offsetY_pDrawVerticalStringUtil = 0
  self.offsetXArray_pDrawVerticalStringUtil = NullUtil.getInstance().NULL_INT_ARRAY
  return
DrawVerticalStringUtil._jinit = (self) ->
  DrawVerticalStringUtil._init_fields(self)
  return self
DrawVerticalStringUtil.new = ->
  return DrawVerticalStringUtil._jinit(setmetatable({}, DrawVerticalStringUtil))
DrawVerticalStringUtil.getInstance = ->
  return DrawVerticalStringUtil.instance_f
DrawVerticalStringUtil.updateMeasurement = (graphics, string_) =>
  openGLFeatureUtil = OpenGLFeatureUtil.getInstance()
  font = graphics\getFont()
  self.charHeight_pDrawVerticalStringUtil = font\getHeight()
  self.offsetY_pDrawVerticalStringUtil = 0
  isExact = not (TextAnimation.isFontTextureOffset())
  if isExact
    nil
  elseif J2MEUtil.isHTML()
    self.charHeight_pDrawVerticalStringUtil = (((self.charHeight_pDrawVerticalStringUtil + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  elseif openGLFeatureUtil\isAnyThreed()
    self.charHeight_pDrawVerticalStringUtil = (((self.charHeight_pDrawVerticalStringUtil + (2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    if AndroidUtil.isAndroid()
      nil
    else
      self.offsetY_pDrawVerticalStringUtil = 2 + (java_idiv((((self.charHeight_pDrawVerticalStringUtil * 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 3))
  size = #string_
  aChar = '\0'
  offsetXArray = java_typed_array('I', java_new_array(0, size))
  for index = size - 1, 0, -1
    aChar = string.sub(string_, (index) + 1, (index) + 1)
    if isExact
      offsetXArray[index + 1] = -(((font\charWidth(aChar)) // (1 << ((1) & 31))))
    elseif openGLFeatureUtil\isAnyThreed()
      offsetXArray[index + 1] = java_idiv(font\charWidth(aChar), 2)
  self.offsetXArray_pDrawVerticalStringUtil = offsetXArray
  return
DrawVerticalStringUtil.paintVerticle = (graphics, string_, x, y, anchor) =>
  size = #string_
  aChar = '\0'
  for index = size - 1, 0, -1
    aChar = string.sub(string_, (index) + 1, (index) + 1)
    graphics\drawChar(aChar, (((x + self.offsetXArray_pDrawVerticalStringUtil[index + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + (self.charHeight_pDrawVerticalStringUtil * index) + self.offsetY_pDrawVerticalStringUtil) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), anchor)
  return
DrawVerticalStringUtil.drawCenterString = (graphics, string_, offset, length, x, y) =>
  width = (((graphics\getFont()\substringWidth(string_, offset, length)) // (1 << ((1) & 31))))
  jm_fn_3 = ->
    graphics\drawSubstring(string_, offset, length, (((x - width) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), y, self.anchor_pDrawVerticalStringUtil)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      PreLogUtil.put(require('allbinary_java').to_string(StringMaker.new()\append('Exception: stringLength: ')\appendint(#string_)\append(' offset: ')\appendint(offset)\append(' currentLength: ')\appendint(length)), self, 'drawCenterString')
  if not try_ok
    error(try_error, 0)
  return
DrawVerticalStringUtil.drawCenterStrings = (graphics, stringArray, maxWidth, x, y) =>
  extraLines = 0
  for index = 0, (stringArray.n or (#stringArray)) - 1
    string_ = stringArray[index + 1]
    if not rawequal(string_, self.EMPTY_STRING_pDrawVerticalStringUtil)
      width = graphics\getFont()\stringWidth(string_)
      minTotalLines = 1
      if width > maxWidth
        minTotalLines = ((((java_idiv(width, maxWidth)) + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      linePortion = java_idiv(#string_, minTotalLines)
      offset = 0
      currentLength = linePortion
      size = #string_
      while offset < size
        if (((offset + currentLength) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) > size
          currentLength = (((size - offset) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        if not rawequal((((offset + currentLength) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), size)
          while currentLength > 0 and (not rawequal(string.sub(stringArray[index + 1], ((((offset + currentLength) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, ((((offset + currentLength) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1), ' '))
            currentLength = (((currentLength - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
          if currentLength <= 4
            currentLength = linePortion
        jm_fn_4 = ->
          java_v = extraLines
          extraLines = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
          return java_v
        self\drawCenterString(graphics, string_, offset, currentLength, x, ((((y * 1) + (((index * 1) + (jm_fn_4)()) * self.charHeight_pDrawVerticalStringUtil)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        offset = (((offset + currentLength) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        currentLength = linePortion
      extraLines = (((extraLines - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return
DrawVerticalStringUtil.instance_f = DrawVerticalStringUtil.new()
return DrawVerticalStringUtil

