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
Animation = java_lazy('org.allbinary.animation.Animation')
AnimationBehaviorFactory = java_lazy('org.allbinary.animation.AnimationBehaviorFactory')
AnimationInterfaceFactoryInterface = java_lazy('org.allbinary.animation.AnimationInterfaceFactoryInterface')
ImageCacheFactory = java_lazy('org.allbinary.image.ImageCacheFactory')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
ScaleProperties = java_lazy('org.allbinary.media.ScaleProperties')
BaseImageAnimationFactory = java_lazy('org.allbinary.animation.image.BaseImageAnimationFactory')
LazyImageRotationAnimation = java_lazy('org.allbinary.animation.image.LazyImageRotationAnimation')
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
LazyImageRotationAnimationFactory.__index = LazyImageRotationAnimationFactory
LazyImageRotationAnimationFactory.className = 'LazyImageRotationAnimationFactory'
LazyImageRotationAnimationFactory.javaClassName = 'org.allbinary.animation.image.LazyImageRotationAnimationFactory'
LazyImageRotationAnimationFactory.java_implements = ' AnimationInterfaceFactoryInterface '
LazyImageRotationAnimationFactory.java_interfaces = ->
  return {AnimationInterfaceFactoryInterface}
LazyImageRotationAnimationFactory._init_fields = =>
  if self.layoutIndex_pLazyImageRotationAnimationFactory == nil
    self.layoutIndex_pLazyImageRotationAnimationFactory = 0
  if self.animationInterfaceFactoryInterface_pLazyImageRotationAnimationFactory == nil
    self.animationInterfaceFactoryInterface_pLazyImageRotationAnimationFactory = nil
  self.scaleProperties = ScaleProperties.instance_f
  return
LazyImageRotationAnimationFactory._jinit = (self, layoutIndex, associatedLazyAnimationId, animationInterfaceFactoryInterface) ->
  LazyImageRotationAnimationFactory._init_fields(self)
  self.layoutIndex_pLazyImageRotationAnimationFactory = layoutIndex
  self.animationInterfaceFactoryInterface_pLazyImageRotationAnimationFactory = animationInterfaceFactoryInterface
  do
    java_o = ImageCacheFactory.getInstance()
    java_o.hasAnyLazyAnimationFactories = true
  if rawequal(self.animationInterfaceFactoryInterface_pLazyImageRotationAnimationFactory.animationBehaviorFactory, AnimationBehaviorFactory.getInstance())
    ForcedLogUtil.log('Using default AnimationBehaviorFactory with IndexedAnimationFactory', self)
  return self
LazyImageRotationAnimationFactory.new = (...) ->
  self = setmetatable({}, LazyImageRotationAnimationFactory)
  LazyImageRotationAnimationFactory._jinit(self, ...)
  return self
LazyImageRotationAnimationFactory.getInstance = (instanceId) =>
  if self.animationInterfaceFactoryInterface_pLazyImageRotationAnimationFactory\getImage()\isReady()
    self.animationInterfaceFactoryInterface_pLazyImageRotationAnimationFactory\setInitialScale(self.scaleProperties)
    return self.animationInterfaceFactoryInterface_pLazyImageRotationAnimationFactory\getInstance(instanceId)
  else
    return LazyImageRotationAnimation.new(self.layoutIndex_pLazyImageRotationAnimationFactory, instanceId, self.scaleProperties, self.animationInterfaceFactoryInterface_pLazyImageRotationAnimationFactory, self.animationInterfaceFactoryInterface_pLazyImageRotationAnimationFactory.animationBehaviorFactory\getOrCreateInstance())
  return
LazyImageRotationAnimationFactory.setInitialScale = (scaleProperties) =>
  self.scaleProperties = scaleProperties
  return
return LazyImageRotationAnimationFactory

