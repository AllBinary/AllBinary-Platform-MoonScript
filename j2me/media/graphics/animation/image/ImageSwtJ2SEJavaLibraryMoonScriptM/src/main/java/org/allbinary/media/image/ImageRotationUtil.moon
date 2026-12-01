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
Image = java_lazy('javax.microedition.lcdui.Image')
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
OpenGLFeatureFactory = java_lazy('org.allbinary.graphics.opengles.OpenGLFeatureFactory')
OpenGLESImage = java_lazy('org.allbinary.image.opengles.OpenGLESImage')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
GC = java_lazy('org.eclipse.swt.graphics.GC')
SwtImmutableImage = java_lazy('org.microemu.device.swt.SwtImmutableImage')
SwtMutableImage = java_lazy('org.microemu.device.swt.SwtMutableImage')
ImageSwtRotationUtil = java_lazy('org.allbinary.media.image.ImageSwtRotationUtil')
SwtOpenGLESImageBridge = java_lazy('org.allbinary.media.image.SwtOpenGLESImageBridge')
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
  self.imageSwtRotationUtil = ImageSwtRotationUtil.getInstance()
  self.features = Features.getInstance()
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
  originalImage2 = originalImage
  if self.features\isFeature(OpenGLFeatureFactory.getInstance().OPENGL)
    if image\getType() >= OpenGLESImage.TYPE
      openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(image)
      openGLESImage.openGLESImageProperties.angle = totalAngle
      return
    else
      PreLogUtil.put(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('OpenGL but image is: ') .. require('allbinary_java').to_string(image)) .. require('allbinary_java').to_string(' type: ')) .. require('allbinary_java').to_string(image\getType()), self, 'rotateImage')
  originalSwtImage = (originalImage2\getImage())
  gc = nil
  copySwtImage = nil
  if image\isMutable()
    swtImage = image
    copySwtImage = swtImage\getImage()
    gc = swtImage\getGc()
    self.imageSwtRotationUtil\rotateImage(originalSwtImage, copySwtImage, gc, totalAngle)
  else
    PreLogUtil.put(require('allbinary_java').to_string('No rotation for: ') .. require('allbinary_java').to_string(tostring(image)), self, 'rotateImage')
  return
ImageRotationUtil.createRotatedImage = (originalImage, rotationInDegrees) =>
  return originalImage
ImageRotationUtil.instance_f = ImageRotationUtil.new()
return ImageRotationUtil

