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
ColorAverage = {}
package.loaded['org.allbinary.media.image.analysis.ColorAverage'] = ColorAverage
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
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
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
ColorAverage.__index = ColorAverage
ColorAverage.className = 'ColorAverage'
ColorAverage.javaClassName = 'org.allbinary.media.image.analysis.ColorAverage'
ColorAverage._init_fields = =>
  if self.avgRed == nil
    self.avgRed = 0.0
  if self.avgGreen == nil
    self.avgGreen = 0.0
  if self.avgBlue == nil
    self.avgBlue = 0.0
  return
ColorAverage._jinit = (self) ->
  ColorAverage._init_fields(self)
  self\setAvgRed(0)
  self\setAvgGreen(0)
  self\setAvgBlue(0)
  return self
ColorAverage.new = (...) ->
  self = setmetatable({}, ColorAverage)
  ColorAverage._jinit(self, ...)
  return self
ColorAverage.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append('getAvgRed(): ')
  stringBuffer\appendfloat(self\getAvgRed())
  stringBuffer\append(CommonSeps.getInstance().NEW_LINE)
  stringBuffer\append('getAvgRed(): ')
  stringBuffer\appendfloat(self\getAvgRed())
  stringBuffer\append(CommonSeps.getInstance().NEW_LINE)
  stringBuffer\append('getAvgGreen(): ')
  stringBuffer\appendfloat(self\getAvgGreen())
  stringBuffer\append(CommonSeps.getInstance().NEW_LINE)
  return tostring(stringBuffer)
ColorAverage.__tostring = (self) ->
  return self\toString()
ColorAverage.getAvgRed = =>
  return self.avgRed
ColorAverage.setAvgRed = (avgRed) =>
  self.avgRed = avgRed
  return
ColorAverage.getAvgGreen = =>
  return self.avgGreen
ColorAverage.setAvgGreen = (avgGreen) =>
  self.avgGreen = avgGreen
  return
ColorAverage.getAvgBlue = =>
  return self.avgBlue
ColorAverage.setAvgBlue = (avgBlue) =>
  self.avgBlue = avgBlue
  return
return ColorAverage

