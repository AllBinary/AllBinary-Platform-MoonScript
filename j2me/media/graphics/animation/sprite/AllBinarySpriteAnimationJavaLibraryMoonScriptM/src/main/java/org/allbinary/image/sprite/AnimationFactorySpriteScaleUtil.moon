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
-- package org.allbinary.image.sprite
AnimationFactorySpriteScaleUtil = {}
package.loaded['org.allbinary.image.sprite.AnimationFactorySpriteScaleUtil'] = AnimationFactorySpriteScaleUtil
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
SpriteFactory = java_lazy('org.allbinary.game.layer.SpriteFactory')
OpenGLUtil = java_lazy('org.allbinary.graphics.opengles.OpenGLUtil')
ImageCache = java_lazy('org.allbinary.image.ImageCache')
ImageCacheFactory = java_lazy('org.allbinary.image.ImageCacheFactory')
OpenGLESImageExclusionUtil = java_lazy('org.allbinary.image.opengles.OpenGLESImageExclusionUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
J2SEMath = java_lazy('org.allbinary.logic.math.J2SEMath')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
ImageScaleUtil = java_lazy('org.allbinary.media.image.ImageScaleUtil')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
AnimationFactorySpriteScaleUtil.__index = AnimationFactorySpriteScaleUtil
AnimationFactorySpriteScaleUtil.className = 'AnimationFactorySpriteScaleUtil'
AnimationFactorySpriteScaleUtil.javaClassName = 'org.allbinary.image.sprite.AnimationFactorySpriteScaleUtil'
AnimationFactorySpriteScaleUtil._init_fields = =>
  self.imageCache_pAnimationFactorySpriteScaleUtil = ImageCacheFactory.getInstance()
  self.imageScaleUtil_pAnimationFactorySpriteScaleUtil = ImageScaleUtil.getInstance()
  self.openGLUtil_pAnimationFactorySpriteScaleUtil = OpenGLUtil.getInstance()
  self.j2seMath_pAnimationFactorySpriteScaleUtil = J2SEMath.getInstance()
  self.openGLESImageExclusionUtil_pAnimationFactorySpriteScaleUtil = OpenGLESImageExclusionUtil.getInstance()
  return
AnimationFactorySpriteScaleUtil._jinit = (self) ->
  AnimationFactorySpriteScaleUtil._init_fields(self)
  return self
AnimationFactorySpriteScaleUtil.new = ->
  return AnimationFactorySpriteScaleUtil._jinit(setmetatable({}, AnimationFactorySpriteScaleUtil))
AnimationFactorySpriteScaleUtil.getInstance = ->
  return AnimationFactorySpriteScaleUtil.instance_f
AnimationFactorySpriteScaleUtil.createImage = (image, width, height, scaleWidth, scaleHeight) =>
  spriteFactory = SpriteFactory.getInstance()
  sprite = nil
  scaledImage = nil
  if (not rawequal(scaleWidth, 0)) and (not rawequal(scaleHeight, 0))
    scaleX = ((scaleWidth + 0.0)) / ((width + 0.0))
    scaleY = ((scaleHeight + 0.0)) / ((height + 0.0))
    if (rawequal(scaleX, 1.0) and rawequal(scaleY, 1.0)) or (rawequal(scaleX, 0.0) or rawequal(scaleY, 0.0))
      scaledImage = self.openGLUtil_pAnimationFactorySpriteScaleUtil\addImage(image)
      sprite = spriteFactory\createSprite(scaledImage, width, height)
    else
      if self.openGLESImageExclusionUtil_pAnimationFactorySpriteScaleUtil\isCustomScaling(image)
        width2 = self.j2seMath_pAnimationFactorySpriteScaleUtil\round(((scaleWidth) + 0.0) - 0.5)
        height2 = self.j2seMath_pAnimationFactorySpriteScaleUtil\round(((scaleHeight) + 0.0) - 0.5)
        multiplesOf16Width = java_idiv(width2, 16)
        by16Width = (((multiplesOf16Width * 16) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        scaleX = ((by16Width + 0.0)) / (width + 0.0)
        multiplesOf16Height = java_idiv(height2, 16)
        by16Height = (((multiplesOf16Height * 16) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        scaleY = ((by16Height + 0.0)) / (height + 0.0)
        if scaleWidth < width
          scaleX = scaleX * 2.35
        if scaleHeight < height
          scaleY = scaleY * 2.35
      scaledImage = self.imageScaleUtil_pAnimationFactorySpriteScaleUtil\createImage2(self.imageCache_pAnimationFactorySpriteScaleUtil, image, scaleX, 1.0, scaleY, 1.0, true)
      sprite = spriteFactory\createSprite(scaledImage, java_int(((width + 0.0) * scaleX)), java_int(((height + 0.0) * scaleY)))
  else
    scaledImage = self.openGLUtil_pAnimationFactorySpriteScaleUtil\addImage(image)
    sprite = spriteFactory\createSprite(scaledImage, width, height)
  return sprite
AnimationFactorySpriteScaleUtil.instance_f = AnimationFactorySpriteScaleUtil.new()
return AnimationFactorySpriteScaleUtil

