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
BufferedImage = java_lazy('java.awt.image.BufferedImage')
Image = java_lazy('javax.microedition.lcdui.Image')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
J2SEImmutableImage = java_lazy('org.microemu.device.j2se.J2SEImmutableImage')
J2SEMutableImage = java_lazy('org.microemu.device.j2se.J2SEMutableImage')
ImageCreationUtil = java_lazy('org.allbinary.media.image.ImageCreationUtil')
ImageJ2SERotationUtil = java_lazy('org.allbinary.media.image.ImageJ2SERotationUtil')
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
  self.imageJ2SERotationUtil = ImageJ2SERotationUtil.getInstance()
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
    j2seImage = image
    newBufferedImage = j2seImage\getImage()
    originalAwtImage = nil
    if originalImage\isMutable()
      originalJ2SEImage = originalImage
      originalAwtImage = originalJ2SEImage\getImage()
    else
      originalJ2SEImage = originalImage
      originalAwtImage = originalJ2SEImage\getImage()
    self.imageJ2SERotationUtil\rotateImage(originalAwtImage, newBufferedImage, totalAngle)
  else
    PreLogUtil.putOE('Not Mutable', self, 'getRotatedImage', require('java.lang.Exception').new())
  return
ImageRotationUtil.createRotatedImage = (originalImage, rotationInDegrees) =>
  image = ImageCreationUtil.getInstance()\createImageWH(originalImage\getWidth(), originalImage\getHeight())
  if image\isMutable()
    originalAwtImage = nil
    if originalImage\isMutable()
      originalJ2SEImage = originalImage
      originalAwtImage = originalJ2SEImage\getImage()
    else
      originalJ2SEImage = originalImage
      originalAwtImage = originalJ2SEImage\getImage()
    j2seImage = image
    newBufferedImage = j2seImage\getImage()
    bufferedImage = self.imageJ2SERotationUtil\createRotatedImage(originalAwtImage, newBufferedImage, rotationInDegrees)
    return image
  else
    error(require('java.lang.Exception').new('Not Mutable'), 0)
  return
ImageRotationUtil.instance_f = ImageRotationUtil.new()
return ImageRotationUtil

