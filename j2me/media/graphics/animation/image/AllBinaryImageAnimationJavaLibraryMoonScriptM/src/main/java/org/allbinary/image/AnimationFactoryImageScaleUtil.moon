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
-- package org.allbinary.image
AnimationFactoryImageScaleUtil = {}
package.loaded['org.allbinary.image.AnimationFactoryImageScaleUtil'] = AnimationFactoryImageScaleUtil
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
AnimationFactoryInitializationVisitor = java_lazy('org.allbinary.animation.image.AnimationFactoryInitializationVisitor')
BaseImageAnimationFactory = java_lazy('org.allbinary.animation.image.BaseImageAnimationFactory')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
ScaleProperties = java_lazy('org.allbinary.media.ScaleProperties')
ImageJ2MEScaleUtil = java_lazy('org.allbinary.media.image.ImageJ2MEScaleUtil')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
AnimationFactoryImageScaleUtil.__index = AnimationFactoryImageScaleUtil
AnimationFactoryImageScaleUtil.className = 'AnimationFactoryImageScaleUtil'
AnimationFactoryImageScaleUtil.javaClassName = 'org.allbinary.image.AnimationFactoryImageScaleUtil'
AnimationFactoryImageScaleUtil._init_fields = =>
  self.imageScaleUtil = ImageJ2MEScaleUtil.getInstance()
  return
AnimationFactoryImageScaleUtil._jinit = (self) ->
  AnimationFactoryImageScaleUtil._init_fields(self)
  return self
AnimationFactoryImageScaleUtil.new = ->
  return AnimationFactoryImageScaleUtil._jinit(setmetatable({}, AnimationFactoryImageScaleUtil))
AnimationFactoryImageScaleUtil.getInstance = ->
  return AnimationFactoryImageScaleUtil.instance_f
AnimationFactoryImageScaleUtil.createImage = (image, width, height, scaleWidth, scaleHeight) =>
  scaledImage = nil
  if (not rawequal(scaleWidth, 0)) and (not rawequal(scaleHeight, 0))
    scaleX = ((scaleWidth + 0.0)) / ((width + 0.0))
    scaleY = ((scaleHeight + 0.0)) / ((height + 0.0))
    if (rawequal(scaleX, 1.0) and rawequal(scaleY, 1.0)) or (rawequal(scaleX, 0.0) or rawequal(scaleY, 0.0))
      scaledImage = image
    else
      scaledWidth = java_int((scaleX * (width + 0.0)))
      scaledHeight = java_int((scaleY * (height + 0.0)))
      scaledImage = self.imageScaleUtil\scale(image, scaledWidth, scaledHeight)
  else
    scaledImage = image
  return scaledImage
AnimationFactoryImageScaleUtil.processAdjust = (baseImageAnimationFactory) =>
  scaleProperties = baseImageAnimationFactory\getScalePropertiesP()
  if (not rawequal(scaleProperties.scaleWidth, 0)) and (not rawequal(scaleProperties.scaleHeight, 0))
    animationFactoryInitializationVisitor = baseImageAnimationFactory\getAnimationFactoryInitializationVisitorP()
    scaleX = ((scaleProperties.scaleWidth + 0.0)) / ((animationFactoryInitializationVisitor.width + 0.0))
    scaleY = ((scaleProperties.scaleHeight + 0.0)) / ((animationFactoryInitializationVisitor.height + 0.0))
    if (rawequal(scaleX, 1.0) and rawequal(scaleY, 1.0)) or (rawequal(scaleX, 0.0) or rawequal(scaleY, 0.0))
      nil
    else
      animationFactoryInitializationVisitor.dx = java_int((animationFactoryInitializationVisitor.originalDx * scaleX))
      animationFactoryInitializationVisitor.dy = java_int((animationFactoryInitializationVisitor.originalDy * scaleY))
  else
    nil
  return
AnimationFactoryImageScaleUtil.instance_f = AnimationFactoryImageScaleUtil.new()
return AnimationFactoryImageScaleUtil

