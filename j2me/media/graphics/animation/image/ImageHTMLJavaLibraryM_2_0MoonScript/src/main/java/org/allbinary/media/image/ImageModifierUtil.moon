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
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
Image = java_lazy('javax.microedition.lcdui.Image')
Anchor = java_lazy('org.allbinary.graphics.Anchor')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
PlaynImage = java_lazy('org.microemu.device.playn.PlaynImage')
ResourceCallbackStrings = java_lazy('org.microemu.device.ResourceCallbackStrings')
Callback = java_lazy('playn.core.Callback')
Canvas = java_lazy('playn.core.Canvas')
CoreImage = java_lazy('playn.core.CoreImage')
ImageImpl = java_lazy('playn.core.ImageImpl')
HTMLPlaynUtil = java_lazy('playn.html.HTMLPlaynUtil')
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
ImageCopyCallback = {}
ImageCopyCallback.__index = ImageCopyCallback
ImageCopyCallback.className = 'ImageCopyCallback'
ImageCopyCallback.javaClassName = 'org.allbinary.media.image.ImageModifierUtil$ImageCopyCallback'
ImageCopyCallback.java_implements = ' Callback '
ImageCopyCallback.java_interfaces = ->
  return {Callback}
ImageModifierUtil.ImageCopyCallback = ImageCopyCallback
ImageCopyCallback._init_fields = =>
  if self.imageModifierUtil == nil
    self.imageModifierUtil = nil
  if self.imageArray == nil
    self.imageArray = nil
  if self.index == nil
    self.index = 0
  if self.image == nil
    self.image = nil
  if self.image3 == nil
    self.image3 = nil
  return
ImageCopyCallback._jinit = (self, imageModifierUtil, imageArray, index, image, image3) ->
  ImageCopyCallback._init_fields(self)
  self.imageModifierUtil = imageModifierUtil
  self.imageArray = imageArray
  self.index = index
  self.image = image
  self.image3 = image3
  return self
ImageCopyCallback.new = (...) ->
  self = setmetatable({}, ImageCopyCallback)
  ImageCopyCallback._jinit(self, ...)
  return self
ImageCopyCallback.newEnclosed = (outer, ...) ->
  self = setmetatable({__javaOuter: outer}, ImageCopyCallback)
  ImageCopyCallback._jinit(self, ...)
  return self
ImageCopyCallback.onSuccess = (resource) =>
  logUtil = LogUtil.getInstance()
  resourceCallbackStrings = self.imageModifierUtil.resourceCallbackStrings
  logUtil\putF(require('allbinary_java').to_string(resourceCallbackStrings.DONE) .. require('allbinary_java').to_string(self.image\getName()), self, resourceCallbackStrings.HANDLE_IMAGE)
  self.imageModifierUtil\copy(self.imageArray, self.index, self.image, self.image3)
  return
ImageCopyCallback.onFailure = (e) =>
  logUtil = LogUtil.getInstance()
  resourceCallbackStrings = self.imageModifierUtil.resourceCallbackStrings
  logUtil\put(tostring(StringMaker.new()\append(self.imageModifierUtil.commonStrings.EXCEPTION_LABEL)\append(resourceCallbackStrings.ERROR)\append(self.image\getName())), self, resourceCallbackStrings.HANDLE_IMAGE, e)
  return
ImageModifierUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.resourceCallbackStrings = ResourceCallbackStrings.getInstance()
  self.playnUtil = HTMLPlaynUtil.getInstance()
  if self.alphaArray == nil
    self.alphaArray = nil
  return
ImageModifierUtil._jinit = (self) ->
  ImageModifierUtil._init_fields(self)
  return self
ImageModifierUtil.new = ->
  return ImageModifierUtil._jinit(setmetatable({}, ImageModifierUtil))
ImageModifierUtil.getInstanceOrCreate = ->
  return ImageModifierUtil.new()
ImageModifierUtil.setColor = (unusedOriginalImage, image, imageIndex, basicColor) =>
  return
ImageModifierUtil.changeColor = (unusedOriginalImage, image, imageIndex, basicColor) =>
  return
ImageModifierUtil.setAlpha = (originalImage, image, imageIndex, alpha) =>
  alphaF = (alpha + 0.0)
  alphaFloat = alphaF / 255.0
  self\setAlphaF(originalImage, image, imageIndex, alphaFloat)
  return
ImageModifierUtil.setAlphaF = (originalImage, image, imageIndex, alpha) =>
  if self.alphaArray[imageIndex + 1]
    self.alphaArray[imageIndex + 1] = false
    self\setAlpha2(originalImage, image, imageIndex, alpha)
  return
ImageModifierUtil.setAlpha2 = (originalImage, image, imageIndex, alpha) =>
  htmlImage = image
  canvasImage = htmlImage\getImage()
  originalPlaynImage = (originalImage)\getImage()
  canvas = self.playnUtil\getCanvas(canvasImage)
  canvas\clear()
  canvas\setAlpha(alpha)
  canvas\draw(originalPlaynImage, 0, 0)
  return
ImageModifierUtil.setAlpha3 = (image, alpha) =>
  alphaF = alpha
  alphaFloat = alphaF / 255.0
  htmlImage = image
  canvasImage = htmlImage\getImage()
  canvas = self.playnUtil\getCanvas(canvasImage)
  canvas\setAlpha(alphaFloat)
  return
ImageModifierUtil.getImageArray = (originalImageArray) =>
  size = (originalImageArray.n or (#originalImageArray))
  self.alphaArray = java_new_array(false, size)
  imageArray = java_new_array(nil, size)
  for index = 0, size - 1
    imageArray[index + 1] = originalImageArray[index + 1]
    self\handleImage(imageArray, index, originalImageArray[index + 1])
  return imageArray
ImageModifierUtil.handleImage = (imageArray, index, image) =>
  image3 = (image)\getImage()
  if not rawequal(image3, nil)
    if image3\isReady() or image3\width() + image3\height() <= 0 or rawequal(image\getName(), self.resourceCallbackStrings.FROM_DATA)
      self\copy(imageArray, index, image, image3)
    else
      callback = ImageCopyCallback.newEnclosed(self, self, imageArray, index, image, image3)
      image3\addCallback(callback)
  else
    self.logUtil\putF(self.resourceCallbackStrings.NULL + image\isMutable(), self, self.resourceCallbackStrings.HANDLE_IMAGE)
  return
ImageModifierUtil.copy = (imageArray, index, image, image3) =>
  jm_fn_3 = ->
    image2 = Image.createImageWH(java_int(image3\width()), java_int(image3\height()))
    graphics = image2\getGraphics()
    graphics\drawImage(image, 0, 0, Anchor.TOP_LEFT)
    imageArray[index + 1] = image2
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\putF(self.commonStrings.EXCEPTION_LABEL + self.resourceCallbackStrings.DONE, self, self.resourceCallbackStrings.HANDLE_IMAGE)
  return
ImageModifierUtil.reset = =>
  size = (self.alphaArray.n or (#self.alphaArray))
  for index = 0, size - 1
    self.alphaArray[index + 1] = true
  return
return ImageModifierUtil

