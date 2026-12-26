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
ImageCaptionIndexedAnimationFactory.__index = ImageCaptionIndexedAnimationFactory
ImageCaptionIndexedAnimationFactory.className = 'ImageCaptionIndexedAnimationFactory'
ImageCaptionIndexedAnimationFactory.javaClassName = 'org.allbinary.animation.image.sprite.ImageCaptionIndexedAnimationFactory'
ImageCaptionIndexedAnimationFactory.java_implements = ' AnimationInterfaceFactoryInterface '
ImageCaptionIndexedAnimationFactory.java_interfaces = ->
  return {AnimationInterfaceFactoryInterface}
ImageCaptionIndexedAnimationFactory._init_fields = =>
  self.animationFactoryImageScaleUtil = AnimationFactoryImageScaleUtil.getInstance()
  self.animationFactorySpriteScaleUtil_pImageCaptionIndexedAnimationFactory = AnimationFactorySpriteScaleUtil.getInstance()
  if self.captionImage_pImageCaptionIndexedAnimationFactory == nil
    self.captionImage_pImageCaptionIndexedAnimationFactory = nil
  if self.spriteMovieImage_pImageCaptionIndexedAnimationFactory == nil
    self.spriteMovieImage_pImageCaptionIndexedAnimationFactory = nil
  if self.frameWidth_pImageCaptionIndexedAnimationFactory == nil
    self.frameWidth_pImageCaptionIndexedAnimationFactory = 0
  if self.frameHeight_pImageCaptionIndexedAnimationFactory == nil
    self.frameHeight_pImageCaptionIndexedAnimationFactory = 0
  if self.captionDx_pImageCaptionIndexedAnimationFactory == nil
    self.captionDx_pImageCaptionIndexedAnimationFactory = 0
  if self.captionDy_pImageCaptionIndexedAnimationFactory == nil
    self.captionDy_pImageCaptionIndexedAnimationFactory = 0
  if self.dx_pImageCaptionIndexedAnimationFactory == nil
    self.dx_pImageCaptionIndexedAnimationFactory = 0
  if self.dy_pImageCaptionIndexedAnimationFactory == nil
    self.dy_pImageCaptionIndexedAnimationFactory = 0
  if self.time_pImageCaptionIndexedAnimationFactory == nil
    self.time_pImageCaptionIndexedAnimationFactory = 0
  if self.soundInterface_pImageCaptionIndexedAnimationFactory == nil
    self.soundInterface_pImageCaptionIndexedAnimationFactory = nil
  self.scaleProperties = ScaleProperties.instance_f
  if self.animationBehaviorFactory_pImageCaptionIndexedAnimationFactory == nil
    self.animationBehaviorFactory_pImageCaptionIndexedAnimationFactory = nil
  return
ImageCaptionIndexedAnimationFactory._jinit = (self, captionImage, spriteMovieImage, soundInterface, frameWidth, frameHeight, captionDx, captionDy, dx, dy, time, animationBehaviorFactory) ->
  ImageCaptionIndexedAnimationFactory._init_fields(self)
  if rawequal(animationBehaviorFactory, AnimationBehaviorFactory.getInstance())
    ForcedLogUtil.log('Using default AnimationBehaviorFactory with IndexedAnimationFactory', self)
  self.captionImage_pImageCaptionIndexedAnimationFactory = captionImage
  self.spriteMovieImage_pImageCaptionIndexedAnimationFactory = spriteMovieImage
  self.frameWidth_pImageCaptionIndexedAnimationFactory = frameWidth
  self.frameHeight_pImageCaptionIndexedAnimationFactory = frameHeight
  self.captionDx_pImageCaptionIndexedAnimationFactory = captionDx
  self.captionDy_pImageCaptionIndexedAnimationFactory = captionDy
  self.dx_pImageCaptionIndexedAnimationFactory = dx
  self.dy_pImageCaptionIndexedAnimationFactory = dy
  self.time_pImageCaptionIndexedAnimationFactory = time
  self.soundInterface_pImageCaptionIndexedAnimationFactory = soundInterface
  self.animationBehaviorFactory_pImageCaptionIndexedAnimationFactory = animationBehaviorFactory
  return self
ImageCaptionIndexedAnimationFactory.new = (...) ->
  self = setmetatable({}, ImageCaptionIndexedAnimationFactory)
  ImageCaptionIndexedAnimationFactory._jinit(self, ...)
  return self
ImageCaptionIndexedAnimationFactory.getInstance = (instanceId) =>
  scaledImage = self.animationFactoryImageScaleUtil\createImage(self.captionImage_pImageCaptionIndexedAnimationFactory, self.captionImage_pImageCaptionIndexedAnimationFactory\getWidth(), self.captionImage_pImageCaptionIndexedAnimationFactory\getHeight(), self.scaleProperties.scaleWidth, self.scaleProperties.scaleHeight)
  animationInterface = ImageAnimation.new(scaledImage, self.animationBehaviorFactory_pImageCaptionIndexedAnimationFactory\getOrCreateInstance())
  sprite = self.animationFactorySpriteScaleUtil_pImageCaptionIndexedAnimationFactory\createImage(self.spriteMovieImage_pImageCaptionIndexedAnimationFactory, self.frameWidth_pImageCaptionIndexedAnimationFactory, self.frameHeight_pImageCaptionIndexedAnimationFactory, self.scaleProperties.scaleWidth, self.scaleProperties.scaleHeight)
  movieIndexedAnimationInterface = SpriteIndexedAnimation.new(sprite, self.spriteMovieImage_pImageCaptionIndexedAnimationFactory, BasicColorUtil.getInstance().ZERO_ARRAY, self.animationBehaviorFactory_pImageCaptionIndexedAnimationFactory\getOrCreateInstance())
  player = self.soundInterface_pImageCaptionIndexedAnimationFactory\getPlayerP()
  if rawequal(player, nil)
    error(require('java.lang.Exception').new('Sound Was not Initialized'), 0)
  return CaptionIndexedAnimation.new(animationInterface, movieIndexedAnimationInterface, player, self.captionDx_pImageCaptionIndexedAnimationFactory, self.captionDy_pImageCaptionIndexedAnimationFactory, self.dx_pImageCaptionIndexedAnimationFactory, self.dy_pImageCaptionIndexedAnimationFactory, self.time_pImageCaptionIndexedAnimationFactory, self.animationBehaviorFactory_pImageCaptionIndexedAnimationFactory\getOrCreateInstance())
ImageCaptionIndexedAnimationFactory.setInitialScale = (scaleProperties) =>
  self.scaleProperties = scaleProperties
  return
return ImageCaptionIndexedAnimationFactory

