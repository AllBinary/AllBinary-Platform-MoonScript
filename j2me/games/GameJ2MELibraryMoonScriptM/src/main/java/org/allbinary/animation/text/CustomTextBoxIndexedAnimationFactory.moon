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
CustomTextBoxIndexedAnimationFactory = {}
package.loaded['org.allbinary.animation.text.CustomTextBoxIndexedAnimationFactory'] = CustomTextBoxIndexedAnimationFactory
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
TextField = java_lazy('javax.microedition.lcdui.TextField')
CustomTextBox = java_lazy('org.allbinary.graphics.form.item.CustomTextBox')
Animation = java_lazy('org.allbinary.animation.Animation')
AnimationInterfaceFactoryInterface = java_lazy('org.allbinary.animation.AnimationInterfaceFactoryInterface')
ABToGBUtil = java_lazy('org.allbinary.game.canvas.ABToGBUtil')
AllBinaryGameCanvas = java_lazy('org.allbinary.game.displayable.canvas.AllBinaryGameCanvas')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
ScaleProperties = java_lazy('org.allbinary.media.ScaleProperties')
CustomTextBox2 = java_lazy('org.allbinary.animation.text.CustomTextBox2')
CustomTextBoxIndexedAnimation = java_lazy('org.allbinary.animation.text.CustomTextBoxIndexedAnimation')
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
CustomTextBoxIndexedAnimationFactory.__index = CustomTextBoxIndexedAnimationFactory
CustomTextBoxIndexedAnimationFactory.className = 'CustomTextBoxIndexedAnimationFactory'
CustomTextBoxIndexedAnimationFactory.javaClassName = 'org.allbinary.animation.text.CustomTextBoxIndexedAnimationFactory'
CustomTextBoxIndexedAnimationFactory.java_implements = ' AnimationInterfaceFactoryInterface '
CustomTextBoxIndexedAnimationFactory.java_interfaces = ->
  return {AnimationInterfaceFactoryInterface}
CustomTextBoxIndexedAnimationFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.scaleProperties == nil
    self.scaleProperties = nil
  if self.maxLength_pCustomTextBoxIndexedAnimationFactory == nil
    self.maxLength_pCustomTextBoxIndexedAnimationFactory = 0
  return
CustomTextBoxIndexedAnimationFactory._jinit = (self, fontSize, maxLength) ->
  CustomTextBoxIndexedAnimationFactory._init_fields(self)
  self.scaleProperties = ScaleProperties.new()
  self.scaleProperties.scaleHeight = fontSize
  self.maxLength_pCustomTextBoxIndexedAnimationFactory = maxLength
  return self
CustomTextBoxIndexedAnimationFactory.new = (...) ->
  self = setmetatable({}, CustomTextBoxIndexedAnimationFactory)
  CustomTextBoxIndexedAnimationFactory._jinit(self, ...)
  return self
CustomTextBoxIndexedAnimationFactory.getInstance = (instanceId) =>
  abToGBUtil = ABToGBUtil.getInstance()
  abCanvas = abToGBUtil.abCanvas
  font = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, self.scaleProperties.scaleHeight)
  customTextBox = CustomTextBox2.new(abCanvas\getCustomCommandListener(), StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, self.maxLength_pCustomTextBoxIndexedAnimationFactory, TextField.ANY, font, abCanvas\getLayerManager()\getBackgroundBasicColor(), abCanvas\getLayerManager()\getForegroundBasicColor())
  return CustomTextBoxIndexedAnimation.new(customTextBox)
CustomTextBoxIndexedAnimationFactory.setInitialScale = (scaleProperties) =>
  fontSize = self.scaleProperties.scaleHeight
  self.scaleProperties = scaleProperties
  if self.scaleProperties.scaleHeight < 6
    self.scaleProperties.scaleHeight = fontSize
  return
return CustomTextBoxIndexedAnimationFactory

