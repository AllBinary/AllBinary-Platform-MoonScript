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
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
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
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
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
  if self.tolerance_pImageComparisonSearch == nil
    self.tolerance_pImageComparisonSearch = 0
  if self.nonMatchingPixelVector_pImageComparisonSearch == nil
    self.nonMatchingPixelVector_pImageComparisonSearch = nil
  if self.bufferedImages_pImageComparisonSearch == nil
    self.bufferedImages_pImageComparisonSearch = nil
  self.matchingPercent_pImageComparisonSearch = ((-(1)) + 0.0)
  return
ImageComparisonSearch._jinit = (self, bufferedImage, bufferedImage2, tolerance) ->
  ImageComparisonSearch._init_fields(self)
  self.nonMatchingPixelVector_pImageComparisonSearch = BasicArrayListD.new()
  self\setBufferedImages(java_new_array(nil, 2))
  do
    java_a, java_i = self\getBufferedImages(), 0
    java_a[java_i + 1] = bufferedImage
  do
    java_a, java_i = self\getBufferedImages(), 1
    java_a[java_i + 1] = bufferedImage2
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
    self.logUtil\putF('1: ' .. require('allbinary_java').to_string(imageUtil\toString(bufferedImage)), self, self.commonStrings.CONSTRUCTOR)
    self.logUtil\putF('2: ' .. require('allbinary_java').to_string(imageUtil\toString(bufferedImage2)), self, self.commonStrings.CONSTRUCTOR)
  return self
ImageComparisonSearch.new = (...) ->
  self = setmetatable({}, ImageComparisonSearch)
  ImageComparisonSearch._jinit(self, ...)
  return self
ImageComparisonSearch.getMatchingPercent = =>
  if rawequal(self.matchingPercent_pImageComparisonSearch, ((-(1)) + 0.0))
    self.matchingPercent_pImageComparisonSearch = (self.pixelsThatMatch + 0.0) / (((((self.imageWidth * self.imageHeight) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0.0)
  return self.matchingPercent_pImageComparisonSearch
ImageComparisonSearch.add = (pixel) =>
  self.nonMatchingPixelVector_pImageComparisonSearch\add(pixel)
  return
ImageComparisonSearch.getNonMatchingPixelVector = =>
  return self.nonMatchingPixelVector_pImageComparisonSearch
ImageComparisonSearch.toString = =>
  return 'ImageComparisonInfo: ' .. ' Number Of Matching Pixels: ' .. require('allbinary_java').to_string(self.pixelsThatMatch) .. '\nNumber Of Non-Matching Pixels: ' .. require('allbinary_java').to_string(self\getNonMatchingPixelVector()\size()) .. '\nNumber Of Pixels Ignored: ' .. require('allbinary_java').to_string(self.pixelsIgnored) .. '\nMatching Percentage: ' .. require('allbinary_java').float_to_string(self\getMatchingPercent())
ImageComparisonSearch.__tostring = (self) ->
  return self\toString()
ImageComparisonSearch.getBufferedImages = =>
  return self.bufferedImages_pImageComparisonSearch
ImageComparisonSearch.setBufferedImages = (bufferedImages) =>
  self.bufferedImages_pImageComparisonSearch = bufferedImages
  return
ImageComparisonSearch.getTolerance = =>
  return self.tolerance_pImageComparisonSearch
ImageComparisonSearch.setTolerance = (tolerance) =>
  self.tolerance_pImageComparisonSearch = tolerance
  return
return ImageComparisonSearch

