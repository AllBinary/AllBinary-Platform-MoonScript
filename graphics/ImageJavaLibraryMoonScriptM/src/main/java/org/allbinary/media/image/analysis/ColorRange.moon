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
-- package org.allbinary.media.image.analysis
ColorRange = {}
package.loaded['org.allbinary.media.image.analysis.ColorRange'] = ColorRange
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
Color = java_lazy('java.awt.Color')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
ColorRangeInterface = require('org.allbinary.media.image.analysis.ColorRangeInterface')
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
ColorRange.__index = ColorRange
ColorRange.className = 'ColorRange'
ColorRange.javaClassName = 'org.allbinary.media.image.analysis.ColorRange'
ColorRange.java_implements = ' ColorRangeInterface '
ColorRange.java_interfaces = ->
  return {ColorRangeInterface}
ColorRange._init_fields = =>
  if self.minRed == nil
    self.minRed = 0
  if self.maxRed == nil
    self.maxRed = 0
  if self.minGreen == nil
    self.minGreen = 0
  if self.maxGreen == nil
    self.maxGreen = 0
  if self.minBlue == nil
    self.minBlue = 0
  if self.maxBlue == nil
    self.maxBlue = 0
  return
ColorRange._jinit = (self) ->
  ColorRange._init_fields(self)
  self.minRed = 0
  self.maxRed = 0
  self.minGreen = 0
  self.maxGreen = 0
  self.minBlue = 0
  self.maxBlue = 0
  return self
ColorRange.new = (...) ->
  self = setmetatable({}, ColorRange)
  ColorRange._jinit(self, ...)
  return self
ColorRange.getMinRed = =>
  return self.minRed
ColorRange.setMinRed = (minRed) =>
  self.minRed = minRed
  return
ColorRange.getMaxRed = =>
  return self.maxRed
ColorRange.setMaxRed = (maxRed) =>
  self.maxRed = maxRed
  return
ColorRange.getMinGreen = =>
  return self.minGreen
ColorRange.setMinGreen = (minGreen) =>
  self.minGreen = minGreen
  return
ColorRange.getMaxGreen = =>
  return self.maxGreen
ColorRange.setMaxGreen = (maxGreen) =>
  self.maxGreen = maxGreen
  return
ColorRange.getMinBlue = =>
  return self.minBlue
ColorRange.setMinBlue = (minBlue) =>
  self.minBlue = minBlue
  return
ColorRange.getMaxBlue = =>
  return self.maxBlue
ColorRange.setMaxBlue = (maxBlue) =>
  self.maxBlue = maxBlue
  return
ColorRange.isInRange = (color) =>
  if color\getRed() >= self\getMinRed() and color\getRed() <= self\getMaxRed() and color\getGreen() >= self\getMinGreen() and color\getGreen() <= self\getMaxGreen() and color\getBlue() >= self\getMinBlue() and color\getBlue() <= self\getMaxBlue()
    return true
  else
    return false
  return
ColorRange.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append('getMinRed(): ')
  stringBuffer\appendint(self\getMinRed())
  stringBuffer\append(CommonSeps.getInstance().NEW_LINE)
  stringBuffer\append('getMaxRed(): ')
  stringBuffer\appendint(self\getMaxRed())
  stringBuffer\append(CommonSeps.getInstance().NEW_LINE)
  stringBuffer\append('getMinGreen(): ')
  stringBuffer\appendint(self\getMinGreen())
  stringBuffer\append(CommonSeps.getInstance().NEW_LINE)
  stringBuffer\append('getMaxGreen(): ')
  stringBuffer\appendint(self\getMaxGreen())
  stringBuffer\append(CommonSeps.getInstance().NEW_LINE)
  stringBuffer\append('getMinBlue(): ')
  stringBuffer\appendint(self\getMinGreen())
  stringBuffer\append(CommonSeps.getInstance().NEW_LINE)
  stringBuffer\append('getMaxBlue(): ')
  stringBuffer\appendint(self\getMaxBlue())
  return tostring(stringBuffer)
ColorRange.__tostring = (self) ->
  return self\toString()
return ColorRange

