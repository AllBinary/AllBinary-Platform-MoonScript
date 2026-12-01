-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2022 AllBinary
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
ImageModifierUtil = {}
package.loaded['org.allbinary.media.image.ImageModifierUtil'] = ImageModifierUtil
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
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
OpenGLFeatureFactory = java_lazy('org.allbinary.graphics.opengles.OpenGLFeatureFactory')
ModifierOpenGLESImageProcessor = java_lazy('org.allbinary.image.opengles.ModifierOpenGLESImageProcessor')
OpenGLESImage = java_lazy('org.allbinary.image.opengles.OpenGLESImage')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
ImageData = java_lazy('org.eclipse.swt.graphics.ImageData')
SwtImmutableImage = java_lazy('org.microemu.device.swt.SwtImmutableImage')
SwtMutableImage = java_lazy('org.microemu.device.swt.SwtMutableImage')
ImageCopyUtil = java_lazy('org.allbinary.media.image.ImageCopyUtil')
SwtOpenGLESImageBridge = java_lazy('org.allbinary.media.image.SwtOpenGLESImageBridge')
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
ImageModifierUtil.__index = ImageModifierUtil
ImageModifierUtil.className = 'ImageModifierUtil'
ImageModifierUtil.javaClassName = 'org.allbinary.media.image.ImageModifierUtil'
ImageModifierUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.imageCopyUtil = ImageCopyUtil.getInstance()
  self.features = Features.getInstance()
  return
ImageModifierUtil._jinit = (self) ->
  ImageModifierUtil._init_fields(self)
  return self
ImageModifierUtil.new = ->
  return ImageModifierUtil._jinit(setmetatable({}, ImageModifierUtil))
ImageModifierUtil.getInstanceOrCreate = ->
  return ImageModifierUtil.instance_f
ImageModifierUtil.setBasicColorP = (basicColor) =>
  return
ImageModifierUtil.setColor = (unusedOriginalImage, image, imageIndex, basicColor) =>
  newBufferedImage = nil
  if image\isMutable()
    swtImage = image
    newBufferedImage = swtImage\getImage()
  else
    swtImage = image
    newBufferedImage = swtImage\getImage()
  r = basicColor.red
  g = basicColor.green
  b = basicColor.blue
  width = image\getWidth()
  height = image\getHeight()
  imageData = newBufferedImage\getImageData()
  if rawequal(imageData.depth, 24)
    rx = 0
    gx = 0
    bx = 0
    index3 = 0
    for index = 0, width - 1
      for index2 = 0, height - 1
        index3 = (index2 * imageData.bytesPerLine) + (index * 4)
        rx = (imageData.data[index3 + 1] & 0xFF) << 16
        gx = (imageData.data[index3 + 1 + 1] & 0xFF) << 8
        bx = (imageData.data[index3 + 2 + 1] & 0xFF)
        if (not rawequal(rx, 0)) or (not rawequal(gx, 0)) or (not rawequal(bx, 0))
          imageData.data[index3 + 1] = r
          imageData.data[index3 + 1 + 1] = g
          imageData.data[index3 + 2 + 1] = b
  return
ImageModifierUtil.changeColor = (unusedOriginalImage, image, imageIndex, basicColor) =>
  if self.features\isFeature(OpenGLFeatureFactory.getInstance().OPENGL)
    if image\getType() >= OpenGLESImage.TYPE
      openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(image)
      openGLESImage.imageProcessor = ModifierOpenGLESImageProcessor.getInstance()
      openGLESImage.openGLESImageProperties.redf = basicColor\getRedComponent()
      openGLESImage.openGLESImageProperties.greenf = basicColor\getGreenComponent()
      openGLESImage.openGLESImageProperties.bluef = basicColor\getBlueComponent()
      return
  newBufferedImage = nil
  if image\isMutable()
    swtImage = image
    newBufferedImage = swtImage\getImage()
  else
    swtImage = image
    newBufferedImage = swtImage\getImage()
  MAX = 255.0
  r = ((basicColor.red + 0.0)) / MAX
  g = ((basicColor.green + 0.0)) / MAX
  b = ((basicColor.blue + 0.0)) / MAX
  rx = 0
  gx = 0
  bx = 0
  imageData = newBufferedImage\getImageData()
  if rawequal(imageData.depth, 24)
    size = (imageData.data.n or (#imageData.data))
    for index = 0, size - 1, 4
      rx = (imageData.data[index + 1] & 0xFF) << 16
      gx = (imageData.data[index + 1 + 1] & 0xFF) << 8
      bx = (imageData.data[index + 2 + 1] & 0xFF)
      rx = java_int(rx * r)
      gx = java_int(gx * g)
      bx = java_int(bx * b)
      imageData.data[index + 1] = rx
      imageData.data[index + 1 + 1] = gx
      imageData.data[index + 2 + 1] = bx
  return
ImageModifierUtil.setAlpha = (unusedOriginalImage, image, imageIndex, alphaInt) =>
  if self.features\isFeature(OpenGLFeatureFactory.getInstance().OPENGL)
    if image\getType() >= OpenGLESImage.TYPE
      openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(image)
      openGLESImage.imageProcessor = ModifierOpenGLESImageProcessor.getInstance()
      openGLESImage.openGLESImageProperties.alphaf = ((alphaInt + 0.0)) / 255.0
      return
  self\setAlphaSWT(image, alphaInt)
  return
ImageModifierUtil.setAlphaSWT = (image, alphaInt) =>
  alpha = alphaInt
  newBufferedImage = nil
  if image\isMutable()
    swtImage = image
    newBufferedImage = swtImage\getImage()
  else
    swtImage = image
    newBufferedImage = swtImage\getImage()
  newBufferedImage\getImageData().alpha = alpha
  return
ImageModifierUtil.getImageArray = (originalImageArray) =>
  jm_fn_3 = ->
    newImageArray = java_new_array(nil, (originalImageArray.n or (#originalImageArray)))
    size = (newImageArray.n or (#newImageArray))
    originalImage = nil
    for index = 0, size - 1
      originalImage = originalImageArray[index + 1]
      image = self.imageCopyUtil\createImage(originalImage)
      newImageArray[index + 1] = image
    do
      return '__jreturn', newImageArray
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    PreLogUtil.putOE(commonStrings.EXCEPTION, self, 'getImageArray', e)
    return originalImageArray
  if try_ok and try_error == '__jreturn'
    return try_value
  return
ImageModifierUtil.handleImage = (imageArray, index, image) =>
  return
ImageModifierUtil.reset = =>
  return
ImageModifierUtil.instance_f = ImageModifierUtil.new()
return ImageModifierUtil

