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
-- package org.allbinary.animation.image
LazyImageRotationAnimationFactory = {}
package.loaded['org.allbinary.animation.image.LazyImageRotationAnimationFactory'] = LazyImageRotationAnimationFactory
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
Animation = java_lazy('org.allbinary.animation.Animation')
AnimationBehaviorFactory = java_lazy('org.allbinary.animation.AnimationBehaviorFactory')
AnimationInterfaceFactoryInterface = java_lazy('org.allbinary.animation.AnimationInterfaceFactoryInterface')
ImageCacheFactory = java_lazy('org.allbinary.image.ImageCacheFactory')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
ScaleProperties = java_lazy('org.allbinary.media.ScaleProperties')
BaseImageAnimationFactory = java_lazy('org.allbinary.animation.image.BaseImageAnimationFactory')
LazyImageRotationAnimation = java_lazy('org.allbinary.animation.image.LazyImageRotationAnimation')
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
LazyImageRotationAnimationFactory.__index = LazyImageRotationAnimationFactory
LazyImageRotationAnimationFactory.className = 'LazyImageRotationAnimationFactory'
LazyImageRotationAnimationFactory.javaClassName = 'org.allbinary.animation.image.LazyImageRotationAnimationFactory'
LazyImageRotationAnimationFactory.java_implements = ' AnimationInterfaceFactoryInterface '
LazyImageRotationAnimationFactory.java_interfaces = ->
  return {AnimationInterfaceFactoryInterface}
LazyImageRotationAnimationFactory._init_fields = =>
  if self.layoutIndex == nil
    self.layoutIndex = 0
  if self.animationInterfaceFactoryInterface == nil
    self.animationInterfaceFactoryInterface = nil
  self.scaleProperties = ScaleProperties.instance_f
  return
LazyImageRotationAnimationFactory._jinit = (self, layoutIndex, associatedLazyAnimationId, animationInterfaceFactoryInterface) ->
  LazyImageRotationAnimationFactory._init_fields(self)
  self.layoutIndex = layoutIndex
  self.animationInterfaceFactoryInterface = animationInterfaceFactoryInterface
  ImageCacheFactory.getInstance().hasAnyLazyAnimationFactories = true
  if rawequal(self.animationInterfaceFactoryInterface.animationBehaviorFactory, AnimationBehaviorFactory.getInstance())
    ForcedLogUtil.log('Using default AnimationBehaviorFactory with IndexedAnimationFactory', self)
  return self
LazyImageRotationAnimationFactory.new = (...) ->
  self = setmetatable({}, LazyImageRotationAnimationFactory)
  LazyImageRotationAnimationFactory._jinit(self, ...)
  return self
LazyImageRotationAnimationFactory.getInstance = (instanceId) =>
  if self.animationInterfaceFactoryInterface\getImage()\isReady()
    self.animationInterfaceFactoryInterface\setInitialScale(self.scaleProperties)
    return self.animationInterfaceFactoryInterface\getInstance(instanceId)
  else
    return LazyImageRotationAnimation.new(self.layoutIndex, instanceId, self.scaleProperties, self.animationInterfaceFactoryInterface, self.animationInterfaceFactoryInterface.animationBehaviorFactory\getOrCreateInstance())
  return
LazyImageRotationAnimationFactory.setInitialScale = (scaleProperties) =>
  self.scaleProperties = scaleProperties
  return
return LazyImageRotationAnimationFactory

