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
KeyValueDrawString = {}
package.loaded['org.allbinary.graphics.draw.KeyValueDrawString'] = KeyValueDrawString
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
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
MyFontProcessor = java_lazy('org.allbinary.graphics.font.MyFontProcessor')
UpdateMyFontInterface = java_lazy('org.allbinary.graphics.font.UpdateMyFontInterface')
UpdateMyFontProcessor = java_lazy('org.allbinary.graphics.font.UpdateMyFontProcessor')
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
KeyValueDrawString.__index = KeyValueDrawString
KeyValueDrawString.className = 'KeyValueDrawString'
KeyValueDrawString.javaClassName = 'org.allbinary.graphics.draw.KeyValueDrawString'
KeyValueDrawString.java_implements = ' UpdateMyFontInterface '
KeyValueDrawString.java_interfaces = ->
  return {UpdateMyFontInterface}
KeyValueDrawString._init_fields = =>
  self.myFontProcessor = UpdateMyFontProcessor.new(self)
  if self.LABEL == nil
    self.LABEL = nil
  if self.labelX == nil
    self.labelX = 0
  if self.valueX == nil
    self.valueX = 0
  self.value = StringUtil.getInstance().EMPTY_STRING
  return
KeyValueDrawString._jinit = (self, label, x) ->
  KeyValueDrawString._init_fields(self)
  self.LABEL = label
  self.labelX = x
  return self
KeyValueDrawString.new = (...) ->
  self = setmetatable({}, KeyValueDrawString)
  KeyValueDrawString._jinit(self, ...)
  return self
KeyValueDrawString.updateMeasurement = (graphics) =>
  labelWidth = graphics\getFont()\stringWidth(self.LABEL) - (#self.LABEL)
  self.valueX = labelWidth + self.labelX
  self.myFontProcessor = MyFontProcessor.getInstance()
  return
KeyValueDrawString.paint = (graphics, y) =>
  self.myFontProcessor\process(graphics)
  graphics\drawString(self.LABEL, self.labelX, y, 0)
  graphics\drawString(self.value, self.valueX, y, 0)
  return
KeyValueDrawString.update = (value) =>
  self.value = value
  return
return KeyValueDrawString

