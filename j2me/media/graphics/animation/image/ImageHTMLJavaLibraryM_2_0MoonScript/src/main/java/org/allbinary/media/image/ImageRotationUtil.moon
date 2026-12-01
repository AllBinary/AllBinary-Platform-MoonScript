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
ImageRotationUtil = {}
package.loaded['org.allbinary.media.image.ImageRotationUtil'] = ImageRotationUtil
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
PlaynImmutableImage = java_lazy('org.microemu.device.playn.PlaynImmutableImage')
PlaynMutableImage = java_lazy('org.microemu.device.playn.PlaynMutableImage')
Canvas = java_lazy('playn.core.Canvas')
CoreImage = java_lazy('playn.core.CoreImage')
ImageImpl = java_lazy('playn.core.ImageImpl')
HTMLPlaynUtil = java_lazy('playn.html.HTMLPlaynUtil')
ImageCreationUtil = java_lazy('org.allbinary.media.image.ImageCreationUtil')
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
ImageRotationUtil.__index = ImageRotationUtil
ImageRotationUtil.className = 'ImageRotationUtil'
ImageRotationUtil.javaClassName = 'org.allbinary.media.image.ImageRotationUtil'
ImageRotationUtil._init_fields = =>
  self.playnUtil = HTMLPlaynUtil.getInstance()
  return
ImageRotationUtil.getInstance = ->
  return ImageRotationUtil.instance_f
ImageRotationUtil._jinit = (self) ->
  ImageRotationUtil._init_fields(self)
  return self
ImageRotationUtil.new = (...) ->
  self = setmetatable({}, ImageRotationUtil)
  ImageRotationUtil._jinit(self, ...)
  return self
ImageRotationUtil.rotateImage = (originalImage, image, totalAngle) =>
  if image\isMutable()
    htmlImage = image
    canvasImage = htmlImage\getImage()
    canvas = self.playnUtil\getCanvas(canvasImage)
    canvas\save()
    canvas\clear()
    canvas\translate(originalImage\getWidth() / 2, originalImage\getHeight() / 2)
    image2 = self\rotateImageCanvasSurface(originalImage, image, canvas, totalAngle)
    self\drawImage(originalImage, image, canvas)
    canvas\restore()
    return image2
  else
    return nil
  return
ImageRotationUtil.rotateImageCanvasSurfaceClear = (originalImage, image, canvasSurface, totalAngle) =>
  if image\isMutable()
    canvasSurface\translate((-originalImage\getWidth()) / 2, (-originalImage\getHeight()) / 2)
    canvasSurface\clear()
    canvasSurface\translate(originalImage\getWidth() / 2, originalImage\getHeight() / 2)
    return self\rotateImageCanvasSurface(originalImage, image, canvasSurface, totalAngle)
  else
    return nil
  return
ImageRotationUtil.rotateImageCanvasSurface = (originalImage, image, canvasSurface, totalAngle) =>
  if image\isMutable()
    canvasSurface\rotate((math.rad(totalAngle) + 0.0))
    return image
  else
    return nil
  return
ImageRotationUtil.drawImage = (originalImage, image, canvasSurface) =>
  originalPlayNImage = nil
  if originalImage\isMutable()
    originalHTMLImage = originalImage
    originalPlayNImage = originalHTMLImage\getImage()
  else
    originalHTMLImage = originalImage
    originalPlayNImage = originalHTMLImage\getImage()
  canvasSurface\draw(originalPlayNImage, (-originalImage\getWidth()) / 2, (-originalImage\getHeight()) / 2)
  return
ImageRotationUtil.createRotatedImage = (originalImage, rotationInDegrees) =>
  image = ImageCreationUtil.getInstance()\createImageWH(originalImage\getWidth(), originalImage\getHeight())
  rotatedImage = self\rotateImage(originalImage, image, rotationInDegrees)
  if rawequal(rotatedImage, nil)
    error(require('java.lang.Exception').new('Not Mutable'), 0)
  return rotatedImage
ImageRotationUtil.instance_f = ImageRotationUtil.new()
return ImageRotationUtil

