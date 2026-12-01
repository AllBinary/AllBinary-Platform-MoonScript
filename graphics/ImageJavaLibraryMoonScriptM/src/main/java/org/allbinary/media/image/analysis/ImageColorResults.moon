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
ImageColorResults = {}
package.loaded['org.allbinary.media.image.analysis.ImageColorResults'] = ImageColorResults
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
ColorAverage = java_lazy('org.allbinary.media.image.analysis.ColorAverage')
ColorRange = java_lazy('org.allbinary.media.image.analysis.ColorRange')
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
ImageColorResults.__index = ImageColorResults
ImageColorResults.className = 'ImageColorResults'
ImageColorResults.javaClassName = 'org.allbinary.media.image.analysis.ImageColorResults'
ImageColorResults._init_fields = =>
  if self.colorRange == nil
    self.colorRange = nil
  if self.colorAverage == nil
    self.colorAverage = nil
  return
ImageColorResults._jinit = (self) ->
  ImageColorResults._init_fields(self)
  self\setColorRange(ColorRange.new())
  self\getColorRange()\setMaxRed(-1)
  self\getColorRange()\setMaxGreen(-1)
  self\getColorRange()\setMaxBlue(-1)
  self\getColorRange()\setMinRed(256)
  self\getColorRange()\setMinGreen(256)
  self\getColorRange()\setMinBlue(256)
  self\setColorAverage(ColorAverage.new())
  return self
ImageColorResults.new = (...) ->
  self = setmetatable({}, ImageColorResults)
  ImageColorResults._jinit(self, ...)
  return self
ImageColorResults.getColorRange = =>
  return self.colorRange
ImageColorResults.setColorRange = (colorRange) =>
  self.colorRange = colorRange
  return
ImageColorResults.getColorAverage = =>
  return self.colorAverage
ImageColorResults.setColorAverage = (colorAverage) =>
  self.colorAverage = colorAverage
  return
return ImageColorResults

