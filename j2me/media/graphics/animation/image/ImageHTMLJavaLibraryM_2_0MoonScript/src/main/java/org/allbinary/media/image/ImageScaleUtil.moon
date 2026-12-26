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
Image = java_lazy('javax.microedition.lcdui.Image')
ImageCache = java_lazy('org.allbinary.image.ImageCache')
PlaynImmutableImage = java_lazy('org.microemu.device.playn.PlaynImmutableImage')
PlaynMutableImage = java_lazy('org.microemu.device.playn.PlaynMutableImage')
CoreCanvas = java_lazy('playn.core.CoreCanvas')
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
ImageScaleUtil.__index = ImageScaleUtil
ImageScaleUtil.className = 'ImageScaleUtil'
ImageScaleUtil.javaClassName = 'org.allbinary.media.image.ImageScaleUtil'
ImageScaleUtil._init_fields = =>
  self.playnUtil_pImageScaleUtil = HTMLPlaynUtil.getInstance()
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
  scaleNominatorX = scaleNominatorX + 0.0
  scaleDenominatorX = scaleDenominatorX + 0.0
  scaleNominatorY = scaleNominatorY + 0.0
  scaleDenominatorY = scaleDenominatorY + 0.0
  return self\createImage3(imageCache, originalImage, scaleNominatorX, scaleDenominatorX, scaleNominatorY, scaleDenominatorY, cached, true)
ImageScaleUtil.createImage3 = (imageCache, originalImage, scaleNominatorX, scaleDenominatorX, scaleNominatorY, scaleDenominatorY, cached, mutable) =>
  scaleNominatorX = scaleNominatorX + 0.0
  scaleDenominatorX = scaleDenominatorX + 0.0
  scaleNominatorY = scaleNominatorY + 0.0
  scaleDenominatorY = scaleDenominatorY + 0.0
  scaleX = scaleNominatorX / scaleDenominatorX
  scaleY = scaleNominatorY / scaleDenominatorY
  return self\createImage(imageCache, originalImage, scaleX, scaleY, cached)
ImageScaleUtil.createImage = (imageCache, originalImage, scaleX, scaleY, cached) =>
  scaleX = scaleX + 0.0
  scaleY = scaleY + 0.0
  return self\createImageInternal(originalImage, scaleX, scaleY)
ImageScaleUtil.createImageInternal = (originalImage, scaleX, scaleY) =>
  scaleX = scaleX + 0.0
  scaleY = scaleY + 0.0
  image = ImageCreationUtil.getInstance()\createImageWH(java_int(((originalImage\getWidth() + 0.0) * scaleX)), java_int(((originalImage\getHeight() + 0.0) * scaleY)))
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
    canvas = self.playnUtil_pImageScaleUtil\getCanvas(canvasImage)
    canvas\drawScale(originalPlayNImage, 0, 0, image\getWidth(), image\getHeight(), 0, 0, originalImage\getWidth(), originalImage\getHeight())
    return image
  else
    error(require('java.lang.Exception').new('Not Mutable'), 0)
  return
ImageScaleUtil.instance_f = ImageScaleUtil.new()
return ImageScaleUtil

