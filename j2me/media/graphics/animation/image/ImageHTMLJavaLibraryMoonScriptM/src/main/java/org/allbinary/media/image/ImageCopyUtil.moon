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
ImageCopyUtil = {}
package.loaded['org.allbinary.media.image.ImageCopyUtil'] = ImageCopyUtil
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
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
Image = java_lazy('javax.microedition.lcdui.Image')
Anchor = java_lazy('org.allbinary.graphics.Anchor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
BasicColorSetUtil = java_lazy('org.allbinary.graphics.color.BasicColorSetUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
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
ImageCopyUtil.__index = ImageCopyUtil
ImageCopyUtil.className = 'ImageCopyUtil'
ImageCopyUtil.javaClassName = 'org.allbinary.media.image.ImageCopyUtil'
ImageCopyUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.imageCreationUtil = ImageCreationUtil.getInstance()
  self.anchor = Anchor.TOP_LEFT
  return
ImageCopyUtil.getInstance = ->
  return ImageCopyUtil.instance_f
ImageCopyUtil._jinit = (self) ->
  ImageCopyUtil._init_fields(self)
  return self
ImageCopyUtil.new = (...) ->
  self = setmetatable({}, ImageCopyUtil)
  ImageCopyUtil._jinit(self, ...)
  return self
ImageCopyUtil.createImageForRotation = (originalImage) =>
  return self\createImage(originalImage)
ImageCopyUtil.createImage = (originalImage) =>
  image = self.imageCreationUtil\getInstance(originalImage\getWidth(), originalImage\getHeight())
  if image\isMutable()
    image\getGraphics()\drawImage(originalImage, 0, 0, self.anchor)
    return image
  else
    error(require('java.lang.Exception').new('Not Mutable'), 0)
  return
ImageCopyUtil.createImageScale = (originalImage, canvasScale, resize) =>
  newWidth = java_int((originalImage\getWidth() * canvasScale))
  newHeight = java_int((originalImage\getHeight() * canvasScale))
  if resize
    if newWidth < newHeight
      newWidth = newHeight
    if newHeight < newWidth
      newHeight = newWidth
  image = self.imageCreationUtil\getInstance(newWidth, newHeight)
  if image\isMutable()
    halfWidthDelta = (newWidth - originalImage\getWidth()) / 2
    halfHeightDelta = (newHeight - originalImage\getHeight()) / 2
    graphics = image\getGraphics()
    graphics\drawImage(originalImage, halfWidthDelta, halfHeightDelta, self.anchor)
    return image
  else
    error(require('java.lang.Exception').new('Not Mutable'), 0)
  return
ImageCopyUtil.instance_f = ImageCopyUtil.new()
return ImageCopyUtil

