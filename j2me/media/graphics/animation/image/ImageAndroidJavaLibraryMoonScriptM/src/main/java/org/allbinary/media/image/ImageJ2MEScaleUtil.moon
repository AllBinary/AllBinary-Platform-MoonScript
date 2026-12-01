-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2023 AllBinary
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
ImageJ2MEScaleUtil = {}
package.loaded['org.allbinary.media.image.ImageJ2MEScaleUtil'] = ImageJ2MEScaleUtil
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
GameFeatureImageCacheFactory = java_lazy('org.allbinary.image.GameFeatureImageCacheFactory')
ImageScaleUtil = java_lazy('org.allbinary.media.image.ImageScaleUtil')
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
ImageJ2MEScaleUtil.__index = ImageJ2MEScaleUtil
ImageJ2MEScaleUtil.className = 'ImageJ2MEScaleUtil'
ImageJ2MEScaleUtil.javaClassName = 'org.allbinary.media.image.ImageJ2MEScaleUtil'
ImageJ2MEScaleUtil.getInstance = ->
  return ImageJ2MEScaleUtil.instance_f
ImageJ2MEScaleUtil._jinit = (self) ->
  return self
ImageJ2MEScaleUtil.new = (...) ->
  self = setmetatable({}, ImageJ2MEScaleUtil)
  ImageJ2MEScaleUtil._jinit(self, ...)
  return self
ImageJ2MEScaleUtil.scaleArray = (images, width, height) =>
  for index = 0, (images.n or (#images)) - 1
    image = images[index + 1]
    images[index + 1] = ImageScaleUtil.getInstance()\createImage2(GameFeatureImageCacheFactory.getInstance(), image, (width + 0.0) / 2.0, (image\getWidth() + 0.0), (height + 0.0), (image\getHeight() + 0.0), false)
  return images
ImageJ2MEScaleUtil.scale = (image, width, height) =>
  return ImageScaleUtil.getInstance()\createImage2(GameFeatureImageCacheFactory.getInstance(), image, (width + 0.0), (image\getWidth() + 0.0), (height + 0.0), (image\getHeight() + 0.0), false)
ImageJ2MEScaleUtil.instance_f = ImageJ2MEScaleUtil.new()
return ImageJ2MEScaleUtil

