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
KeyValueDrawCharArray = {}
package.loaded['org.allbinary.graphics.draw.KeyValueDrawCharArray'] = KeyValueDrawCharArray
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
CharArrayFactory = java_lazy('org.allbinary.logic.java.character.CharArrayFactory')
MyFontProcessor = java_lazy('org.allbinary.graphics.font.MyFontProcessor')
UpdateMyFontInterface = java_lazy('org.allbinary.graphics.font.UpdateMyFontInterface')
UpdateMyFontProcessor = java_lazy('org.allbinary.graphics.font.UpdateMyFontProcessor')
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
KeyValueDrawCharArray.__index = KeyValueDrawCharArray
KeyValueDrawCharArray.className = 'KeyValueDrawCharArray'
KeyValueDrawCharArray.javaClassName = 'org.allbinary.graphics.draw.KeyValueDrawCharArray'
KeyValueDrawCharArray.java_implements = ' UpdateMyFontInterface '
KeyValueDrawCharArray.java_interfaces = ->
  return {UpdateMyFontInterface}
KeyValueDrawCharArray._init_fields = =>
  self.myFontProcessor = UpdateMyFontProcessor.new(self)
  if self.LABEL == nil
    self.LABEL = nil
  if self.labelX == nil
    self.labelX = 0
  if self.valueX == nil
    self.valueX = 0
  self.value = CharArrayFactory.getInstance()\getZeroCharArray()
  if self.len == nil
    self.len = 0
  return
KeyValueDrawCharArray._jinit = (self, label, x) ->
  KeyValueDrawCharArray._init_fields(self)
  self.LABEL = label
  self.labelX = x
  return self
KeyValueDrawCharArray.new = (...) ->
  self = setmetatable({}, KeyValueDrawCharArray)
  KeyValueDrawCharArray._jinit(self, ...)
  return self
KeyValueDrawCharArray.updateMeasurement = (graphics) =>
  labelWidth = graphics\getFont()\stringWidth(self.LABEL) - (#self.LABEL)
  self.valueX = labelWidth + self.labelX
  self.myFontProcessor = MyFontProcessor.getInstance()
  return
KeyValueDrawCharArray.paint = (graphics, y) =>
  self.myFontProcessor\process(graphics)
  graphics\drawString(self.LABEL, self.labelX, y, 0)
  graphics\drawChars(self.value, 0, self.len, self.valueX, y, 0)
  return
KeyValueDrawCharArray.update = (value, len) =>
  self.value = value
  self.len = len
  return
return KeyValueDrawCharArray

