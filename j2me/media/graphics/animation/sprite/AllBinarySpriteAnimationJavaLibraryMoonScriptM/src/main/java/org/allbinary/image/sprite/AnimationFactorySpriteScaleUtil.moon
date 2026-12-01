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
AnimationFactorySpriteScaleUtil.__index = AnimationFactorySpriteScaleUtil
AnimationFactorySpriteScaleUtil.className = 'AnimationFactorySpriteScaleUtil'
AnimationFactorySpriteScaleUtil.javaClassName = 'org.allbinary.image.sprite.AnimationFactorySpriteScaleUtil'
AnimationFactorySpriteScaleUtil._init_fields = =>
  self.imageCache = ImageCacheFactory.getInstance()
  self.imageScaleUtil = ImageScaleUtil.getInstance()
  self.openGLUtil = OpenGLUtil.getInstance()
  self.j2seMath = J2SEMath.getInstance()
  self.openGLESImageExclusionUtil = OpenGLESImageExclusionUtil.getInstance()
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
      scaledImage = self.openGLUtil\addImage(image)
      sprite = spriteFactory\createSprite(scaledImage, width, height)
    else
      if self.openGLESImageExclusionUtil\isCustomScaling(image)
        width2 = self.j2seMath\round(((scaleWidth) + 0.0) - 0.5)
        height2 = self.j2seMath\round(((scaleHeight) + 0.0) - 0.5)
        multiplesOf16Width = java_idiv(width2, 16)
        by16Width = multiplesOf16Width * 16
        scaleX = ((by16Width + 0.0)) / (width + 0.0)
        multiplesOf16Height = java_idiv(height2, 16)
        by16Height = multiplesOf16Height * 16
        scaleY = ((by16Height + 0.0)) / (height + 0.0)
        if scaleWidth < width
          scaleX = scaleX * 2.35
        if scaleHeight < height
          scaleY = scaleY * 2.35
      scaledImage = self.imageScaleUtil\createImage2(self.imageCache, image, scaleX, 1.0, scaleY, 1.0, true)
      sprite = spriteFactory\createSprite(scaledImage, java_int(((width + 0.0) * scaleX)), java_int(((height + 0.0) * scaleY)))
  else
    scaledImage = self.openGLUtil\addImage(image)
    sprite = spriteFactory\createSprite(scaledImage, width, height)
  return sprite
AnimationFactorySpriteScaleUtil.instance_f = AnimationFactorySpriteScaleUtil.new()
return AnimationFactorySpriteScaleUtil

