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
DrawStringUtil = {}
package.loaded['org.allbinary.graphics.draw.DrawStringUtil'] = DrawStringUtil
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
DrawStringUtil.__index = DrawStringUtil
DrawStringUtil.className = 'DrawStringUtil'
DrawStringUtil.javaClassName = 'org.allbinary.graphics.draw.DrawStringUtil'
DrawStringUtil._init_fields = =>
  self.EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING
  self.anchor = Anchor.TOP_LEFT
  return
DrawStringUtil._jinit = (self) ->
  DrawStringUtil._init_fields(self)
  return self
DrawStringUtil.new = ->
  return DrawStringUtil._jinit(setmetatable({}, DrawStringUtil))
DrawStringUtil.getInstance = ->
  return DrawStringUtil.instance_f
DrawStringUtil.drawCenterString = (graphics, string_, offset, length, x, y) =>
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
DrawStringUtil.drawCenterStrings = (graphics, stringArray, maxWidth, charHeight, x, y) =>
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
        self\drawCenterString(graphics, string_, offset, currentLength, x, y + ((index + (jm_fn_4)()) * charHeight))
        offset = offset + currentLength
        currentLength = linePortion
      extraLines = extraLines - 1
  return
DrawStringUtil.instance_f = DrawStringUtil.new()
return DrawStringUtil

