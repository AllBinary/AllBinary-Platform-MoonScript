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
-- package org.allbinary.media.image
ImageScaleUtil = {}
package.loaded['org.allbinary.media.image.ImageScaleUtil'] = ImageScaleUtil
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
Image = java_lazy('javax.microedition.lcdui.Image')
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
GameFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.GameFeatureFactory')
ImageCache = java_lazy('org.allbinary.image.ImageCache')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
ImageCopyUtil = java_lazy('org.allbinary.media.image.ImageCopyUtil')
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
ImageScaleUtil.__index = ImageScaleUtil
ImageScaleUtil.className = 'ImageScaleUtil'
ImageScaleUtil.javaClassName = 'org.allbinary.media.image.ImageScaleUtil'
ImageScaleUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pImageScaleUtil = CommonStrings.getInstance()
  self.imageCopyUtil_pImageScaleUtil = ImageCopyUtil.getInstance()
  self.gameFeatureFactory_pImageScaleUtil = GameFeatureFactory.getInstance()
  self.features_pImageScaleUtil = Features.getInstance()
  self.NO_COPY_pImageScaleUtil = 'SWT should not copy images after initial loading as the alpha is not honored'
  return
ImageScaleUtil.getInstance = ->
  return ImageScaleUtil.instance_f
ImageScaleUtil._jinit = (self) ->
  ImageScaleUtil._init_fields(self)
  return self
ImageScaleUtil.new = (...) ->
  self = setmetatable({}, ImageScaleUtil)
  ImageScaleUtil._jinit(self, ...)
  return self
ImageScaleUtil.createImage2 = (imageCache, originalImage, scaleNominatorX, scaleDenominatorX, scaleNominatorY, scaleDenominatorY, cached) =>
  scaleNominatorX = scaleNominatorX + 0.0
  scaleDenominatorX = scaleDenominatorX + 0.0
  scaleNominatorY = scaleNominatorY + 0.0
  scaleDenominatorY = scaleDenominatorY + 0.0
  return self\createImage3(imageCache, originalImage, scaleNominatorX, scaleDenominatorX, scaleNominatorY, scaleDenominatorY, cached, true)
ImageScaleUtil.createImage3 = (imageCache, originalImage, scaleNominatorX, scaleDenominatorX, scaleNominatorY, scaleDenominatorY, cached, mutable) =>
  scaleNominatorX = scaleNominatorX + 0.0
  scaleDenominatorX = scaleDenominatorX + 0.0
  scaleNominatorY = scaleNominatorY + 0.0
  scaleDenominatorY = scaleDenominatorY + 0.0
  if not (self.features_pImageScaleUtil\isFeature(self.gameFeatureFactory_pImageScaleUtil.POST_IMAGE_LOADING_MODIFICATION))
    self.logUtil\putF(self.NO_COPY_pImageScaleUtil, self, self.commonStrings_pImageScaleUtil.CONSTRUCTOR)
    return originalImage
  width = originalImage\getWidth()
  height = originalImage\getHeight()
  scaleX = scaleNominatorX / scaleDenominatorX
  scaleY = scaleNominatorY / scaleDenominatorY
  scaledImage = self.imageCopyUtil_pImageScaleUtil\createImageWH(originalImage, java_int((scaleX * (width + 0.0))), java_int((scaleY * (height + 0.0))), mutable)
  return scaledImage
ImageScaleUtil.scale2 = (originalImage, originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY) =>
  scaleX = scaleX + 0.0
  scaleY = scaleY + 0.0
  maxScaleX = maxScaleX + 0.0
  maxScaleY = maxScaleY + 0.0
  self\scale(originalImage, originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY, true)
  return
ImageScaleUtil.scale = (originalImage, originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY, mutable) =>
  scaleX = scaleX + 0.0
  scaleY = scaleY + 0.0
  maxScaleX = maxScaleX + 0.0
  maxScaleY = maxScaleY + 0.0
  width = originalImage\getWidth()
  height = originalImage\getHeight()
  scaledImage = self.imageCopyUtil_pImageScaleUtil\createImageWH(originalImage, java_int((scaleX * (width + 0.0))), java_int((scaleY * (height + 0.0))), mutable)
  originalImageArray[1] = scaledImage
  return
ImageScaleUtil.instance_f = ImageScaleUtil.new()
return ImageScaleUtil

