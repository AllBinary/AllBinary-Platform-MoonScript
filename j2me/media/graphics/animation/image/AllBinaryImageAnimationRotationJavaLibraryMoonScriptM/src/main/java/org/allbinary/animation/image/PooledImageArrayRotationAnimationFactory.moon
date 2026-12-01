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
PooledImageArrayRotationAnimationFactory = {}
package.loaded['org.allbinary.animation.image.PooledImageArrayRotationAnimationFactory'] = PooledImageArrayRotationAnimationFactory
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
Animation = java_lazy('org.allbinary.animation.Animation')
AnimationBehaviorFactory = java_lazy('org.allbinary.animation.AnimationBehaviorFactory')
AnimationInterfaceFactoryInterface = java_lazy('org.allbinary.animation.AnimationInterfaceFactoryInterface')
GameConfigurationCentral = java_lazy('org.allbinary.game.configuration.GameConfigurationCentral')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
AngleFactory = java_lazy('org.allbinary.math.AngleFactory')
ScaleProperties = java_lazy('org.allbinary.media.ScaleProperties')
ImageToRotationImageArrayUtil = java_lazy('org.allbinary.media.image.ImageToRotationImageArrayUtil')
AdjustedImageArrayRotationAnimation = java_lazy('org.allbinary.animation.image.AdjustedImageArrayRotationAnimation')
ImageArrayRotationAnimationInfo = java_lazy('org.allbinary.animation.image.ImageArrayRotationAnimationInfo')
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
PooledImageArrayRotationAnimationFactory.__index = PooledImageArrayRotationAnimationFactory
PooledImageArrayRotationAnimationFactory.className = 'PooledImageArrayRotationAnimationFactory'
PooledImageArrayRotationAnimationFactory.javaClassName = 'org.allbinary.animation.image.PooledImageArrayRotationAnimationFactory'
PooledImageArrayRotationAnimationFactory.java_implements = ' AnimationInterfaceFactoryInterface '
PooledImageArrayRotationAnimationFactory.java_interfaces = ->
  return {AnimationInterfaceFactoryInterface}
PooledImageArrayRotationAnimationFactory._init_fields = =>
  self.allBinaryImageRotationAnimationInfo = NullUtil.getInstance().NULL_OBJECT
  if self.animationBehaviorFactory == nil
    self.animationBehaviorFactory = nil
  return
PooledImageArrayRotationAnimationFactory.createFactory = (image, animationBehaviorFactory) ->
  totalAngle = java_int(AngleFactory.getInstance().TOTAL_ANGLE)
  angleIncrement = (totalAngle / GameConfigurationCentral.getInstance()\getGameControlFidelity())
  return PooledImageArrayRotationAnimationFactory.new(image, image\getWidth(), image\getHeight(), -((image\getWidth()) // (1 << (2))), -((image\getHeight()) // (1 << (2))), angleIncrement, animationBehaviorFactory)
PooledImageArrayRotationAnimationFactory.createDXY = (image, dx, dy, animationBehaviorFactory) ->
  totalAngle = java_int(AngleFactory.getInstance().TOTAL_ANGLE)
  angleIncrement = (totalAngle / GameConfigurationCentral.getInstance()\getGameControlFidelity())
  return PooledImageArrayRotationAnimationFactory.new(image, image\getWidth(), image\getHeight(), dx, dy, angleIncrement, animationBehaviorFactory)
PooledImageArrayRotationAnimationFactory._jinit = (self, image, width, height, dx, dy, angleIncrement, animationBehaviorFactory) ->
  PooledImageArrayRotationAnimationFactory._init_fields(self)
  self.animationBehaviorFactory = animationBehaviorFactory
  totalAngle = java_int(AngleFactory.getInstance().TOTAL_ANGLE)
  imageArray = ImageToRotationImageArrayUtil.getInstance()\generate(image, angleIncrement, totalAngle)
  self.allBinaryImageRotationAnimationInfo = ImageArrayRotationAnimationInfo.new(imageArray, angleIncrement, totalAngle, dx, dy)
  return self
PooledImageArrayRotationAnimationFactory.new = (...) ->
  self = setmetatable({}, PooledImageArrayRotationAnimationFactory)
  PooledImageArrayRotationAnimationFactory._jinit(self, ...)
  return self
PooledImageArrayRotationAnimationFactory.getInstance = (instanceId) =>
  return AdjustedImageArrayRotationAnimation.createAdjustedImageArrayRotationAnimationInfo(self.allBinaryImageRotationAnimationInfo, self.animationBehaviorFactory\getOrCreateInstance())
PooledImageArrayRotationAnimationFactory.setInitialScale = (scaleProperties) =>
  return
return PooledImageArrayRotationAnimationFactory

