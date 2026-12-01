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
ImageArrayAnimationFactory = {}
package.loaded['org.allbinary.animation.image.ImageArrayAnimationFactory'] = ImageArrayAnimationFactory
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
AnimationBehavior = java_lazy('org.allbinary.animation.AnimationBehavior')
AnimationBehaviorFactory = java_lazy('org.allbinary.animation.AnimationBehaviorFactory')
AnimationInterfaceFactoryInterface = java_lazy('org.allbinary.animation.AnimationInterfaceFactoryInterface')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
ScaleProperties = java_lazy('org.allbinary.media.ScaleProperties')
AdjustedImageArrayAnimation = java_lazy('org.allbinary.animation.image.AdjustedImageArrayAnimation')
ImageArrayAnimation = java_lazy('org.allbinary.animation.image.ImageArrayAnimation')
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
ImageArrayAnimationFactory.__index = ImageArrayAnimationFactory
ImageArrayAnimationFactory.className = 'ImageArrayAnimationFactory'
ImageArrayAnimationFactory.javaClassName = 'org.allbinary.animation.image.ImageArrayAnimationFactory'
ImageArrayAnimationFactory.java_implements = ' AnimationInterfaceFactoryInterface '
ImageArrayAnimationFactory.java_interfaces = ->
  return {AnimationInterfaceFactoryInterface}
ImageArrayAnimationFactory._init_fields = =>
  self.dx = 0
  self.dy = 0
  if self.imageArray == nil
    self.imageArray = nil
  if self.animationBehaviorFactory == nil
    self.animationBehaviorFactory = nil
  return
ImageArrayAnimationFactory._jinit = (self, imageArray, dx, dy, animationBehaviorFactory) ->
  ImageArrayAnimationFactory._init_fields(self)
  self.imageArray = imageArray
  self.animationBehaviorFactory = animationBehaviorFactory
  self.dx = dx
  self.dy = dy
  return self
ImageArrayAnimationFactory.new = (...) ->
  self = setmetatable({}, ImageArrayAnimationFactory)
  ImageArrayAnimationFactory._jinit(self, ...)
  return self
ImageArrayAnimationFactory.getInstance = (instanceId) =>
  if (not rawequal(self.dx, 0)) or (not rawequal(self.dy, 0))
    return AdjustedImageArrayAnimation.new(self.imageArray, self.dx, self.dy, self.animationBehaviorFactory\getOrCreateInstance())
  else
    return ImageArrayAnimation.new(self.imageArray, AnimationBehavior.getInstance())
  return
ImageArrayAnimationFactory.setInitialScale = (scaleProperties) =>
  return
return ImageArrayAnimationFactory

