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
CustomTextAnimationFactory.__index = CustomTextAnimationFactory
CustomTextAnimationFactory.className = 'CustomTextAnimationFactory'
CustomTextAnimationFactory.javaClassName = 'org.allbinary.animation.text.CustomTextAnimationFactory'
CustomTextAnimationFactory.java_implements = ' AnimationInterfaceFactoryInterface '
CustomTextAnimationFactory.java_interfaces = ->
  return {AnimationInterfaceFactoryInterface}
CustomTextAnimationFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.animationBehaviorFactory == nil
    self.animationBehaviorFactory = nil
  self.basicColor = BasicColorFactory.getInstance().BLACK
  if self.text == nil
    self.text = nil
  if self.initScaleHeight == nil
    self.initScaleHeight = 0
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
  self.text = text
  self.scaleProperties.scaleHeight = fontSize - (java_idiv(fontSize, 4))
  self.initScaleHeight = self.scaleProperties.scaleHeight
  self.animationBehaviorFactory = animationBehaviorFactory
  self.font = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, self.initScaleHeight)
  return self
CustomTextAnimationFactory.new = (...) ->
  self = setmetatable({}, CustomTextAnimationFactory)
  CustomTextAnimationFactory._jinit(self, ...)
  return self
CustomTextAnimationFactory.getInstance = (instanceId) =>
  customTextAnimation = nil
  if (not rawequal(self.dx, 0)) or (not rawequal(self.dy, 0))
    customTextAnimation = AdjustCustomTextAnimation.new(self.text, self.scaleProperties.scaleHeight, self.dx, self.dy, self.animationBehaviorFactory\getOrCreateInstance())
  else
    customTextAnimation = CustomTextAnimation.new(self.text, self.scaleProperties.scaleHeight, self.animationBehaviorFactory\getOrCreateInstance())
  customTextAnimation\setBasicColorP(self.basicColor)
  return customTextAnimation
CustomTextAnimationFactory.setInitialScale = (scaleProperties) =>
  return
CustomTextAnimationFactory.getWidth = =>
  return self.font\stringWidth(self.text)
CustomTextAnimationFactory.getHeight = =>
  return self.font\getHeight()
return CustomTextAnimationFactory

