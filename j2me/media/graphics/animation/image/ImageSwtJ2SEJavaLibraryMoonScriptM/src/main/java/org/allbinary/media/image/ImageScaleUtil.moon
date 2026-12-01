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
Image = java_lazy('javax.microedition.lcdui.Image')
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
GameFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.GameFeatureFactory')
ImageCache = java_lazy('org.allbinary.image.ImageCache')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
ImageCopyUtil = java_lazy('org.allbinary.media.image.ImageCopyUtil')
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
ImageScaleUtil.__index = ImageScaleUtil
ImageScaleUtil.className = 'ImageScaleUtil'
ImageScaleUtil.javaClassName = 'org.allbinary.media.image.ImageScaleUtil'
ImageScaleUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.imageCopyUtil = ImageCopyUtil.getInstance()
  self.gameFeatureFactory = GameFeatureFactory.getInstance()
  self.features = Features.getInstance()
  self.NO_COPY = 'SWT should not copy images after initial loading as the alpha is not honored'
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
  return self\createImage3(imageCache, originalImage, scaleNominatorX, scaleDenominatorX, scaleNominatorY, scaleDenominatorY, cached, true)
ImageScaleUtil.createImage3 = (imageCache, originalImage, scaleNominatorX, scaleDenominatorX, scaleNominatorY, scaleDenominatorY, cached, mutable) =>
  if not (self.features\isFeature(self.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION))
    self.logUtil\putF(self.NO_COPY, self, self.commonStrings.CONSTRUCTOR)
    return originalImage
  width = originalImage\getWidth()
  height = originalImage\getHeight()
  scaleX = scaleNominatorX / scaleDenominatorX
  scaleY = scaleNominatorY / scaleDenominatorY
  scaledImage = self.imageCopyUtil\createImageWH(originalImage, java_int((scaleX * (width + 0.0))), java_int((scaleY * (height + 0.0))), mutable)
  return scaledImage
ImageScaleUtil.scale2 = (originalImage, originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY) =>
  self\scale(originalImage, originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY, true)
  return
ImageScaleUtil.scale = (originalImage, originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY, mutable) =>
  width = originalImage\getWidth()
  height = originalImage\getHeight()
  scaledImage = self.imageCopyUtil\createImageWH(originalImage, java_int((scaleX * (width + 0.0))), java_int((scaleY * (height + 0.0))), mutable)
  originalImageArray[1] = scaledImage
  return
ImageScaleUtil.instance_f = ImageScaleUtil.new()
return ImageScaleUtil

