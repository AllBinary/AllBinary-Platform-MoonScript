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
ImageSwtRotationUtil = {}
package.loaded['org.allbinary.media.image.ImageSwtRotationUtil'] = ImageSwtRotationUtil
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
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
GameFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.GameFeatureFactory')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
SWT = java_lazy('org.eclipse.swt.SWT')
GC = java_lazy('org.eclipse.swt.graphics.GC')
ImageData = java_lazy('org.eclipse.swt.graphics.ImageData')
Image = java_lazy('org.eclipse.swt.graphics.Image')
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
ImageSwtRotationUtil.__index = ImageSwtRotationUtil
ImageSwtRotationUtil.className = 'ImageSwtRotationUtil'
ImageSwtRotationUtil.javaClassName = 'org.allbinary.media.image.ImageSwtRotationUtil'
ImageSwtRotationUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pImageSwtRotationUtil = CommonStrings.getInstance()
  self.imageUtil_pImageSwtRotationUtil = ImageUtil.getInstance()
  self.gameFeatureFactory_pImageSwtRotationUtil = GameFeatureFactory.getInstance()
  self.features_pImageSwtRotationUtil = Features.getInstance()
  self.NO_COPY_pImageSwtRotationUtil = 'SWT should not copy images after initial loading as the alpha is not honored'
  return
ImageSwtRotationUtil.getInstance = ->
  return ImageSwtRotationUtil.instance_f
ImageSwtRotationUtil._jinit = (self) ->
  ImageSwtRotationUtil._init_fields(self)
  return self
ImageSwtRotationUtil.new = (...) ->
  self = setmetatable({}, ImageSwtRotationUtil)
  ImageSwtRotationUtil._jinit(self, ...)
  return self
ImageSwtRotationUtil.getRotatedImage = (bufferedImage, totalAngle) =>
  if not (self.features_pImageSwtRotationUtil\isFeature(self.gameFeatureFactory_pImageSwtRotationUtil.POST_IMAGE_LOADING_MODIFICATION))
    self.logUtil\putF(self.NO_COPY_pImageSwtRotationUtil, self, self.commonStrings_pImageSwtRotationUtil.CONSTRUCTOR)
    return bufferedImage
  return bufferedImage
ImageSwtRotationUtil.getRotatedImage2 = (bufferedImage, newBufferedImage, gc, angle) =>
  angle = angle + 0.0
  if not (self.features_pImageSwtRotationUtil\isFeature(self.gameFeatureFactory_pImageSwtRotationUtil.POST_IMAGE_LOADING_MODIFICATION))
    self.logUtil\putF(self.NO_COPY_pImageSwtRotationUtil, self, self.commonStrings_pImageSwtRotationUtil.CONSTRUCTOR)
    return bufferedImage
  return bufferedImage
ImageSwtRotationUtil.rotateImage = (originalSwtImage, newSwtImage, gc, totalAngle) =>
  return self\getRotatedImage2(originalSwtImage, newSwtImage, gc, totalAngle)
ImageSwtRotationUtil.getRotatedImageSWT = (bufferedImage, newSwtImage, gc, totalAngle) =>
  return self\getRotatedImage2(bufferedImage, newSwtImage, gc, totalAngle)
ImageSwtRotationUtil.getRotatedImages = (bufferedImage, numberOfFrames, totalAngle) =>
  bufferedImageArray = java_new_array(nil, numberOfFrames)
  angle = 0
  size = (bufferedImageArray.n or (#bufferedImageArray))
  for index = 0, size - 1
    angle = ((((java_idiv(totalAngle, size)) * index) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    bufferedImageArray[index + 1] = self\getRotatedImage(bufferedImage, angle)
  return bufferedImageArray
ImageSwtRotationUtil.createSpriteImage = (bufferedImageArray) =>
  columns = 9
  rows = 0
  size = (bufferedImageArray.n or (#bufferedImageArray))
  if size < columns
    columns = size
  rows = (java_idiv(size, columns))
  if not rawequal(java_irem(size, columns), 0)
    rows = (((rows + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  firstBufferedImage = bufferedImageArray[1]
  imageData = firstBufferedImage\getImageData()
  bufferedImage = self.imageUtil_pImageSwtRotationUtil\create((((imageData.width * columns) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((imageData.height * rows) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  gc = GC.new(bufferedImage)
  gc\setAntialias(SWT.ON)
  gc\setInterpolation(SWT.HIGH)
  columnIndex = 0
  rowIndex = 0
  nextBufferedImage = nil
  for index = 0, size - 1
    if (not rawequal(java_idiv(index, 9), 0)) and rawequal(java_fmod(index, 9), 0)
      rowIndex = (((rowIndex + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      columnIndex = 0
    nextBufferedImage = bufferedImageArray[index + 1]
    imageData = nextBufferedImage\getImageData()
    gc\drawImage(bufferedImage, 0, 0, bufferedImage\getBounds().width, bufferedImage\getBounds().height, (((imageData.width * columnIndex) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((imageData.height * rowIndex) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), imageData.width, imageData.height)
    columnIndex = (((columnIndex + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  gc\dispose()
  return bufferedImage
ImageSwtRotationUtil.instance_f = ImageSwtRotationUtil.new()
return ImageSwtRotationUtil

