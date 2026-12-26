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
Image = java_lazy('javax.microedition.lcdui.Image')
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
GameFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.GameFeatureFactory')
DisplayInfoSingleton = java_lazy('org.allbinary.graphics.displayable.DisplayInfoSingleton')
OpenGLFeatureFactory = java_lazy('org.allbinary.graphics.opengles.OpenGLFeatureFactory')
OpenGLUtil = java_lazy('org.allbinary.graphics.opengles.OpenGLUtil')
OpenGLESDeviceImageTranslate = java_lazy('org.allbinary.image.opengles.OpenGLESDeviceImageTranslate')
OpenGLESImage = java_lazy('org.allbinary.image.opengles.OpenGLESImage')
OpenGLESImageExclusionUtil = java_lazy('org.allbinary.image.opengles.OpenGLESImageExclusionUtil')
OpenGLESImageProperties = java_lazy('org.allbinary.image.opengles.OpenGLESImageProperties')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
ImageData = java_lazy('org.eclipse.swt.graphics.ImageData')
SwtDeviceComponent = java_lazy('org.microemu.app.ui.swt.SwtDeviceComponent')
PostLoadSwtImmutableImageProcessor = java_lazy('org.microemu.device.swt.PostLoadSwtImmutableImageProcessor')
PostLoadSwtMutableImageProcessor = java_lazy('org.microemu.device.swt.PostLoadSwtMutableImageProcessor')
SwtImmutableImage = java_lazy('org.microemu.device.swt.SwtImmutableImage')
SwtMutableImage = java_lazy('org.microemu.device.swt.SwtMutableImage')
SwtOpenGLESImageBridge = java_lazy('org.allbinary.media.image.SwtOpenGLESImageBridge')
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
ImageCopyUtil.__index = ImageCopyUtil
ImageCopyUtil.className = 'ImageCopyUtil'
ImageCopyUtil.javaClassName = 'org.allbinary.media.image.ImageCopyUtil'
ImageCopyUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pImageCopyUtil = CommonStrings.getInstance()
  self.gameFeatureFactory_pImageCopyUtil = GameFeatureFactory.getInstance()
  self.features_pImageCopyUtil = Features.getInstance()
  self.openGLFeatureFactory_pImageCopyUtil = OpenGLFeatureFactory.getInstance()
  self.openGLUtil_pImageCopyUtil = OpenGLUtil.getInstance()
  self.openGLESImageExclusionUtil_pImageCopyUtil = OpenGLESImageExclusionUtil.getInstance()
  self.NO_COPY_pImageCopyUtil = 'SWT should not copy images after initial loading as the alpha is not honored'
  self.UNABLE_pImageCopyUtil = 'Unable to scale image without dimensions'
  self.INFORMATION_pImageCopyUtil = 'about_'
  self.LEADERBOARD_pImageCopyUtil = 'leaderboard'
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
  if self.features_pImageCopyUtil\isFeature(self.openGLFeatureFactory_pImageCopyUtil.OPENGL)
    image = originalImage
    image = SwtOpenGLESImageBridge.addImage(self.openGLUtil_pImageCopyUtil, image)
    return image
  else
    return self\createImage(originalImage)
  return
ImageCopyUtil.createImage = (originalImage) =>
  if not (self.features_pImageCopyUtil\isFeature(self.gameFeatureFactory_pImageCopyUtil.POST_IMAGE_LOADING_MODIFICATION))
    self.logUtil\putF(self.NO_COPY_pImageCopyUtil, self, self.commonStrings_pImageCopyUtil.CONSTRUCTOR)
    return originalImage
  originalImage2 = originalImage
  if self.features_pImageCopyUtil\isFeature(self.openGLFeatureFactory_pImageCopyUtil.OPENGL)
    if originalImage\getType() >= OpenGLESImage.TYPE
      openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(originalImage)
      originalImage2 = SwtOpenGLESImageBridge.getBitmapImage(openGLESImage)
  image = nil
  if originalImage2\isMutable()
    originalMutableImage = originalImage2
    image = SwtMutableImage.new(SwtDeviceComponent.createImage(originalMutableImage.image\getImageData()))
  else
    originalImmutableImage = originalImage2
    image = SwtMutableImage.new(SwtDeviceComponent.createImage(originalImmutableImage.image\getImageData()))
  image = SwtOpenGLESImageBridge.addImage(self.openGLUtil_pImageCopyUtil, image)
  return image
