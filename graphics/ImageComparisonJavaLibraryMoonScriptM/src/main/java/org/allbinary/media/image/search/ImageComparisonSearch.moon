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
-- package org.allbinary.media.image.search
ImageComparisonSearch = {}
package.loaded['org.allbinary.media.image.search.ImageComparisonSearch'] = ImageComparisonSearch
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
BufferedImage = java_lazy('java.awt.image.BufferedImage')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
ImageUtil = java_lazy('org.allbinary.media.image.ImageUtil')
PixelDelta = java_lazy('org.allbinary.media.image.comparison.pixel.PixelDelta')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
ImageComparisonSearch.__index = ImageComparisonSearch
ImageComparisonSearch.className = 'ImageComparisonSearch'
ImageComparisonSearch.javaClassName = 'org.allbinary.media.image.search.ImageComparisonSearch'
ImageComparisonSearch._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.isSameHeight == nil
    self.isSameHeight = false
  if self.isSameWidth == nil
    self.isSameWidth = false
  if self.pixelsThatMatch == nil
    self.pixelsThatMatch = 0
  if self.pixelsIgnored == nil
    self.pixelsIgnored = 0
  if self.imageHeight == nil
    self.imageHeight = 0
  if self.imageWidth == nil
    self.imageWidth = 0
  if self.tolerance == nil
    self.tolerance = 0
  if self.nonMatchingPixelVector == nil
    self.nonMatchingPixelVector = nil
  if self.bufferedImages == nil
    self.bufferedImages = nil
  self.matchingPercent = ((-1) + 0.0)
  return
ImageComparisonSearch._jinit = (self, bufferedImage, bufferedImage2, tolerance) ->
  ImageComparisonSearch._init_fields(self)
  self.nonMatchingPixelVector = BasicArrayListD.new()
  self\setBufferedImages(java_new_array(nil, 2))
  self\getBufferedImages()[1] = bufferedImage
  self\getBufferedImages()[2] = bufferedImage2
  self.imageHeight = bufferedImage\getHeight()
  self.imageWidth = bufferedImage\getWidth()
  if not rawequal(bufferedImage\getHeight(), bufferedImage2\getHeight())
    self.isSameHeight = false
    if self.imageHeight > bufferedImage2\getHeight()
      self.imageHeight = bufferedImage2\getHeight()
  else
    self.isSameHeight = true
  if not rawequal(bufferedImage\getWidth(), bufferedImage2\getWidth())
    self.isSameWidth = false
    if self.imageWidth > bufferedImage2\getWidth()
      self.imageWidth = bufferedImage2\getWidth()
  else
    self.isSameWidth = true
  if (not (self.isSameWidth)) or (not (self.isSameHeight))
    imageUtil = ImageUtil.getInstance()
    self.logUtil\putF('Images were not the same size? Most likely a resolution change.', self, self.commonStrings.CONSTRUCTOR)
    self.logUtil\putF(require('allbinary_java').to_string('1: ') .. require('allbinary_java').to_string(imageUtil\toString(bufferedImage)), self, self.commonStrings.CONSTRUCTOR)
    self.logUtil\putF(require('allbinary_java').to_string('2: ') .. require('allbinary_java').to_string(imageUtil\toString(bufferedImage2)), self, self.commonStrings.CONSTRUCTOR)
  return self
ImageComparisonSearch.new = (...) ->
  self = setmetatable({}, ImageComparisonSearch)
  ImageComparisonSearch._jinit(self, ...)
  return self
ImageComparisonSearch.getMatchingPercent = =>
  if rawequal(self.matchingPercent, ((-1) + 0.0))
    self.matchingPercent = (self.pixelsThatMatch + 0.0) / ((self.imageWidth * self.imageHeight) + 0.0)
  return self.matchingPercent
ImageComparisonSearch.add = (pixel) =>
  self.nonMatchingPixelVector\add(pixel)
  return
ImageComparisonSearch.getNonMatchingPixelVector = =>
  return self.nonMatchingPixelVector
ImageComparisonSearch.toString = =>
  return require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('ImageComparisonInfo: ') .. require('allbinary_java').to_string(' Number Of Matching Pixels: ')) .. require('allbinary_java').to_string(self.pixelsThatMatch)) .. require('allbinary_java').to_string('\nNumber Of Non-Matching Pixels: ')) .. require('allbinary_java').to_string(self\getNonMatchingPixelVector()\size())) .. require('allbinary_java').to_string('\nNumber Of Pixels Ignored: ')) .. require('allbinary_java').to_string(self.pixelsIgnored)) .. require('allbinary_java').to_string('\nMatching Percentage: ')) .. require('allbinary_java').to_string(self\getMatchingPercent())
ImageComparisonSearch.__tostring = (self) ->
  return self\toString()
ImageComparisonSearch.getBufferedImages = =>
  return self.bufferedImages
ImageComparisonSearch.setBufferedImages = (bufferedImages) =>
  self.bufferedImages = bufferedImages
  return
ImageComparisonSearch.getTolerance = =>
  return self.tolerance
ImageComparisonSearch.setTolerance = (tolerance) =>
  self.tolerance = tolerance
  return
return ImageComparisonSearch

