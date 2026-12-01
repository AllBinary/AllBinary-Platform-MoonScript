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
Graphics2D = java_lazy('java.awt.Graphics2D')
AffineTransform = java_lazy('java.awt.geom.AffineTransform')
BufferedImage = java_lazy('java.awt.image.BufferedImage')
Image = java_lazy('javax.microedition.lcdui.Image')
ImageCache = java_lazy('org.allbinary.image.ImageCache')
ImageCreationUtil = java_lazy('org.allbinary.media.image.ImageCreationUtil')
ImageJ2SEUtil = java_lazy('org.allbinary.media.image.ImageJ2SEUtil')
ImageUtil = java_lazy('org.allbinary.media.image.ImageUtil')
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
  self.imageUtil = ImageUtil.getInstance()
  self.imageJ2SEUtil = ImageJ2SEUtil.getInstance()
  self.imageCreationUtil = ImageCreationUtil.getInstance()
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
  width = originalImage\getWidth()
  height = originalImage\getHeight()
  scaleX = scaleNominatorX / scaleDenominatorX
  scaleY = scaleNominatorY / scaleDenominatorY
  image = nil
  if cached
    image = imageCache\get((getmetatable(self).javaClassName or getmetatable(self).className), java_int(((width + 0.0) * scaleX)), java_int(((height + 0.0) * scaleY)))
  else
    image = imageCache\get('createImage', java_int(((width + 0.0) * scaleX)), java_int(((height + 0.0) * scaleY)))
  self\scale(originalImage, image, scaleX, scaleY, true)
  return image
ImageScaleUtil.scale2 = (originalImage, originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY) =>
  if maxScaleX * originalImage\getWidth() > originalImageArray[1]\getWidth() or maxScaleY * originalImage\getHeight() > originalImageArray[1]\getHeight()
    originalImageArray[1] = self.imageCreationUtil\createImage(originalImage\getWidth(), originalImage\getHeight(), maxScaleX, maxScaleY)
  self\scale(originalImage, originalImageArray[1], scaleX, scaleY, false)
  return
ImageScaleUtil.scale = (originalImage, newMaxSizeImage, scaleX, scaleY, clear) =>
  bufferedImage = self.imageUtil\getBufferedImage(originalImage)
  newBufferedImage = self.imageUtil\getBufferedImage(newMaxSizeImage)
  at = AffineTransform.getScaleInstance(scaleX, scaleY)
  g = newBufferedImage\createGraphics()
  if clear
    g\setBackground(self.imageJ2SEUtil.TRANSPARENT_COLOR)
    g\clearRect(0, 0, newBufferedImage\getWidth(), newBufferedImage\getHeight())
  g\drawRenderedImage(bufferedImage, at)
  g\dispose()
  return
ImageScaleUtil.instance_f = ImageScaleUtil.new()
return ImageScaleUtil

