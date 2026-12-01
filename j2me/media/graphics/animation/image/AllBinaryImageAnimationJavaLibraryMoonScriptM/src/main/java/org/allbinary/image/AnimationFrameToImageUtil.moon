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
-- package org.allbinary.image
AnimationFrameToImageUtil = {}
package.loaded['org.allbinary.image.AnimationFrameToImageUtil'] = AnimationFrameToImageUtil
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
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
Image = java_lazy('javax.microedition.lcdui.Image')
Animation = java_lazy('org.allbinary.animation.Animation')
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
AnimationFrameToImageUtil.__index = AnimationFrameToImageUtil
AnimationFrameToImageUtil.className = 'AnimationFrameToImageUtil'
AnimationFrameToImageUtil.javaClassName = 'org.allbinary.image.AnimationFrameToImageUtil'
AnimationFrameToImageUtil._jinit = (self) ->
  return self
AnimationFrameToImageUtil.new = ->
  return AnimationFrameToImageUtil._jinit(setmetatable({}, AnimationFrameToImageUtil))
AnimationFrameToImageUtil.getInstance = ->
  return AnimationFrameToImageUtil.instance_f
AnimationFrameToImageUtil.getInstanceTranslate = (width, height, animationInterface) =>
  image = GameFeatureImageCacheFactory.getInstance()\get((getmetatable(AnimationFrameToImageUtil.instance_f).javaClassName or getmetatable(AnimationFrameToImageUtil.instance_f).className), ((((width * 3)) // (1 << (1)))), ((((height * 3)) // (1 << (1)))))
  graphics = image\getGraphics()
  tranlateX = (((width) // (1 << (2))))
  tranlateY = (((height) // (1 << (2))))
  graphics\translate(tranlateX, tranlateY)
  animationInterface\paintXY(graphics, 0, 0)
  graphics\translate(-tranlateX, -tranlateY)
  return image
AnimationFrameToImageUtil.getInstanceWH = (width, height, animationInterface) =>
  image = GameFeatureImageCacheFactory.getInstance()\get((getmetatable(AnimationFrameToImageUtil.instance_f).javaClassName or getmetatable(AnimationFrameToImageUtil.instance_f).className), width, height)
  graphics = image\getGraphics()
  animationInterface\paintXY(graphics, 0, 0)
  return image
AnimationFrameToImageUtil.instance_f = AnimationFrameToImageUtil.new()
return AnimationFrameToImageUtil

