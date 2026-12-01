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
ImageUtil = {}
package.loaded['org.allbinary.media.image.ImageUtil'] = ImageUtil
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
GraphicsConfiguration = java_lazy('java.awt.GraphicsConfiguration')
GraphicsDevice = java_lazy('java.awt.GraphicsDevice')
GraphicsEnvironment = java_lazy('java.awt.GraphicsEnvironment')
Transparency = java_lazy('java.awt.Transparency')
AffineTransform = java_lazy('java.awt.geom.AffineTransform')
BufferedImage = java_lazy('java.awt.image.BufferedImage')
Image = java_lazy('javax.microedition.lcdui.Image')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
J2SEImmutableImage = java_lazy('org.microemu.device.j2se.J2SEImmutableImage')
J2SEMutableImage = java_lazy('org.microemu.device.j2se.J2SEMutableImage')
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
ImageUtil.__index = ImageUtil
ImageUtil.className = 'ImageUtil'
ImageUtil.javaClassName = 'org.allbinary.media.image.ImageUtil'
ImageUtil._init_fields = =>
  self.commonStrings = CommonStrings.getInstance()
  self.commonSeps = CommonSeps.getInstance()
  self.IIOIMAGE_POOL_NAME = 'IIOIMAGE_POOL_NAME'
  self.CREATE_BUFFERED_IMAGE = 'createBufferedImage'
  return
ImageUtil.getInstance = ->
  return ImageUtil.instance_f
ImageUtil._jinit = (self) ->
  ImageUtil._init_fields(self)
  return self
ImageUtil.new = (...) ->
  self = setmetatable({}, ImageUtil)
  ImageUtil._jinit(self, ...)
  return self
ImageUtil.getDefaultConfiguration = =>
  ge = GraphicsEnvironment.getLocalGraphicsEnvironment()
  gd = ge\getDefaultScreenDevice()
  return gd\getDefaultConfiguration()
ImageUtil.create = (width, height) =>
  graphicsConfiguration = self\getDefaultConfiguration()
  return graphicsConfiguration\createCompatibleImage(width, height, Transparency.TRANSLUCENT)
ImageUtil.createBufferedImageForResize = (bufferedImageArray, percent, scale) =>
  size = (bufferedImageArray.n or (#bufferedImageArray))
  scaledBufferedImageArray = java_new_array(nil, size)
  bufferedImage = nil
  for index = 0, size - 1
    bufferedImage = bufferedImageArray[index + 1]
    newWidth = java_int((bufferedImage\getWidth() * percent / 100))
    newHeight = java_int((bufferedImage\getHeight() * percent / 100))
    scaledBufferedImageArray[index + 1] = self\createBufferedImage(bufferedImage, newWidth, newHeight, scale)
  return scaledBufferedImageArray
ImageUtil.createBufferedImage2 = (bufferedImageArray, percent, scale) =>
  size = (bufferedImageArray.n or (#bufferedImageArray))
  scaledBufferedImageArray = java_new_array(nil, size)
  bufferedImage = nil
  for index = 0, size - 1
    bufferedImage = bufferedImageArray[index + 1]
    newWidth = java_int((bufferedImage\getWidth() * percent))
    newHeight = java_int((bufferedImage\getHeight() * percent))
    scaledBufferedImageArray[index + 1] = self\createBufferedImage(bufferedImage, newWidth, newHeight, scale)
  return scaledBufferedImageArray
ImageUtil.createBufferedImage3 = (bufferedImageArray, width, height, scale) =>
  size = (bufferedImageArray.n or (#bufferedImageArray))
  scaledBufferedImageArray = java_new_array(nil, size)
  for index = 0, size - 1
    scaledBufferedImageArray[index + 1] = self\createBufferedImage(bufferedImageArray[index + 1], width, height, scale)
  return scaledBufferedImageArray
ImageUtil.createBufferedImageForSave = (bufferedImage, newWidth, newHeight) =>
  return self\createBufferedImage(bufferedImage, newWidth, newHeight, true)
ImageUtil.createBufferedImage = (bufferedImage, newWidth, newHeight, scale) =>
  return self\createBufferedImageAllowTranslate(bufferedImage, newWidth, newHeight, scale, false)
ImageUtil.createBufferedImageAllowTranslate = (bufferedImage, newWidth, newHeight, scale, allowTranslate) =>
  width = bufferedImage\getWidth()
  height = bufferedImage\getHeight()
  d_newWidth = (newWidth + 0.0)
  d_newHeight = (newHeight + 0.0)
  widthRatio = d_newWidth / width
  heightRatio = d_newHeight / height
  ratioX = 1.0
  ratioY = 1.0
  if scale
    ratioX = widthRatio
    ratioY = heightRatio
  affineTransform = AffineTransform.getScaleInstance(ratioX, ratioY)
  if (not (scale)) and allowTranslate
    dx = ((newWidth + 0.0) - width) / 2.0
    dy = ((newHeight + 0.0) - height) / 2.0
    affineTransform\translate(dx, dy)
  newBufferedImage = BufferedImage.new(newWidth, newHeight, BufferedImage.TYPE_INT_ARGB_PRE)
  graphics = newBufferedImage\createGraphics()
  graphics\drawRenderedImage(bufferedImage, affineTransform)
  return newBufferedImage
ImageUtil.createBufferedImageWithLargerCanvas = (bufferedImage, newWidth, newHeight) =>
  width = bufferedImage\getWidth()
  height = bufferedImage\getHeight()
  d_newWidth = (newWidth + 0.0)
  d_newHeight = (newHeight + 0.0)
  widthRatio = d_newWidth / width
  heightRatio = d_newHeight / height
  dx2 = java_int(((newWidth + 0.0) - width))
  dy2 = java_int(((newHeight + 0.0) - height))
  dx = java_idiv(dx2, 2)
  dy = java_idiv(dy2, 2)
  dx4 = java_idiv(dx2, 4)
  dy4 = java_idiv(dy2, 4)
  newBufferedImage = BufferedImage.new(newWidth, newHeight, BufferedImage.TYPE_INT_ARGB_PRE)
  graphics = newBufferedImage\createGraphics()
  graphics\drawImage(bufferedImage, dx4, dy4, nil)
  return newBufferedImage
ImageUtil.convertToBufferedImage = (toolkitImage) =>
  if rawequal(toolkitImage, nil)
    return nil
  bufferedImage = BufferedImage.new(toolkitImage\getWidth(nil), toolkitImage\getHeight(nil), BufferedImage.TYPE_INT_ARGB)
  g2d = bufferedImage\createGraphics()
  g2d\drawImage(toolkitImage, 0, 0, nil)
  g2d\dispose()
  return bufferedImage
ImageUtil.getBufferedImage = (image) =>
  bufferedImage = nil
  if image\isMutable()
    j2seImage = image
    bufferedImage = j2seImage\getImage()
  else
    j2seImage = image
    bufferedImage = j2seImage\getImage()
  return bufferedImage
ImageUtil.toString = (bufferedImage) =>
  commonLabels = CommonLabels.getInstance()
  stringBuffer = StringMaker.new()
  stringBuffer\append(' BufferedImage -')
  stringBuffer\append(commonLabels.WIDTH_LABEL)
  stringBuffer\appendint(java_int(bufferedImage\getWidth()))
  stringBuffer\append(commonLabels.HEIGHT_LABEL)
  stringBuffer\appendint(java_int(bufferedImage\getHeight()))
  stringBuffer\append(' Type: ')
  stringBuffer\appendint(java_int(bufferedImage\getType()))
  return tostring(stringBuffer)
ImageUtil.instance_f = ImageUtil.new()
return ImageUtil

