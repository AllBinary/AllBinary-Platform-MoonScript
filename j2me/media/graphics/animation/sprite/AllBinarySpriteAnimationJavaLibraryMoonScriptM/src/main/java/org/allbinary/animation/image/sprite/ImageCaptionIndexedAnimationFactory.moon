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
-- package org.allbinary.animation.image.sprite
ImageCaptionIndexedAnimationFactory = {}
package.loaded['org.allbinary.animation.image.sprite.ImageCaptionIndexedAnimationFactory'] = ImageCaptionIndexedAnimationFactory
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
Sprite = java_lazy('javax.microedition.lcdui.game.Sprite')
Player = java_lazy('javax.microedition.media.Player')
Animation = java_lazy('org.allbinary.animation.Animation')
AnimationBehaviorFactory = java_lazy('org.allbinary.animation.AnimationBehaviorFactory')
AnimationInterfaceFactoryInterface = java_lazy('org.allbinary.animation.AnimationInterfaceFactoryInterface')
IndexedAnimation = java_lazy('org.allbinary.animation.IndexedAnimation')
CaptionIndexedAnimation = java_lazy('org.allbinary.animation.caption.CaptionIndexedAnimation')
ImageAnimation = java_lazy('org.allbinary.animation.image.ImageAnimation')
BasicColorUtil = java_lazy('org.allbinary.graphics.color.BasicColorUtil')
AnimationFactoryImageScaleUtil = java_lazy('org.allbinary.image.AnimationFactoryImageScaleUtil')
AnimationFactorySpriteScaleUtil = java_lazy('org.allbinary.image.sprite.AnimationFactorySpriteScaleUtil')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
ScaleProperties = java_lazy('org.allbinary.media.ScaleProperties')
Sound = java_lazy('org.allbinary.media.audio.Sound')
SpriteIndexedAnimation = java_lazy('org.allbinary.animation.image.sprite.SpriteIndexedAnimation')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
ImageCaptionIndexedAnimationFactory.__index = ImageCaptionIndexedAnimationFactory
ImageCaptionIndexedAnimationFactory.className = 'ImageCaptionIndexedAnimationFactory'
ImageCaptionIndexedAnimationFactory.javaClassName = 'org.allbinary.animation.image.sprite.ImageCaptionIndexedAnimationFactory'
ImageCaptionIndexedAnimationFactory.java_implements = ' AnimationInterfaceFactoryInterface '
ImageCaptionIndexedAnimationFactory.java_interfaces = ->
  return {AnimationInterfaceFactoryInterface}
ImageCaptionIndexedAnimationFactory._init_fields = =>
  self.animationFactoryImageScaleUtil = AnimationFactoryImageScaleUtil.getInstance()
  self.animationFactorySpriteScaleUtil = AnimationFactorySpriteScaleUtil.getInstance()
  if self.captionImage == nil
    self.captionImage = nil
  if self.spriteMovieImage == nil
    self.spriteMovieImage = nil
  if self.frameWidth == nil
    self.frameWidth = 0
  if self.frameHeight == nil
    self.frameHeight = 0
  if self.captionDx == nil
    self.captionDx = 0
  if self.captionDy == nil
    self.captionDy = 0
  if self.dx == nil
    self.dx = 0
  if self.dy == nil
    self.dy = 0
  if self.time == nil
    self.time = 0
  if self.soundInterface == nil
    self.soundInterface = nil
  self.scaleProperties = ScaleProperties.instance_f
  if self.animationBehaviorFactory == nil
    self.animationBehaviorFactory = nil
  return
ImageCaptionIndexedAnimationFactory._jinit = (self, captionImage, spriteMovieImage, soundInterface, frameWidth, frameHeight, captionDx, captionDy, dx, dy, time, animationBehaviorFactory) ->
  ImageCaptionIndexedAnimationFactory._init_fields(self)
  if rawequal(animationBehaviorFactory, AnimationBehaviorFactory.getInstance())
    ForcedLogUtil.log('Using default AnimationBehaviorFactory with IndexedAnimationFactory', self)
  self.captionImage = captionImage
  self.spriteMovieImage = spriteMovieImage
  self.frameWidth = frameWidth
  self.frameHeight = frameHeight
  self.captionDx = captionDx
  self.captionDy = captionDy
  self.dx = dx
  self.dy = dy
  self.time = time
  self.soundInterface = soundInterface
  self.animationBehaviorFactory = animationBehaviorFactory
  return self
ImageCaptionIndexedAnimationFactory.new = (...) ->
  self = setmetatable({}, ImageCaptionIndexedAnimationFactory)
  ImageCaptionIndexedAnimationFactory._jinit(self, ...)
  return self
ImageCaptionIndexedAnimationFactory.getInstance = (instanceId) =>
  scaledImage = self.animationFactoryImageScaleUtil\createImage(self.captionImage, self.captionImage\getWidth(), self.captionImage\getHeight(), self.scaleProperties.scaleWidth, self.scaleProperties.scaleHeight)
  animationInterface = ImageAnimation.new(scaledImage, self.animationBehaviorFactory\getOrCreateInstance())
  sprite = self.animationFactorySpriteScaleUtil\createImage(self.spriteMovieImage, self.frameWidth, self.frameHeight, self.scaleProperties.scaleWidth, self.scaleProperties.scaleHeight)
  movieIndexedAnimationInterface = SpriteIndexedAnimation.new(sprite, self.spriteMovieImage, BasicColorUtil.getInstance().ZERO_ARRAY, self.animationBehaviorFactory\getOrCreateInstance())
  player = self.soundInterface\getPlayerP()
  if rawequal(player, nil)
    error(require('java.lang.Exception').new('Sound Was not Initialized'), 0)
  return CaptionIndexedAnimation.new(animationInterface, movieIndexedAnimationInterface, player, self.captionDx, self.captionDy, self.dx, self.dy, self.time, self.animationBehaviorFactory\getOrCreateInstance())
ImageCaptionIndexedAnimationFactory.setInitialScale = (scaleProperties) =>
  self.scaleProperties = scaleProperties
  return
return ImageCaptionIndexedAnimationFactory

