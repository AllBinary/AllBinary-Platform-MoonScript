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
ImageColorRangeResults = {}
package.loaded['org.allbinary.media.image.analysis.ImageColorRangeResults'] = ImageColorRangeResults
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
ColorRange = java_lazy('org.allbinary.media.image.analysis.ColorRange')
ColorRangeInterface = java_lazy('org.allbinary.media.image.analysis.ColorRangeInterface')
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
ImageColorRangeResults.__index = ImageColorRangeResults
ImageColorRangeResults.className = 'ImageColorRangeResults'
ImageColorRangeResults.javaClassName = 'org.allbinary.media.image.analysis.ImageColorRangeResults'
ImageColorRangeResults._init_fields = =>
  if self.colorRangeInterface == nil
    self.colorRangeInterface = nil
  if self.matchingPixelsChecked == nil
    self.matchingPixelsChecked = 0
  if self.totalPixelsChecked == nil
    self.totalPixelsChecked = 0
  return
ImageColorRangeResults._jinit = (self) ->
  ImageColorRangeResults._init_fields(self)
  self\setColorRangeInterface(ColorRange.new())
  return self
ImageColorRangeResults.new = (...) ->
  self = setmetatable({}, ImageColorRangeResults)
  ImageColorRangeResults._jinit(self, ...)
  return self
ImageColorRangeResults.getColorRangeInterface = =>
  return self.colorRangeInterface
ImageColorRangeResults.setColorRangeInterface = (colorRangeInterface) =>
  self.colorRangeInterface = colorRangeInterface
  return
ImageColorRangeResults.getMatchingPixelsChecked = =>
  return self.matchingPixelsChecked
ImageColorRangeResults.setMatchingPixelsChecked = (matchingPixelsChecked) =>
  self.matchingPixelsChecked = matchingPixelsChecked
  return
ImageColorRangeResults.addMatchingPixelsChecked = =>
  self.matchingPixelsChecked = self.matchingPixelsChecked + 1
  return
ImageColorRangeResults.getTotalPixelsChecked = =>
  return self.totalPixelsChecked
ImageColorRangeResults.addTotalPixelsChecked = =>
  self.totalPixelsChecked = self.totalPixelsChecked + 1
  return
ImageColorRangeResults.setTotalPixelsChecked = (totalPixelsChecked) =>
  self.totalPixelsChecked = totalPixelsChecked
  return
ImageColorRangeResults.getPercent = =>
  return ((self\getMatchingPixelsChecked() + 0.0) / (self\getTotalPixelsChecked() + 0.0))
return ImageColorRangeResults

