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
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
ImageUtil.__index = ImageUtil
ImageUtil.className = 'ImageUtil'
ImageUtil.javaClassName = 'org.allbinary.media.image.ImageUtil'
ImageUtil._init_fields = =>
  self.commonStrings_pImageUtil = CommonStrings.getInstance()
  self.commonSeps_pImageUtil = CommonSeps.getInstance()
  self.IIOIMAGE_POOL_NAME_pImageUtil = 'IIOIMAGE_POOL_NAME'
  self.CREATE_BUFFERED_IMAGE_pImageUtil = 'createBufferedImage'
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
    newWidth = java_int((java_div(bufferedImage\getWidth() * percent, 100)))
    newHeight = java_int((java_div(bufferedImage\getHeight() * percent, 100)))
    scaledBufferedImageArray[index + 1] = self\createBufferedImage(bufferedImage, newWidth, newHeight, scale)
  return scaledBufferedImageArray
ImageUtil.createBufferedImage2 = (bufferedImageArray, percent, scale) =>
  percent = percent + 0.0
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
  width = (bufferedImage\getWidth() + 0.0)
  height = (bufferedImage\getHeight() + 0.0)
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
  width = (bufferedImage\getWidth() + 0.0)
  height = (bufferedImage\getHeight() + 0.0)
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
  return require('allbinary_java').to_string(stringBuffer)
ImageUtil.instance_f = ImageUtil.new()
return ImageUtil

