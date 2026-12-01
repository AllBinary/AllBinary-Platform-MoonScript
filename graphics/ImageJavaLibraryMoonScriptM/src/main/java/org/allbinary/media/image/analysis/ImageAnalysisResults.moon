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
ImageAnalysisResults = {}
package.loaded['org.allbinary.media.image.analysis.ImageAnalysisResults'] = ImageAnalysisResults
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
ImageColorRangeResults = java_lazy('org.allbinary.media.image.analysis.ImageColorRangeResults')
ImageColorResults = java_lazy('org.allbinary.media.image.analysis.ImageColorResults')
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
ImageAnalysisResults.__index = ImageAnalysisResults
ImageAnalysisResults.className = 'ImageAnalysisResults'
ImageAnalysisResults.javaClassName = 'org.allbinary.media.image.analysis.ImageAnalysisResults'
ImageAnalysisResults._init_fields = =>
  if self.imageColorRangeResults == nil
    self.imageColorRangeResults = nil
  if self.imageColorResults == nil
    self.imageColorResults = nil
  if self.averageAmbientLevel == nil
    self.averageAmbientLevel = 0.0
  return
ImageAnalysisResults._jinit = (self) ->
  ImageAnalysisResults._init_fields(self)
  self.imageColorRangeResults = ImageColorRangeResults.new()
  self.imageColorResults = ImageColorResults.new()
  return self
ImageAnalysisResults.new = (...) ->
  self = setmetatable({}, ImageAnalysisResults)
  ImageAnalysisResults._jinit(self, ...)
  return self
ImageAnalysisResults.getImageColorRangeResults = =>
  return self.imageColorRangeResults
ImageAnalysisResults.setImageColorRangeResults = (imageColorRangeResults) =>
  self.imageColorRangeResults = imageColorRangeResults
  return
ImageAnalysisResults.getAverageAmbientLevel = =>
  return self.averageAmbientLevel
ImageAnalysisResults.setAverageAmbientLevel = (averageAmbientLevel) =>
  self.averageAmbientLevel = averageAmbientLevel
  return
ImageAnalysisResults.getImageColorResults = =>
  return self.imageColorResults
ImageAnalysisResults.setImageColorResults = (imageColorResults) =>
  self.imageColorResults = imageColorResults
  return
return ImageAnalysisResults

