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
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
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
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
GameFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.GameFeatureFactory')
Anchor = java_lazy('org.allbinary.graphics.Anchor')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
ImageCopyUtil.__index = ImageCopyUtil
ImageCopyUtil.className = 'ImageCopyUtil'
ImageCopyUtil.javaClassName = 'org.allbinary.media.image.ImageCopyUtil'
ImageCopyUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pImageCopyUtil = CommonStrings.getInstance()
  self.imageCreationUtil_pImageCopyUtil = ImageCreationUtil.getInstance()
  self.anchor_pImageCopyUtil = Anchor.TOP_LEFT
  self.gameFeatureFactory_pImageCopyUtil = GameFeatureFactory.getInstance()
  self.features_pImageCopyUtil = Features.getInstance()
  self.NO_COPY_pImageCopyUtil = 'J2ME does not need to copy images after initial loading'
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
  if not (self.features_pImageCopyUtil\isFeature(self.gameFeatureFactory_pImageCopyUtil.POST_IMAGE_LOADING_MODIFICATION))
    self.logUtil\put(self.NO_COPY_pImageCopyUtil, self, self.commonStrings_pImageCopyUtil.CONSTRUCTOR, require('java.lang.Exception').new())
    return originalImage
  image = self.imageCreationUtil_pImageCopyUtil\createImageWH(originalImage\getWidth(), originalImage\getHeight())
  if image\isMutable()
    image\getGraphics()\drawImage(originalImage, 0, 0, self.anchor_pImageCopyUtil)
    return image
  else
    error(require('java.lang.Exception').new('Not Mutable'), 0)
  return
ImageCopyUtil.createImageScale = (originalImage, canvasScale, resize) =>
  canvasScale = canvasScale + 0.0
  if not (self.features_pImageCopyUtil\isFeature(self.gameFeatureFactory_pImageCopyUtil.POST_IMAGE_LOADING_MODIFICATION))
    self.logUtil\put(self.NO_COPY_pImageCopyUtil, self, self.commonStrings_pImageCopyUtil.CONSTRUCTOR, require('java.lang.Exception').new())
    return originalImage
  newWidth = java_int(((originalImage\getWidth() + 0.0) * canvasScale))
  newHeight = java_int(((originalImage\getHeight() + 0.0) * canvasScale))
  if resize
    if newWidth < newHeight
      newWidth = newHeight
    if newHeight < newWidth
      newHeight = newWidth
  image = self.imageCreationUtil_pImageCopyUtil\createImageWH(newWidth, newHeight)
  if image\isMutable()
    halfWidthDelta = java_idiv(((((newWidth - originalImage\getWidth()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 2)
    halfHeightDelta = java_idiv(((((newHeight - originalImage\getHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 2)
    graphics = image\getGraphics()
    graphics\drawImage(originalImage, halfWidthDelta, halfHeightDelta, self.anchor_pImageCopyUtil)
    return image
  else
    error(require('java.lang.Exception').new('Not Mutable'), 0)
  return
ImageCopyUtil.instance_f = ImageCopyUtil.new()
return ImageCopyUtil

