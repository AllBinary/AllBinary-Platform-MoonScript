-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2023 AllBinary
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
ImageJ2MEScaleUtil = {}
package.loaded['org.allbinary.media.image.ImageJ2MEScaleUtil'] = ImageJ2MEScaleUtil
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
PlaynImmutableImage = java_lazy('org.microemu.device.playn.PlaynImmutableImage')
PlaynMutableImage = java_lazy('org.microemu.device.playn.PlaynMutableImage')
Canvas = java_lazy('playn.core.Canvas')
CoreImage = java_lazy('playn.core.CoreImage')
ImageImpl = java_lazy('playn.core.ImageImpl')
PlayN = java_lazy('playn.core.PlayN')
HtmlGraphics = java_lazy('playn.html.HtmlGraphics')
HtmlImage = java_lazy('playn.html.HtmlImage')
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
ImageJ2MEScaleUtil.__index = ImageJ2MEScaleUtil
ImageJ2MEScaleUtil.className = 'ImageJ2MEScaleUtil'
ImageJ2MEScaleUtil.javaClassName = 'org.allbinary.media.image.ImageJ2MEScaleUtil'
ImageJ2MEScaleUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
ImageJ2MEScaleUtil.getInstance = ->
  return ImageJ2MEScaleUtil.instance_f
ImageJ2MEScaleUtil._jinit = (self) ->
  ImageJ2MEScaleUtil._init_fields(self)
  return self
ImageJ2MEScaleUtil.new = (...) ->
  self = setmetatable({}, ImageJ2MEScaleUtil)
  ImageJ2MEScaleUtil._jinit(self, ...)
  return self
ImageJ2MEScaleUtil.scaleArray = (images, width, height) =>
  scaledImages = java_new_array(nil, (images.n or (#images)))
  do
    index = (images.n or (#images))
    jm_fn_3 = ->
      index = index - 1
      return index
    while (jm_fn_3)() >= 0
      scaledImages[index + 1] = self\scale(images[index + 1], width, height)
  return scaledImages
ImageJ2MEScaleUtil.scale = (image, width, height) =>
  originalPlayNImage = nil
  if image\isMutable()
    originalHTMLImage = image
    originalPlayNImage = originalHTMLImage\getImage()
  else
    originalHTMLImage = image
    originalPlayNImage = originalHTMLImage\getImage()
  scaledImage = Image.createImageWH(width, height)
  htmlImage = scaledImage
  scaledPlayNImage = htmlImage\getImage()
  canvas = (PlayN.getInstance()\graphics())\get(scaledPlayNImage)
  canvas\drawScale(originalPlayNImage, 0, 0, scaledImage\getWidth(), scaledImage\getHeight(), 0, 0, image\getWidth(), image\getHeight())
  return scaledImage
ImageJ2MEScaleUtil.instance_f = ImageJ2MEScaleUtil.new()
return ImageJ2MEScaleUtil

