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
Font = java_lazy('javax.microedition.lcdui.Font')
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
AndroidUtil = java_lazy('org.allbinary.AndroidUtil')
J2MEUtil = java_lazy('org.allbinary.J2MEUtil')
Anchor = java_lazy('org.allbinary.graphics.Anchor')
OpenGLFeatureUtil = java_lazy('org.allbinary.graphics.opengles.OpenGLFeatureUtil')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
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
DrawVerticalStringUtil.__index = DrawVerticalStringUtil
DrawVerticalStringUtil.className = 'DrawVerticalStringUtil'
DrawVerticalStringUtil.javaClassName = 'org.allbinary.graphics.draw.DrawVerticalStringUtil'
DrawVerticalStringUtil._init_fields = =>
  self.EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING
  self.anchor = Anchor.TOP_LEFT
  if self.charHeight == nil
    self.charHeight = 0
  if self.offsetY == nil
    self.offsetY = 0
  self.offsetXArray = NullUtil.getInstance().NULL_INT_ARRAY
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
  self.charHeight = font\getHeight()
  self.offsetY = 0
  if J2MEUtil.isHTML()
    self.charHeight = self.charHeight + (1)
  elseif openGLFeatureUtil\isAnyThreed()
    self.charHeight = self.charHeight + (2)
    if AndroidUtil.isAndroid()
      nil
    else
      self.offsetY = 2 + (java_idiv(self.charHeight * 2, 3))
  size = #string_
  aChar = '\0'
  offsetXArray = java_typed_array('I', java_new_array(0, size))
  for index = size - 1, 0, -1
    aChar = string.sub(string_, (index) + 1, (index) + 1)
    if openGLFeatureUtil\isAnyThreed()
      offsetXArray[index + 1] = font\charWidth(aChar) / 2
  self.offsetXArray = offsetXArray
  return
DrawVerticalStringUtil.paintVerticle = (graphics, string_, x, y, anchor) =>
  size = #string_
  aChar = '\0'
  for index = size - 1, 0, -1
    aChar = string.sub(string_, (index) + 1, (index) + 1)
    graphics\drawChar(aChar, x + self.offsetXArray[index + 1], y + (self.charHeight * index) + self.offsetY, anchor)
  return
DrawVerticalStringUtil.drawCenterString = (graphics, string_, offset, length, x, y) =>
  width = (((graphics\getFont()\substringWidth(string_, offset, length)) // (1 << (1))))
  jm_fn_3 = ->
    graphics\drawSubstring(string_, offset, length, x - width, y, self.anchor)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    PreLogUtil.put(tostring(StringMaker.new()\append('Exception: stringLength: ')\appendint(#string_)\append(' offset: ')\appendint(offset)\append(' currentLength: ')\appendint(length)), self, 'drawCenterString')
  return
DrawVerticalStringUtil.drawCenterStrings = (graphics, stringArray, maxWidth, x, y) =>
  extraLines = 0
  for index = 0, (stringArray.n or (#stringArray)) - 1
    string_ = stringArray[index + 1]
    if not rawequal(string_, self.EMPTY_STRING)
      width = graphics\getFont()\stringWidth(string_)
      minTotalLines = 1
      if width > maxWidth
        minTotalLines = (java_idiv(width, maxWidth)) + 1
      linePortion = java_idiv(#string_, minTotalLines)
      offset = 0
      currentLength = linePortion
      size = #string_
      while offset < size
        if offset + currentLength > size
          currentLength = size - offset
        if not rawequal(offset + currentLength, size)
          while currentLength > 0 and (not rawequal(stringArray[index + 1]\charAt(offset + currentLength), ' '))
            currentLength = currentLength - 1
          if currentLength <= 4
            currentLength = linePortion
        jm_fn_4 = ->
          value = extraLines
          extraLines = value + 1
          return value
        self\drawCenterString(graphics, string_, offset, currentLength, x, y + ((index + (jm_fn_4)()) * self.charHeight))
        offset = offset + currentLength
        currentLength = linePortion
      extraLines = extraLines - 1
  return
DrawVerticalStringUtil.instance_f = DrawVerticalStringUtil.new()
return DrawVerticalStringUtil

