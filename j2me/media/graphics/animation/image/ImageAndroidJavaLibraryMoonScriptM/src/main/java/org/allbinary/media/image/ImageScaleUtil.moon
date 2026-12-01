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
Bitmap = java_lazy('android.graphics.Bitmap')
Canvas = java_lazy('android.graphics.Canvas')
Matrix = java_lazy('android.graphics.Matrix')
Image = java_lazy('javax.microedition.lcdui.Image')
NullImage = java_lazy('javax.microedition.lcdui.NullImage')
Anchor = java_lazy('org.allbinary.graphics.Anchor')
ImageCache = java_lazy('org.allbinary.image.ImageCache')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
AndroidImageInterface = java_lazy('org.microemu.android.device.AndroidImageInterface')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
  self.anchor = Anchor.TOP_LEFT
  self.imageBasicArrayList = BasicArrayListD.new()
  self.scaledImageBasicArrayList = BasicArrayListD.new()
  self.scaleXBasicArrayList = BasicArrayListD.new()
  self.scaleYBasicArrayList = BasicArrayListD.new()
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
  scaleX = scaleNominatorX / scaleDenominatorX
  scaleY = scaleNominatorY / scaleDenominatorY
  return self\createImage(imageCache, originalImage, scaleX, scaleY, cached)
ImageScaleUtil.createImage = (imageCache, originalImage, scaleX, scaleY, cached) =>
  originalAndroidImage = originalImage
  originalBitmap = originalAndroidImage\getBitmap()
  width = java_int((originalBitmap\getWidth() * scaleX))
  height = java_int((originalBitmap\getHeight() * scaleY))
  index = self.imageBasicArrayList\indexOf(originalImage)
  alreadyAvailable = false
  if index >= 0
    scaleX2Float = self.scaleXBasicArrayList\get(index)
    scaleX2 = (scaleX2Float + 0.0)
    scaleY2Float = self.scaleYBasicArrayList\get(index)
    scaleY2 = (scaleY2Float + 0.0)
    if rawequal(scaleX2, scaleX) and rawequal(scaleY2, scaleY)
      alreadyAvailable = true
  if alreadyAvailable
    return self.scaledImageBasicArrayList\get(index)
  else
    scaledImage = self\getScaledImage(imageCache, originalImage, scaleX, scaleY, width, height, cached)
    self.imageBasicArrayList\add(originalImage)
    self.scaledImageBasicArrayList\add(scaledImage)
    self.scaleXBasicArrayList\add(scaleX)
    self.scaleYBasicArrayList\add(scaleY)
    return scaledImage
  return
ImageScaleUtil.getScaledImage = (imageCache, originalImage, scaleX, scaleY, width, height, cached) =>
  image = NullImage.NULL_IMAGE
  if cached
    image = imageCache\get((getmetatable(self).javaClassName or getmetatable(self).className), width, height)
  else
    image = imageCache\get(self.commonStrings.CREATE_IMAGE, width, height)
  if image\isMutable()
    matrix = Matrix.new()
    self\scale(image, matrix, scaleX, scaleY)
    image\getGraphics()\drawImage(originalImage, 0, 0, self.anchor)
    return image
  else
    error(require('java.lang.Exception').new('Not Mutable'), 0)
  return
ImageScaleUtil.scale = (image, matrix, scaleX, scaleY) =>
  matrix\setScale(scaleX, scaleY)
  canvas = (image)\getCanvas()
  canvas\concat(matrix)
  return
ImageScaleUtil.instance_f = ImageScaleUtil.new()
return ImageScaleUtil

