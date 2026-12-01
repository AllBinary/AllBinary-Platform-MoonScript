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
-- package org.allbinary.animation.image
AllBinaryFlickerAndroidImageRotationAnimationFactory = {}
package.loaded['org.allbinary.animation.image.AllBinaryFlickerAndroidImageRotationAnimationFactory'] = AllBinaryFlickerAndroidImageRotationAnimationFactory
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
NullImage = java_lazy('javax.microedition.lcdui.NullImage')
Animation = java_lazy('org.allbinary.animation.Animation')
AnimationBehaviorFactory = java_lazy('org.allbinary.animation.AnimationBehaviorFactory')
AnimationInterfaceFactoryInterface = java_lazy('org.allbinary.animation.AnimationInterfaceFactoryInterface')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
ImageCopyUtil = java_lazy('org.allbinary.media.image.ImageCopyUtil')
AngleFactory = java_lazy('org.allbinary.math.AngleFactory')
AngleInfo = java_lazy('org.allbinary.math.AngleInfo')
ScaleProperties = java_lazy('org.allbinary.media.ScaleProperties')
AllBinaryFlickerAndroidImageRotationAnimation = java_lazy('org.allbinary.animation.image.AllBinaryFlickerAndroidImageRotationAnimation')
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
AllBinaryFlickerAndroidImageRotationAnimationFactory.__index = AllBinaryFlickerAndroidImageRotationAnimationFactory
AllBinaryFlickerAndroidImageRotationAnimationFactory.className = 'AllBinaryFlickerAndroidImageRotationAnimationFactory'
AllBinaryFlickerAndroidImageRotationAnimationFactory.javaClassName = 'org.allbinary.animation.image.AllBinaryFlickerAndroidImageRotationAnimationFactory'
AllBinaryFlickerAndroidImageRotationAnimationFactory.java_implements = ' AnimationInterfaceFactoryInterface '
AllBinaryFlickerAndroidImageRotationAnimationFactory.java_interfaces = ->
  return {AnimationInterfaceFactoryInterface}
AllBinaryFlickerAndroidImageRotationAnimationFactory._init_fields = =>
  self.image = NullImage.NULL_IMAGE
  if self.angleIncrement == nil
    self.angleIncrement = 0
  if self.animationBehaviorFactory == nil
    self.animationBehaviorFactory = nil
  return
AllBinaryFlickerAndroidImageRotationAnimationFactory._jinit = (self, image, width, height, angleIncrement, animationBehaviorFactory) ->
  AllBinaryFlickerAndroidImageRotationAnimationFactory._init_fields(self)
  self\setImage(image)
  self.angleIncrement = angleIncrement
  self.animationBehaviorFactory = animationBehaviorFactory
  return self
AllBinaryFlickerAndroidImageRotationAnimationFactory.new = (...) ->
  self = setmetatable({}, AllBinaryFlickerAndroidImageRotationAnimationFactory)
  AllBinaryFlickerAndroidImageRotationAnimationFactory._jinit(self, ...)
  return self
AllBinaryFlickerAndroidImageRotationAnimationFactory.getInstance = (instanceId) =>
  image = ImageCopyUtil.getInstance()\createImage(self\getImage())
  return AllBinaryFlickerAndroidImageRotationAnimation.new(self\getImage(), image, AngleInfo.getInstance(self.angleIncrement), AngleFactory.getInstance().TOTAL_ANGLE, self.animationBehaviorFactory\getOrCreateInstance())
AllBinaryFlickerAndroidImageRotationAnimationFactory.getAngleIncrement = =>
  return self.angleIncrement
AllBinaryFlickerAndroidImageRotationAnimationFactory.setImage = (image) =>
  self.image = image
  return
AllBinaryFlickerAndroidImageRotationAnimationFactory.getImage = =>
  return self.image
AllBinaryFlickerAndroidImageRotationAnimationFactory.setInitialScale = (scaleProperties) =>
  return
return AllBinaryFlickerAndroidImageRotationAnimationFactory

