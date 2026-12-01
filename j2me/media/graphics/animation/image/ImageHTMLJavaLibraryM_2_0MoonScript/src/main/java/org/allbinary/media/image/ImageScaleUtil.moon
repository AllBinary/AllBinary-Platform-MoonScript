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
ImageCache = java_lazy('org.allbinary.image.ImageCache')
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
ImageScaleUtil.__index = ImageScaleUtil
ImageScaleUtil.className = 'ImageScaleUtil'
ImageScaleUtil.javaClassName = 'org.allbinary.media.image.ImageScaleUtil'
ImageScaleUtil._init_fields = =>
  self.playnUtil = HTMLPlaynUtil.getInstance()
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
  return self\createImageInternal(originalImage, scaleX, scaleY)
ImageScaleUtil.createImageInternal = (originalImage, scaleX, scaleY) =>
  image = ImageCreationUtil.getInstance()\createImageWH(java_int((originalImage\getWidth() * scaleX)), java_int((originalImage\getHeight() * scaleY)))
  if image\isMutable()
    originalPlayNImage = nil
    if originalImage\isMutable()
      originalHTMLImage = originalImage
      originalPlayNImage = originalHTMLImage\getImage()
    else
      originalHTMLImage = originalImage
      originalPlayNImage = originalHTMLImage\getImage()
    htmlImage = image
    canvasImage = htmlImage\getImage()
    canvas = self.playnUtil\getCanvas(canvasImage)
    canvas\drawScale(originalPlayNImage, 0, 0, image\getWidth(), image\getHeight(), 0, 0, originalImage\getWidth(), originalImage\getHeight())
    return image
  else
    error(require('java.lang.Exception').new('Not Mutable'), 0)
  return
ImageScaleUtil.instance_f = ImageScaleUtil.new()
return ImageScaleUtil