ImageCopyUtil.createImageWH = (originalImage, width, height, mutable) =>
  originalImage2 = originalImage
  if not (self.features_pImageCopyUtil\isFeature(self.gameFeatureFactory_pImageCopyUtil.POST_IMAGE_LOADING_MODIFICATION))
    self.logUtil\putF(self.NO_COPY_pImageCopyUtil, self, self.commonStrings_pImageCopyUtil.CONSTRUCTOR)
    return originalImage
  if self.features_pImageCopyUtil\isFeature(self.openGLFeatureFactory_pImageCopyUtil.OPENGL)
    if SwtOpenGLESImageBridge.isCustomScaling(self.openGLESImageExclusionUtil_pImageCopyUtil, originalImage)
      return self\createImage2(originalImage, width, height, mutable)
    if originalImage\getType() >= OpenGLESImage.TYPE
      openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(originalImage)
      originalImage2 = SwtOpenGLESImageBridge.getBitmapImage(openGLESImage)
  image = nil
  if originalImage2\isMutable() and mutable
    originalMutableImage = originalImage2
    if not rawequal(originalMutableImage\getImage(), nil)
      imageData2 = originalMutableImage.image\getImageData()
      imageData = imageData2\scaledTo(width, height)
      image = SwtMutableImage.new(SwtDeviceComponent.createImage(imageData))
    else
      image = SwtMutableImage.new(originalMutableImage\getName(), PostLoadSwtMutableImageProcessor.new(originalMutableImage))
  else
    originalImmutableImage = originalImage2
    if not rawequal(originalImmutableImage\getImage(), nil)
      imageData2 = originalImmutableImage.image\getImageData()
      if width > 0 and height > 0
        imageData = imageData2\scaledTo(width, height)
        image = SwtImmutableImage.new(originalImage\getName(), SwtDeviceComponent.createImage(imageData))
      else
        self.logUtil\putF(self.UNABLE_pImageCopyUtil, self, self.commonStrings_pImageCopyUtil.CONSTRUCTOR)
        image = SwtImmutableImage.new(originalImmutableImage\getName(), PostLoadSwtImmutableImageProcessor.new(originalImmutableImage))
    else
      image = SwtImmutableImage.new(originalImmutableImage\getName(), PostLoadSwtImmutableImageProcessor.new(originalImmutableImage))
  image = SwtOpenGLESImageBridge.addImage(self.openGLUtil_pImageCopyUtil, image)
  return image
