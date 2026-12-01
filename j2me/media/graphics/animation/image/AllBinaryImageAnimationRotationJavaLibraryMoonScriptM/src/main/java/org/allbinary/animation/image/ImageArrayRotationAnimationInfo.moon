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
-- package org.allbinary.animation.image
ImageArrayRotationAnimationInfo = {}
package.loaded['org.allbinary.animation.image.ImageArrayRotationAnimationInfo'] = ImageArrayRotationAnimationInfo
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
AngleInfo = java_lazy('org.allbinary.math.AngleInfo')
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
ImageArrayRotationAnimationInfo.__index = ImageArrayRotationAnimationInfo
ImageArrayRotationAnimationInfo.className = 'ImageArrayRotationAnimationInfo'
ImageArrayRotationAnimationInfo.javaClassName = 'org.allbinary.animation.image.ImageArrayRotationAnimationInfo'
ImageArrayRotationAnimationInfo._init_fields = =>
  if self.imageArray == nil
    self.imageArray = nil
  if self.angleIncrement == nil
    self.angleIncrement = 0
  if self.totalAngle == nil
    self.totalAngle = 0
  if self.dx == nil
    self.dx = 0
  if self.dy == nil
    self.dy = 0
  return
ImageArrayRotationAnimationInfo._jinit = (self, imageArray, angleIncrement, totalAngle, dx, dy) ->
  ImageArrayRotationAnimationInfo._init_fields(self)
  self.imageArray = imageArray
  self.angleIncrement = angleIncrement
  self.totalAngle = totalAngle
  self.dx = dx
  self.dy = dy
  return self
ImageArrayRotationAnimationInfo.new = (...) ->
  self = setmetatable({}, ImageArrayRotationAnimationInfo)
  ImageArrayRotationAnimationInfo._jinit(self, ...)
  return self
ImageArrayRotationAnimationInfo.setImageArray = (imageArray) =>
  self.imageArray = imageArray
  return
ImageArrayRotationAnimationInfo.getImageArray = =>
  return self.imageArray
ImageArrayRotationAnimationInfo.getAngleInfoP = =>
  return AngleInfo.getInstance(self.angleIncrement)
ImageArrayRotationAnimationInfo.setTotalAngle = (totalAngle) =>
  self.totalAngle = totalAngle
  return
ImageArrayRotationAnimationInfo.getTotalAngle = =>
  return self.totalAngle
ImageArrayRotationAnimationInfo.setDx = (dx) =>
  self.dx = dx
  return
ImageArrayRotationAnimationInfo.getDx = =>
  return self.dx
ImageArrayRotationAnimationInfo.setDy = (dy) =>
  self.dy = dy
  return
ImageArrayRotationAnimationInfo.getDy = =>
  return self.dy
return ImageArrayRotationAnimationInfo

