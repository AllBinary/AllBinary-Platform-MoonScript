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
-- package org.allbinary.animation.text
CustomTextAnimationFactory = {}
package.loaded['org.allbinary.animation.text.CustomTextAnimationFactory'] = CustomTextAnimationFactory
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
Font = java_lazy('javax.microedition.lcdui.Font')
Animation = java_lazy('org.allbinary.animation.Animation')
AnimationBehaviorFactory = java_lazy('org.allbinary.animation.AnimationBehaviorFactory')
AnimationInterfaceFactoryInterface = java_lazy('org.allbinary.animation.AnimationInterfaceFactoryInterface')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
ScaleProperties = java_lazy('org.allbinary.media.ScaleProperties')
AdjustCustomTextAnimation = java_lazy('org.allbinary.animation.text.AdjustCustomTextAnimation')
CustomTextAnimation = java_lazy('org.allbinary.animation.text.CustomTextAnimation')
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
CustomTextAnimationFactory.__index = CustomTextAnimationFactory
CustomTextAnimationFactory.className = 'CustomTextAnimationFactory'
CustomTextAnimationFactory.javaClassName = 'org.allbinary.animation.text.CustomTextAnimationFactory'
CustomTextAnimationFactory.java_implements = ' AnimationInterfaceFactoryInterface '
CustomTextAnimationFactory.java_interfaces = ->
  return {AnimationInterfaceFactoryInterface}
CustomTextAnimationFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.animationBehaviorFactory_pCustomTextAnimationFactory == nil
    self.animationBehaviorFactory_pCustomTextAnimationFactory = nil
  self.basicColor = BasicColorFactory.getInstance().BLACK
  if self.text_pCustomTextAnimationFactory == nil
    self.text_pCustomTextAnimationFactory = nil
  if self.initScaleHeight_pCustomTextAnimationFactory == nil
    self.initScaleHeight_pCustomTextAnimationFactory = 0
  self.dx = 0
  self.dy = 0
  if self.font == nil
    self.font = nil
  if self.scaleProperties == nil
    self.scaleProperties = nil
  return
CustomTextAnimationFactory.createDXY = (text, fontSize, dx, dy, animationBehaviorFactory) ->
  customTextAnimationFactory = CustomTextAnimationFactory.new(text, fontSize, animationBehaviorFactory)
  customTextAnimationFactory.dx = dx
  customTextAnimationFactory.dy = dy
  return customTextAnimationFactory
CustomTextAnimationFactory._jinit = (self, text, fontSize, animationBehaviorFactory) ->
  CustomTextAnimationFactory._init_fields(self)
  self.scaleProperties = ScaleProperties.new()
  self.text_pCustomTextAnimationFactory = text
  self.scaleProperties.scaleHeight = (((fontSize - (java_idiv(fontSize, 4))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.initScaleHeight_pCustomTextAnimationFactory = self.scaleProperties.scaleHeight
  self.animationBehaviorFactory_pCustomTextAnimationFactory = animationBehaviorFactory
  self.font = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, self.initScaleHeight_pCustomTextAnimationFactory)
  return self
CustomTextAnimationFactory.new = (...) ->
  self = setmetatable({}, CustomTextAnimationFactory)
  CustomTextAnimationFactory._jinit(self, ...)
  return self
CustomTextAnimationFactory.getInstance = (instanceId) =>
  customTextAnimation = nil
  if (not rawequal(self.dx, 0)) or (not rawequal(self.dy, 0))
    customTextAnimation = AdjustCustomTextAnimation.new(self.text_pCustomTextAnimationFactory, self.scaleProperties.scaleHeight, self.dx, self.dy, self.animationBehaviorFactory_pCustomTextAnimationFactory\getOrCreateInstance())
  else
    customTextAnimation = CustomTextAnimation.new(self.text_pCustomTextAnimationFactory, self.scaleProperties.scaleHeight, self.animationBehaviorFactory_pCustomTextAnimationFactory\getOrCreateInstance())
  customTextAnimation\setBasicColorP(self.basicColor)
  return customTextAnimation
CustomTextAnimationFactory.setInitialScale = (scaleProperties) =>
  return
CustomTextAnimationFactory.getWidth = =>
  return self.font\stringWidth(self.text_pCustomTextAnimationFactory)
CustomTextAnimationFactory.getHeight = =>
  return self.font\getHeight()
return CustomTextAnimationFactory

