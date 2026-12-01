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
-- package org.allbinary.media.image.comparison
ImageComparisonResult = {}
package.loaded['org.allbinary.media.image.comparison.ImageComparisonResult'] = ImageComparisonResult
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
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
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
ImageComparisonResult.__index = ImageComparisonResult
ImageComparisonResult.className = 'ImageComparisonResult'
ImageComparisonResult.javaClassName = 'org.allbinary.media.image.comparison.ImageComparisonResult'
ImageComparisonResult._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.bufferedImages = java_new_array(nil, 2)
  if self.name_f == nil
    self.name_f = nil
  if self.isSameHeight == nil
    self.isSameHeight = false
  if self.isSameWidth == nil
    self.isSameWidth = false
  if self.imageHeight == nil
    self.imageHeight = 0
  if self.imageWidth == nil
    self.imageWidth = 0
  if self.nonMatchingPixelVector == nil
    self.nonMatchingPixelVector = nil
  if self.frameOne == nil
    self.frameOne = nil
  if self.frameTwo == nil
    self.frameTwo = nil
  if self.pixelsThatMatch == nil
    self.pixelsThatMatch = 0
  if self.pixelsIgnored == nil
    self.pixelsIgnored = 0
  if self.tolerance == nil
    self.tolerance = 0
  self.matchingPercent = ((-1) + 0.0)
  return
ImageComparisonResult._jinit = (self, name, bufferedImage, bufferedImage2, frameOne, frameTwo, tolerance) ->
  ImageComparisonResult._init_fields(self)
  self.name_f = name
  self.nonMatchingPixelVector = BasicArrayListD.new()
  self.bufferedImages[1] = bufferedImage
  self.bufferedImages[2] = bufferedImage2
  self.frameOne = frameOne
  self.frameTwo = frameTwo
  self\setTolerance(0)
  imageHeight = bufferedImage\getHeight()
  imageWidth = bufferedImage\getWidth()
  if not rawequal(bufferedImage\getHeight(), bufferedImage2\getHeight())
    self.isSameHeight = false
    if imageHeight > bufferedImage2\getHeight()
      imageHeight = bufferedImage2\getHeight()
  else
    self.isSameHeight = true
  if not rawequal(bufferedImage\getWidth(), bufferedImage2\getWidth())
    self.isSameWidth = false
    if imageWidth > bufferedImage2\getWidth()
      imageWidth = bufferedImage2\getWidth()
  else
    self.isSameWidth = true
  self.imageWidth = imageWidth
  self.imageHeight = imageHeight
  if (not (self.isSameWidth)) or (not (self.isSameHeight))
    imageUtil = ImageUtil.getInstance()
    self.logUtil\putF('Images were not the same size? Most likely a resolution change.', self, self.commonStrings.CONSTRUCTOR)
    self.logUtil\putF(require('allbinary_java').to_string('1: ') .. require('allbinary_java').to_string(imageUtil\toString(bufferedImage)), self, self.commonStrings.CONSTRUCTOR)
    self.logUtil\putF(require('allbinary_java').to_string('2: ') .. require('allbinary_java').to_string(imageUtil\toString(bufferedImage2)), self, self.commonStrings.CONSTRUCTOR)
  return self
ImageComparisonResult.new = (...) ->
  self = setmetatable({}, ImageComparisonResult)
  ImageComparisonResult._jinit(self, ...)
  return self
ImageComparisonResult.getMatchingPercent = =>
  if rawequal(self.matchingPercent, ((-1) + 0.0))
    self.matchingPercent = (self.pixelsThatMatch + 0.0) / ((self.imageWidth * self.imageHeight) + 0.0)
  return self.matchingPercent
ImageComparisonResult.add = (pixel) =>
  self.nonMatchingPixelVector\add(pixel)
  return
ImageComparisonResult.getNonMatchingPixelVector = =>
  return self.nonMatchingPixelVector
ImageComparisonResult.toString = =>
  return tostring(StringMaker.new()\append('ImageComparisonInfo: ')\append(self.name_f)\append(' Number Of Matching Pixels: ')\appendint(self.pixelsThatMatch)\append('\nNumber Of Non-Matching Pixels: ')\appendint(self\getNonMatchingPixelVector()\size())\append('\nNumber Of Pixels Ignored: ')\appendint(self.pixelsIgnored)\append('\nMatching Percentage: ')\appendfloat(self\getMatchingPercent()))
ImageComparisonResult.__tostring = (self) ->
  return self\toString()
ImageComparisonResult.getBufferedImages = =>
  return self.bufferedImages
ImageComparisonResult.getTolerance = =>
  return self.tolerance
ImageComparisonResult.setTolerance = (tolerance) =>
  self.tolerance = tolerance
  return
ImageComparisonResult.getFrameOne = =>
  return self.frameOne
ImageComparisonResult.getFrameTwo = =>
  return self.frameTwo
return ImageComparisonResult

