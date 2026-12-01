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
CanvasDrawLineString = {}
package.loaded['org.allbinary.graphics.draw.CanvasDrawLineString'] = CanvasDrawLineString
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
MyFontProcessor = java_lazy('org.allbinary.graphics.font.MyFontProcessor')
UpdateMyFontInterface = java_lazy('org.allbinary.graphics.font.UpdateMyFontInterface')
UpdateMyFontProcessor = java_lazy('org.allbinary.graphics.font.UpdateMyFontProcessor')
DrawStringUtil = java_lazy('org.allbinary.graphics.draw.DrawStringUtil')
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
CanvasDrawLineString.__index = CanvasDrawLineString
CanvasDrawLineString.className = 'CanvasDrawLineString'
CanvasDrawLineString.javaClassName = 'org.allbinary.graphics.draw.CanvasDrawLineString'
CanvasDrawLineString.java_implements = ' UpdateMyFontInterface '
CanvasDrawLineString.java_interfaces = ->
  return {UpdateMyFontInterface}
CanvasDrawLineString._init_fields = =>
  self.drawStringUtil = DrawStringUtil.getInstance()
  self.myFontProcessor = UpdateMyFontProcessor.new(self)
  if self.x == nil
    self.x = 0
  if self.y == nil
    self.y = 0
  self.fontHeight = 0
  return
CanvasDrawLineString._jinit = (self, x, y) ->
  CanvasDrawLineString._init_fields(self)
  self.x = x
  self.y = y
  return self
CanvasDrawLineString.new = (...) ->
  self = setmetatable({}, CanvasDrawLineString)
  CanvasDrawLineString._jinit(self, ...)
  return self
CanvasDrawLineString.updateMeasurement = (graphics) =>
  font = graphics\getFont()
  self.fontHeight = font\getHeight()
  self.myFontProcessor = MyFontProcessor.getInstance()
  return
CanvasDrawLineString.paint = (graphics, string_, line) =>
  self.myFontProcessor\process(graphics)
  self.drawStringUtil\drawCenterString(graphics, string_, 0, #string_, self.x, self.y + (line * self.fontHeight))
  return
CanvasDrawLineString.NULL_CANVAS_DRAW_LINE_STRING = CanvasDrawLineString.new(0, 0)
return CanvasDrawLineString

