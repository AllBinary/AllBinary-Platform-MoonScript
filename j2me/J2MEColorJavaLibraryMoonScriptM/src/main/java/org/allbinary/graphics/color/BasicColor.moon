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
JsType = java_lazy('jsinterop.annotations.JsType')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
JsMethod = java_lazy('jsinterop.annotations.JsMethod')
JsConstructor = java_lazy('jsinterop.annotations.JsConstructor')
JsProperty = java_lazy('jsinterop.annotations.JsProperty')
BasicColorUtil = java_lazy('org.allbinary.graphics.color.BasicColorUtil')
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
BasicColor.__index = BasicColor
BasicColor.className = 'BasicColor'
BasicColor.javaClassName = 'org.allbinary.graphics.color.BasicColor'
BasicColor._init_fields = =>
  if self.name_f == nil
    self.name_f = nil
  if self.value == nil
    self.value = 0
  if self.redComponent == nil
    self.redComponent = 0.0
  if self.greenComponent == nil
    self.greenComponent = 0.0
  if self.blueComponent == nil
    self.blueComponent = 0.0
  if self.alphaComponent == nil
    self.alphaComponent = 0.0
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
  self.name_f = name
  tempValue = 0
  basicColorUtil = BasicColorUtil.getInstance()
  if basicColorUtil.isAlpha
    if basicColorUtil.ffOpaque
      tempValue = alphaValue | value
    else
      tempValue = 0x00000000 | value
  else
    tempValue = value
  alphaInt = ((((tempValue) // (1 << (24)))) & 255)
  self.alpha = alphaInt
  self.alphaComponent = ((alphaInt + 0.0)) / 255.0
  redInt = ((((tempValue) // (1 << (16)))) & 255)
  self.red = redInt
  self.redComponent = ((redInt + 0.0)) / 255.0
  greenInt = ((((tempValue) // (1 << (8)))) & 255)
  self.green = greenInt
  self.greenComponent = ((greenInt + 0.0)) / 255.0
  blueInt = ((tempValue) & 255)
  self.blue = blueInt
  self.blueComponent = ((blueInt + 0.0)) / 255.0
  self.value = tempValue
  return self
BasicColor.new = (...) ->
  self = setmetatable({}, BasicColor)
  BasicColor._jinit(self, ...)
  return self
BasicColor.intValue = =>
  return self.value
BasicColor.toInt = =>
  return self.value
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
  stringBuffer\appendint(self.value)
  return tostring(stringBuffer)
BasicColor.__tostring = (self) ->
  return self\toString()
BasicColor.getName = =>
  return self.name_f
BasicColor.getRedComponent = =>
  return self.redComponent
BasicColor.getGreenComponent = =>
  return self.greenComponent
BasicColor.getBlueComponent = =>
  return self.blueComponent
BasicColor.getAlphaComponent = =>
  return self.alphaComponent
return BasicColor

