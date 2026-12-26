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
PooledImageArrayRotationAnimationFactory.__index = PooledImageArrayRotationAnimationFactory
PooledImageArrayRotationAnimationFactory.className = 'PooledImageArrayRotationAnimationFactory'
PooledImageArrayRotationAnimationFactory.javaClassName = 'org.allbinary.animation.image.PooledImageArrayRotationAnimationFactory'
PooledImageArrayRotationAnimationFactory.java_implements = ' AnimationInterfaceFactoryInterface '
PooledImageArrayRotationAnimationFactory.java_interfaces = ->
  return {AnimationInterfaceFactoryInterface}
PooledImageArrayRotationAnimationFactory._init_fields = =>
  self.allBinaryImageRotationAnimationInfo_pPooledImageArrayRotationAnimationFactory = NullUtil.getInstance().NULL_OBJECT
  if self.animationBehaviorFactory_pPooledImageArrayRotationAnimationFactory == nil
    self.animationBehaviorFactory_pPooledImageArrayRotationAnimationFactory = nil
  return
PooledImageArrayRotationAnimationFactory.createFactory = (image, animationBehaviorFactory) ->
  totalAngle = AngleFactory.getInstance().TOTAL_ANGLE
  angleIncrement = (java_idiv(totalAngle, GameConfigurationCentral.getInstance()\getGameControlFidelity()))
  return PooledImageArrayRotationAnimationFactory.new(image, image\getWidth(), image\getHeight(), -(((image\getWidth()) // (1 << ((2) & 31)))), -(((image\getHeight()) // (1 << ((2) & 31)))), angleIncrement, animationBehaviorFactory)
PooledImageArrayRotationAnimationFactory.createDXY = (image, dx, dy, animationBehaviorFactory) ->
  totalAngle = AngleFactory.getInstance().TOTAL_ANGLE
  angleIncrement = (java_idiv(totalAngle, GameConfigurationCentral.getInstance()\getGameControlFidelity()))
  return PooledImageArrayRotationAnimationFactory.new(image, image\getWidth(), image\getHeight(), dx, dy, angleIncrement, animationBehaviorFactory)
PooledImageArrayRotationAnimationFactory._jinit = (self, image, width, height, dx, dy, angleIncrement, animationBehaviorFactory) ->
  PooledImageArrayRotationAnimationFactory._init_fields(self)
  self.animationBehaviorFactory_pPooledImageArrayRotationAnimationFactory = animationBehaviorFactory
  totalAngle = AngleFactory.getInstance().TOTAL_ANGLE
  imageArray = ImageToRotationImageArrayUtil.getInstance()\generate(image, angleIncrement, totalAngle)
  self.allBinaryImageRotationAnimationInfo_pPooledImageArrayRotationAnimationFactory = ImageArrayRotationAnimationInfo.new(imageArray, angleIncrement, totalAngle, dx, dy)
  return self
PooledImageArrayRotationAnimationFactory.new = (...) ->
  self = setmetatable({}, PooledImageArrayRotationAnimationFactory)
  PooledImageArrayRotationAnimationFactory._jinit(self, ...)
  return self
PooledImageArrayRotationAnimationFactory.getInstance = (instanceId) =>
  return AdjustedImageArrayRotationAnimation.createAdjustedImageArrayRotationAnimationInfo(self.allBinaryImageRotationAnimationInfo_pPooledImageArrayRotationAnimationFactory, self.animationBehaviorFactory_pPooledImageArrayRotationAnimationFactory\getOrCreateInstance())
PooledImageArrayRotationAnimationFactory.setInitialScale = (scaleProperties) =>
  return
return PooledImageArrayRotationAnimationFactory

