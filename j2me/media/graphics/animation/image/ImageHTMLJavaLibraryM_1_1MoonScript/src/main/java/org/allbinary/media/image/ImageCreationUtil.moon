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
-- package org.allbinary.media.image
ImageCreationUtil = {}
package.loaded['org.allbinary.media.image.ImageCreationUtil'] = ImageCreationUtil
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
ImageCreationUtil.__index = ImageCreationUtil
ImageCreationUtil.className = 'ImageCreationUtil'
ImageCreationUtil.javaClassName = 'org.allbinary.media.image.ImageCreationUtil'
ImageCreationUtil.getInstance = ->
  return ImageCreationUtil.instance_f
ImageCreationUtil._jinit = (self) ->
  return self
ImageCreationUtil.new = (...) ->
  self = setmetatable({}, ImageCreationUtil)
  ImageCreationUtil._jinit(self, ...)
  return self
ImageCreationUtil.createImageWH = (width, height) =>
  image = GameFeatureImageCacheFactory.getInstance()\get((getmetatable(self).javaClassName or getmetatable(self).className), width, height)
  return image
ImageCreationUtil.createImage = (width, height, maxScaleX, maxScaleY) =>
  image = GameFeatureImageCacheFactory.getInstance()\get((getmetatable(self).javaClassName or getmetatable(self).className), java_int(((width + 0.0) * maxScaleX)) + 1, java_int(((height + 0.0) * maxScaleY)) + 1)
  return image
ImageCreationUtil.instance_f = ImageCreationUtil.new()
return ImageCreationUtil

