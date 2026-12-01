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
ImageSwtRotationUtil = {}
package.loaded['org.allbinary.media.image.ImageSwtRotationUtil'] = ImageSwtRotationUtil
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
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
GameFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.GameFeatureFactory')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
SWT = java_lazy('org.eclipse.swt.SWT')
GC = java_lazy('org.eclipse.swt.graphics.GC')
ImageData = java_lazy('org.eclipse.swt.graphics.ImageData')
Image = java_lazy('org.eclipse.swt.graphics.Image')
ImageUtil = java_lazy('org.allbinary.media.image.ImageUtil')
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
ImageSwtRotationUtil.__index = ImageSwtRotationUtil
ImageSwtRotationUtil.className = 'ImageSwtRotationUtil'
ImageSwtRotationUtil.javaClassName = 'org.allbinary.media.image.ImageSwtRotationUtil'
ImageSwtRotationUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.imageUtil = ImageUtil.getInstance()
  self.gameFeatureFactory = GameFeatureFactory.getInstance()
  self.features = Features.getInstance()
  self.NO_COPY = 'SWT should not copy images after initial loading as the alpha is not honored'
  return
ImageSwtRotationUtil.getInstance = ->
  return ImageSwtRotationUtil.instance_f
ImageSwtRotationUtil._jinit = (self) ->
  ImageSwtRotationUtil._init_fields(self)
  return self
ImageSwtRotationUtil.new = (...) ->
  self = setmetatable({}, ImageSwtRotationUtil)
  ImageSwtRotationUtil._jinit(self, ...)
  return self
ImageSwtRotationUtil.getRotatedImage = (bufferedImage, totalAngle) =>
  if not (self.features\isFeature(self.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION))
    self.logUtil\putF(self.NO_COPY, self, self.commonStrings.CONSTRUCTOR)
    return bufferedImage
  return bufferedImage
ImageSwtRotationUtil.getRotatedImage2 = (bufferedImage, newBufferedImage, gc, angle) =>
  if not (self.features\isFeature(self.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION))
    self.logUtil\putF(self.NO_COPY, self, self.commonStrings.CONSTRUCTOR)
    return bufferedImage
  return bufferedImage
ImageSwtRotationUtil.rotateImage = (originalSwtImage, newSwtImage, gc, totalAngle) =>
  return self\getRotatedImage2(originalSwtImage, newSwtImage, gc, totalAngle)
ImageSwtRotationUtil.getRotatedImageSWT = (bufferedImage, newSwtImage, gc, totalAngle) =>
  return self\getRotatedImage2(bufferedImage, newSwtImage, gc, totalAngle)
ImageSwtRotationUtil.getRotatedImages = (bufferedImage, numberOfFrames, totalAngle) =>
  bufferedImageArray = java_new_array(nil, numberOfFrames)
  angle = 0
  size = (bufferedImageArray.n or (#bufferedImageArray))
  for index = 0, size - 1
    angle = (java_idiv(totalAngle, size)) * index
    bufferedImageArray[index + 1] = self\getRotatedImage(bufferedImage, angle)
  return bufferedImageArray
ImageSwtRotationUtil.createSpriteImage = (bufferedImageArray) =>
  columns = 9
  rows = 0
  size = (bufferedImageArray.n or (#bufferedImageArray))
  if size < columns
    columns = size
  rows = (java_idiv(size, columns))
  if not rawequal(math.fmod(size, columns), 0)
    rows = rows + 1
  firstBufferedImage = bufferedImageArray[1]
  imageData = firstBufferedImage\getImageData()
  bufferedImage = self.imageUtil\create(imageData.width * columns, imageData.height * rows)
  gc = GC.new(bufferedImage)
  gc\setAntialias(SWT.ON)
  gc\setInterpolation(SWT.HIGH)
  columnIndex = 0
  rowIndex = 0
  nextBufferedImage = nil
  for index = 0, size - 1
    if (not rawequal(java_idiv(index, 9), 0)) and rawequal(math.fmod(index, 9), 0)
      rowIndex = rowIndex + 1
      columnIndex = 0
    nextBufferedImage = bufferedImageArray[index + 1]
    imageData = nextBufferedImage\getImageData()
    gc\drawImage(bufferedImage, 0, 0, bufferedImage\getBounds().width, bufferedImage\getBounds().height, imageData.width * columnIndex, imageData.height * rowIndex, imageData.width, imageData.height)
    columnIndex = columnIndex + 1
  gc\dispose()
  return bufferedImage
ImageSwtRotationUtil.instance_f = ImageSwtRotationUtil.new()
return ImageSwtRotationUtil

