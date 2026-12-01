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
ImageCopyUtil.__index = ImageCopyUtil
ImageCopyUtil.className = 'ImageCopyUtil'
ImageCopyUtil.javaClassName = 'org.allbinary.media.image.ImageCopyUtil'
ImageCopyUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.gameFeatureFactory = GameFeatureFactory.getInstance()
  self.features = Features.getInstance()
  self.openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
  self.openGLUtil = OpenGLUtil.getInstance()
  self.openGLESImageExclusionUtil = OpenGLESImageExclusionUtil.getInstance()
  self.NO_COPY = 'SWT should not copy images after initial loading as the alpha is not honored'
  self.UNABLE = 'Unable to scale image without dimensions'
  self.INFORMATION = 'about_'
  self.LEADERBOARD = 'leaderboard'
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
  if self.features\isFeature(self.openGLFeatureFactory.OPENGL)
    image = originalImage
    image = SwtOpenGLESImageBridge.addImage(self.openGLUtil, image)
    return image
  else
    return self\createImage(originalImage)
  return
ImageCopyUtil.createImage = (originalImage) =>
  if not (self.features\isFeature(self.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION))
    self.logUtil\putF(self.NO_COPY, self, self.commonStrings.CONSTRUCTOR)
    return originalImage
  originalImage2 = originalImage
  if self.features\isFeature(self.openGLFeatureFactory.OPENGL)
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
  image = SwtOpenGLESImageBridge.addImage(self.openGLUtil, image)
  return image
ImageCopyUtil.createImageWH = (originalImage, width, height, mutable) =>
  originalImage2 = originalImage
  if not (self.features\isFeature(self.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION))
    self.logUtil\putF(self.NO_COPY, self, self.commonStrings.CONSTRUCTOR)
    return originalImage
  if self.features\isFeature(self.openGLFeatureFactory.OPENGL)
    if SwtOpenGLESImageBridge.isCustomScaling(self.openGLESImageExclusionUtil, originalImage)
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
        self.logUtil\putF(self.UNABLE, self, self.commonStrings.CONSTRUCTOR)
        image = SwtImmutableImage.new(originalImmutableImage\getName(), PostLoadSwtImmutableImageProcessor.new(originalImmutableImage))
    else
      image = SwtImmutableImage.new(originalImmutableImage\getName(), PostLoadSwtImmutableImageProcessor.new(originalImmutableImage))
  image = SwtOpenGLESImageBridge.addImage(self.openGLUtil, image)
  return image
ImageCopyUtil.createImage2 = (originalImage, width, height, mutable) =>
  originalImage2 = originalImage
  if not (self.features\isFeature(self.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION))
    self.logUtil\putF(self.NO_COPY, self, self.commonStrings.CONSTRUCTOR)
    return originalImage
  image = nil
  if self.features\isFeature(self.openGLFeatureFactory.OPENGL)
    displayInfoSingleton = DisplayInfoSingleton.getInstance()
    if originalImage\getType() >= OpenGLESImage.TYPE
      openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(originalImage)
      openGLESImageProperties = openGLESImage.openGLESImageProperties
      openGLWidth = openGLESImage.openGLBitmap\getWidth()
      openGLHeight = openGLESImage.openGLBitmap\getHeight()
      openGLESImageProperties.scaleX2 = (((width + 0.0)) / (openGLWidth + 0.0))
      openGLESImageProperties.scaleX = openGLESImageProperties.scaleX2
      openGLESImageProperties.scaleY2 = (((height + 0.0)) / (openGLHeight + 0.0))
      openGLESImageProperties.scaleY = openGLESImageProperties.scaleY2
      openGLESImageProperties.scaleX = openGLESImageProperties.scaleX * 0.75
      openGLESImageProperties.scaleY = openGLESImageProperties.scaleY * 0.75
      if not rawequal(originalImage\getHeight() % 2, 0)
        openGLESImageProperties.scaleX2 = openGLESImageProperties.scaleX2 + (1.0 / (openGLWidth + 0.0))
        openGLESImageProperties.scaleY2 = openGLESImageProperties.scaleY2 + (1.0 / (openGLHeight + 0.0))
      image = SwtOpenGLESImageBridge.asImage(openGLESImage)
    else
      image = originalImage
      openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(SwtOpenGLESImageBridge.addImage(self.openGLUtil, image))
      openGLESImageProperties = openGLESImage.openGLESImageProperties
      openGLESImageProperties.scaleX2 = ((((width + 0.0)) / openGLESImage\getWidth()) + 0.0)
      openGLESImageProperties.scaleX = openGLESImageProperties.scaleX2
      openGLESImageProperties.scaleY2 = ((((height + 0.0)) / openGLESImage\getHeight()) + 0.0)
      openGLESImageProperties.scaleY = openGLESImageProperties.scaleY2
      if image\getName()\startsWith(self.INFORMATION)
        openGLESImage.openGLESImageTranslate = OpenGLESDeviceImageTranslate.new()
        openGLESDeviceImageTranslate = openGLESImage.openGLESImageTranslate
        openGLESDeviceImageTranslate.translateX = displayInfoSingleton\getLastWidth() / 1.4 / openGLESImageProperties.scaleX
        openGLESDeviceImageTranslate.translateY = displayInfoSingleton\getLastHeight() / 4 / openGLESImageProperties.scaleY
        openGLESImageProperties.scaleX = openGLESImageProperties.scaleX * 0.25
        openGLESImageProperties.scaleY = openGLESImageProperties.scaleY * 0.25
      else
        openGLESImageProperties.scaleX = openGLESImageProperties.scaleX * 0.75
        openGLESImageProperties.scaleY = openGLESImageProperties.scaleY * 0.75
        if image\getName()\startsWith(self.LEADERBOARD)
          openGLESImage.openGLESImageTranslate = OpenGLESDeviceImageTranslate.new()
          openGLESDeviceImageTranslate = openGLESImage.openGLESImageTranslate
          openGLESDeviceImageTranslate.translateX = (-displayInfoSingleton\getLastWidth()) / 40 / openGLESImageProperties.scaleX
        if image\getName()\startsWith(self.LEADERBOARD)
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
    image = SwtOpenGLESImageBridge.addImage(self.openGLUtil, image)
  return image