ImageCopyUtil.createImage2 = (originalImage, width, height, mutable) =>
  originalImage2 = originalImage
  if not (self.features_pImageCopyUtil\isFeature(self.gameFeatureFactory_pImageCopyUtil.POST_IMAGE_LOADING_MODIFICATION))
    self.logUtil\putF(self.NO_COPY_pImageCopyUtil, self, self.commonStrings_pImageCopyUtil.CONSTRUCTOR)
    return originalImage
  image = nil
  if self.features_pImageCopyUtil\isFeature(self.openGLFeatureFactory_pImageCopyUtil.OPENGL)
    displayInfoSingleton = DisplayInfoSingleton.getInstance()
    if originalImage\getType() >= OpenGLESImage.TYPE
      openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(originalImage)
      openGLESImageProperties = openGLESImage.openGLESImageProperties
      openGLWidth = openGLESImage.openGLBitmap\getWidth()
      openGLHeight = openGLESImage.openGLBitmap\getHeight()
      do
        java_o = openGLESImageProperties
        jm_fn_3 = ->
          java_v = (((width + 0.0)) / (openGLWidth + 0.0))
          openGLESImageProperties.scaleX2 = java_v
          return java_v
        java_o.scaleX = ((jm_fn_3)() + 0.0)
      do
        java_o = openGLESImageProperties
        jm_fn_4 = ->
          java_v = (((height + 0.0)) / (openGLHeight + 0.0))
          openGLESImageProperties.scaleY2 = java_v
          return java_v
        java_o.scaleY = ((jm_fn_4)() + 0.0)
      openGLESImageProperties.scaleX = openGLESImageProperties.scaleX * 0.75
      openGLESImageProperties.scaleY = openGLESImageProperties.scaleY * 0.75
      if not rawequal(java_fmod(originalImage\getHeight(), 2), 0)
        openGLESImageProperties.scaleX2 = openGLESImageProperties.scaleX2 + (1.0 / (openGLWidth + 0.0))
        openGLESImageProperties.scaleY2 = openGLESImageProperties.scaleY2 + (1.0 / (openGLHeight + 0.0))
      image = SwtOpenGLESImageBridge.asImage(openGLESImage)
    else
      image = originalImage
      openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(SwtOpenGLESImageBridge.addImage(self.openGLUtil_pImageCopyUtil, image))
      openGLESImageProperties = openGLESImage.openGLESImageProperties
      do
        java_o = openGLESImageProperties
        jm_fn_5 = ->
          java_v = (((width + 0.0)) / (openGLESImage\getWidth() + 0.0))
          openGLESImageProperties.scaleX2 = java_v
          return java_v
        java_o.scaleX = ((jm_fn_5)() + 0.0)
      do
        java_o = openGLESImageProperties
        jm_fn_6 = ->
          java_v = (((height + 0.0)) / (openGLESImage\getHeight() + 0.0))
          openGLESImageProperties.scaleY2 = java_v
          return java_v
        java_o.scaleY = ((jm_fn_6)() + 0.0)
      if (string.sub(image\getName(), 1, #self.INFORMATION_pImageCopyUtil) == self.INFORMATION_pImageCopyUtil)
        openGLESImage.openGLESImageTranslate = OpenGLESDeviceImageTranslate.new()
        openGLESDeviceImageTranslate = openGLESImage.openGLESImageTranslate
        openGLESDeviceImageTranslate.translateX = (displayInfoSingleton\getLastWidth() + 0.0) / 1.4 / openGLESImageProperties.scaleX
        openGLESDeviceImageTranslate.translateY = (java_idiv(displayInfoSingleton\getLastHeight(), 4) + 0.0) / openGLESImageProperties.scaleY
        openGLESImageProperties.scaleX = openGLESImageProperties.scaleX * 0.25
        openGLESImageProperties.scaleY = openGLESImageProperties.scaleY * 0.25
      else
        openGLESImageProperties.scaleX = openGLESImageProperties.scaleX * 0.75
        openGLESImageProperties.scaleY = openGLESImageProperties.scaleY * 0.75
        if (string.sub(image\getName(), 1, #self.LEADERBOARD_pImageCopyUtil) == self.LEADERBOARD_pImageCopyUtil)
          openGLESImage.openGLESImageTranslate = OpenGLESDeviceImageTranslate.new()
          openGLESDeviceImageTranslate = openGLESImage.openGLESImageTranslate
          openGLESDeviceImageTranslate.translateX = (java_idiv((((-(displayInfoSingleton\getLastWidth())) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 40) + 0.0) / openGLESImageProperties.scaleX
        if (string.sub(image\getName(), 1, #self.LEADERBOARD_pImageCopyUtil) == self.LEADERBOARD_pImageCopyUtil)
          nil
        else
          openGLESImageProperties.scaleX = 1.0
          openGLESImageProperties.scaleY = 1.0
      image = SwtOpenGLESImageBridge.asImage(openGLESImage)
  else
    if originalImage2\isMutable() and mutable
      originalMutableImage = originalImage2
      if not rawequal(originalMutableImage\getImage(), nil)
        imageData2 = originalMutableImage.image\getImageData()
        imageData = imageData2\scaledTo(width, height)
        image = SwtMutableImage.new(SwtDeviceComponent.createImage(imageData))
      else
        image = SwtMutableImage.new(originalMutableImage\getName(), PostLoadSwtMutableImageProcessor.new(originalMutableImage))
    else
      originalImmutableImage = originalImage2
      if not rawequal(originalImmutableImage\getImage(), nil)
        imageData2 = originalImmutableImage.image\getImageData()
        imageData = imageData2\scaledTo(width, height)
        image = SwtImmutableImage.new(originalImage\getName(), SwtDeviceComponent.createImage(imageData))
      else
        image = SwtImmutableImage.new(originalImmutableImage\getName(), PostLoadSwtImmutableImageProcessor.new(originalImmutableImage))
    image = SwtOpenGLESImageBridge.addImage(self.openGLUtil_pImageCopyUtil, image)
  return image
ImageCopyUtil.createImageScale = (originalImage, canvasScale, resize) =>
  canvasScale = canvasScale + 0.0
  if not (self.features_pImageCopyUtil\isFeature(self.gameFeatureFactory_pImageCopyUtil.POST_IMAGE_LOADING_MODIFICATION))
    self.logUtil\putF(self.NO_COPY_pImageCopyUtil, self, self.commonStrings_pImageCopyUtil.CONSTRUCTOR)
    return originalImage
  newWidth = java_int(((originalImage\getWidth() + 0.0) * canvasScale))
  newHeight = java_int(((originalImage\getHeight() + 0.0) * canvasScale))
  if resize
    if newWidth < newHeight
      newWidth = newHeight
    if newHeight < newWidth
      newHeight = newWidth
  image = self\createImageWH(originalImage, newWidth, newHeight, true)
  if image\isMutable()
    originalImageData = (originalImage\getImage())\getImageData()
    mutableImage2 = image
    halfWidthDelta = java_idiv(((((newWidth - originalImage\getWidth()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 2)
    halfHeightDelta = java_idiv(((((newHeight - originalImage\getHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 2)
    originalPixelArray = java_typed_array('I', java_new_array(0, (((originalImage\getWidth() * originalImage\getHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
    newPixelArray = java_typed_array('I', java_new_array(0, (((image\getWidth() * image\getHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
    width = originalImage\getWidth()
    height = originalImage\getHeight()
    for i = 0, height - 1
      originalImageData\getPixels(0, i, width, originalPixelArray, ((((i * width) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
    for index = halfWidthDelta, width - 1
      for index2 = halfHeightDelta, height - 1
        newPixelArray[index + (index2 * width) + 1] = originalPixelArray[(index - halfWidthDelta) + ((index2 - halfHeightDelta) * width) + 1]
    (mutableImage2\getImage())\getImageData()\setPixels(0, 0, image\getWidth(), newPixelArray, 0)
    return image
  else
    originalImmutableImage = image
    originalImageData = (originalImage\getImage())\getImageData()
    halfWidthDelta = java_idiv(((((newWidth - originalImage\getWidth()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 2)
    halfHeightDelta = java_idiv(((((newHeight - originalImage\getHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 2)
    originalPixelArray = java_typed_array('I', java_new_array(0, (((originalImage\getWidth() * originalImage\getHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
    newPixelArray = java_typed_array('I', java_new_array(0, (((image\getWidth() * image\getHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
    width = originalImage\getWidth()
    height = originalImage\getHeight()
    for i = 0, height - 1
      originalImageData\getPixels(0, i, width, originalPixelArray, ((((i * width) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
    for index = halfWidthDelta, width - 1
      for index2 = halfHeightDelta, height - 1
        newPixelArray[index + (index2 * width) + 1] = originalPixelArray[(index - halfWidthDelta) + ((index2 - halfHeightDelta) * width) + 1]
    (originalImmutableImage\getImage())\getImageData()\setPixels(0, 0, image\getWidth(), newPixelArray, 0)
    return image
  return
ImageCopyUtil.instance_f = ImageCopyUtil.new()
return ImageCopyUtil

