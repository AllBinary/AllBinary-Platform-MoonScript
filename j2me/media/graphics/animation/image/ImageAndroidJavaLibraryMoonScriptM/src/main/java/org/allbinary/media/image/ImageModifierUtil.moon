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
-- package org.allbinary.media.image
ImageModifierUtil = {}
package.loaded['org.allbinary.media.image.ImageModifierUtil'] = ImageModifierUtil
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
Paint = java_lazy('android.graphics.Paint')
PorterDuff = java_lazy('android.graphics.PorterDuff')
PorterDuffColorFilter = java_lazy('android.graphics.PorterDuffColorFilter')
Image = java_lazy('javax.microedition.lcdui.Image')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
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
ImageModifierUtil.__index = ImageModifierUtil
ImageModifierUtil.className = 'ImageModifierUtil'
ImageModifierUtil.javaClassName = 'org.allbinary.media.image.ImageModifierUtil'
ImageModifierUtil._init_fields = =>
  self.paint = Paint.new(Paint.ANTI_ALIAS_FLAG)
  return
ImageModifierUtil._jinit = (self) ->
  ImageModifierUtil._init_fields(self)
  return self
ImageModifierUtil.new = ->
  return ImageModifierUtil._jinit(setmetatable({}, ImageModifierUtil))
ImageModifierUtil.getInstanceOrCreate = ->
  return ImageModifierUtil.new()
ImageModifierUtil.setColor = (unusedOriginalImage, image, imageIndex, basicColor) =>
  self.paint\setColorFilter(PorterDuffColorFilter.new(require('allbinary_java').number_value(basicColor, 'intValue'), PorterDuff.Mode.SRC_IN))
  return
ImageModifierUtil.changeColor = (unusedOriginalImage, image, imageIndex, basicColor) =>
  self.paint\setColorFilter(PorterDuffColorFilter.new(require('allbinary_java').number_value(basicColor, 'intValue'), PorterDuff.Mode.SRC_IN))
  return
ImageModifierUtil.setAlpha = (originalImage, image, imageIndex, alphaInt) =>
  if not rawequal(alphaInt, self.paint\getAlpha())
    self.paint\setAlpha(alphaInt)
  return
ImageModifierUtil.getImageArray = (originalImageArray) =>
  return originalImageArray
ImageModifierUtil.handleImage = (imageArray, index, image) =>
  return
ImageModifierUtil.reset = =>
  return
return ImageModifierUtil