ImageCopyUtil.createImageScale = (originalImage, canvasScale, resize) =>
  if not (self.features\isFeature(self.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION))
    self.logUtil\putF(self.NO_COPY, self, self.commonStrings.CONSTRUCTOR)
    return originalImage
  newWidth = java_int((originalImage\getWidth() * canvasScale))
  newHeight = java_int((originalImage\getHeight() * canvasScale))
  if resize
    if newWidth < newHeight
      newWidth = newHeight
    if newHeight < newWidth
      newHeight = newWidth
  image = self\createImageWH(originalImage, newWidth, newHeight, true)
  if image\isMutable()
    originalImageData = (originalImage\getImage())\getImageData()
    mutableImage2 = image
    halfWidthDelta = (newWidth - originalImage\getWidth()) / 2
    halfHeightDelta = (newHeight - originalImage\getHeight()) / 2
    originalPixelArray = java_typed_array('I', java_new_array(0, originalImage\getWidth() * originalImage\getHeight()))
    newPixelArray = java_typed_array('I', java_new_array(0, image\getWidth() * image\getHeight()))
    width = originalImage\getWidth()
    height = originalImage\getHeight()
    for i = 0, height - 1
      originalImageData\getPixels(0, i, width, originalPixelArray, (i * width))
    for index = halfWidthDelta, width - 1
      for index2 = halfHeightDelta, height - 1
        newPixelArray[index + (index2 * width) + 1] = originalPixelArray[(index - halfWidthDelta) + ((index2 - halfHeightDelta) * width) + 1]
    (mutableImage2\getImage())\getImageData()\setPixels(0, 0, image\getWidth(), newPixelArray, 0)
    return image
  else
    originalImmutableImage = image
    originalImageData = (originalImage\getImage())\getImageData()
    halfWidthDelta = (newWidth - originalImage\getWidth()) / 2
    halfHeightDelta = (newHeight - originalImage\getHeight()) / 2
    originalPixelArray = java_typed_array('I', java_new_array(0, originalImage\getWidth() * originalImage\getHeight()))
    newPixelArray = java_typed_array('I', java_new_array(0, image\getWidth() * image\getHeight()))
    width = originalImage\getWidth()
    height = originalImage\getHeight()
    for i = 0, height - 1
      originalImageData\getPixels(0, i, width, originalPixelArray, (i * width))
    for index = halfWidthDelta, width - 1
      for index2 = halfHeightDelta, height - 1
        newPixelArray[index + (index2 * width) + 1] = originalPixelArray[(index - halfWidthDelta) + ((index2 - halfHeightDelta) * width) + 1]
    (originalImmutableImage\getImage())\getImageData()\setPixels(0, 0, image\getWidth(), newPixelArray, 0)
    return image
  return
ImageCopyUtil.instance_f = ImageCopyUtil.new()
return ImageCopyUtil

