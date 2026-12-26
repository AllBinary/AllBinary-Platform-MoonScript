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
BufferedImage = java_lazy('java.awt.image.BufferedImage')
ColorModel = java_lazy('java.awt.image.ColorModel')
WritableRaster = java_lazy('java.awt.image.WritableRaster')
Image = java_lazy('javax.microedition.lcdui.Image')
Anchor = java_lazy('org.allbinary.graphics.Anchor')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
ImageCreationUtil = java_lazy('org.allbinary.media.image.ImageCreationUtil')
ImageUtil = java_lazy('org.allbinary.media.image.ImageUtil')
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
ImageModifierUtil.__index = ImageModifierUtil
ImageModifierUtil.className = 'ImageModifierUtil'
ImageModifierUtil.javaClassName = 'org.allbinary.media.image.ImageModifierUtil'
ImageModifierUtil._init_fields = =>
  self.imageUtil_pImageModifierUtil = ImageUtil.getInstance()
  self.colorArray_pImageModifierUtil = java_typed_array('I', java_new_array(0, 1))
  return
ImageModifierUtil._jinit = (self) ->
  ImageModifierUtil._init_fields(self)
  return self
ImageModifierUtil.new = ->
  return ImageModifierUtil._jinit(setmetatable({}, ImageModifierUtil))
ImageModifierUtil.getInstanceOrCreate = ->
  return ImageModifierUtil.instance_f
ImageModifierUtil.setBasicColorP = (basicColor) =>
  return
ImageModifierUtil.setColor = (unusedOriginalImage, image, imageIndex, basicColor) =>
  newBufferedImage = self.imageUtil_pImageModifierUtil\getBufferedImage(image)
  r = basicColor.red
  g = basicColor.green
  b = basicColor.blue
  width = image\getWidth()
  height = image\getHeight()
  colorModel = nil
  dataElements = nil
  ax = 0
  rx = 0
  gx = 0
  bx = 0
  for index = 0, width - 1
    for index2 = 0, height - 1
      colorModel = newBufferedImage\getColorModel()
      dataElements = newBufferedImage\getRaster()\getDataElements(index, index2, nil)
      ax = colorModel\getAlpha(dataElements)
      rx = colorModel\getRed(dataElements)
      gx = colorModel\getGreen(dataElements)
      bx = colorModel\getBlue(dataElements)
      if (not rawequal(rx, 0)) or (not rawequal(gx, 0)) or (not rawequal(bx, 0))
        newBufferedImage\setRGB(index, index2, ((((((ax) << ((24) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) | ((((((r) << ((16) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) | ((((((g) << ((8) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) | (b))
  return
ImageModifierUtil.changeColor = (unusedOriginalImage, image, imageIndex, basicColor) =>
  newBufferedImage = self.imageUtil_pImageModifierUtil\getBufferedImage(image)
  MAX = 255.0
  r = ((basicColor.red + 0.0)) / MAX
  g = ((basicColor.green + 0.0)) / MAX
  b = ((basicColor.blue + 0.0)) / MAX
  width = image\getWidth()
  height = image\getHeight()
  colorModel = nil
  dataElements = nil
  ax = 0
  rx = 0
  gx = 0
  bx = 0
  for index = 0, width - 1
    for index2 = 0, height - 1
      colorModel = newBufferedImage\getColorModel()
      dataElements = newBufferedImage\getRaster()\getDataElements(index, index2, nil)
      ax = colorModel\getAlpha(dataElements)
      rx = colorModel\getRed(dataElements)
      gx = colorModel\getGreen(dataElements)
      bx = colorModel\getBlue(dataElements)
      rx = java_int(rx * (r))
      gx = java_int(gx * (g))
      bx = java_int(bx * (b))
      newBufferedImage\setRGB(index, index2, ((((((ax) << ((24) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) | ((((((rx) << ((16) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) | ((((((gx) << ((8) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) | (bx))
  return
ImageModifierUtil.setAlpha = (unusedOriginalImage, image, imageIndex, alphaInt) =>
  alpha = (((alphaInt) + 0x80 & 0xFF) - 0x80)
  newBufferedImage = self.imageUtil_pImageModifierUtil\getBufferedImage(image)
  width = image\getWidth()
  height = image\getHeight()
  raster = newBufferedImage\getAlphaRaster()
  for index = 0, width - 1
    for index2 = 0, height - 1
      raster\getPixel(index, index2, self.colorArray_pImageModifierUtil)
      self.colorArray_pImageModifierUtil[1] = alpha & self.colorArray_pImageModifierUtil[1]
      raster\setPixel(index, index2, self.colorArray_pImageModifierUtil)
  return
ImageModifierUtil.getImageArray = (originalImageArray) =>
  jm_fn_3 = ->
    newImageArray = java_new_array(nil, (originalImageArray.n or (#originalImageArray)))
    size = (newImageArray.n or (#newImageArray))
    originalImage = nil
    for index = 0, size - 1
      originalImage = originalImageArray[index + 1]
      image = ImageCreationUtil.getInstance()\createImageWH(originalImage\getWidth(), originalImage\getHeight())
      image\getGraphics()\drawImage(originalImage, 0, 0, Anchor.TOP_LEFT)
      newImageArray[index + 1] = image
    do
      return '__jreturn', newImageArray
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      commonStrings = CommonStrings.getInstance()
      PreLogUtil.putOE(commonStrings.EXCEPTION, self, 'getImageArray', e)
      return originalImageArray
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
ImageModifierUtil.handleImage = (imageArray, index, image) =>
  return
ImageModifierUtil.reset = =>
  return
ImageModifierUtil.instance_f = ImageModifierUtil.new()
return ImageModifierUtil

