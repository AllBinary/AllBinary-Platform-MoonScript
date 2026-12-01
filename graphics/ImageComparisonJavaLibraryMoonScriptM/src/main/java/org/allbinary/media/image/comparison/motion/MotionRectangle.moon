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
-- package org.allbinary.media.image.comparison.motion
MotionRectangle = {}
package.loaded['org.allbinary.media.image.comparison.motion.MotionRectangle'] = MotionRectangle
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
Rectangle = java_lazy('java.awt.Rectangle')
Vector = java_lazy('java.util.Vector')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
Cloneable = {}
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
MotionRectangle.__index = MotionRectangle
MotionRectangle.className = 'MotionRectangle'
MotionRectangle.javaClassName = 'org.allbinary.media.image.comparison.motion.MotionRectangle'
MotionRectangle.java_implements = ' Cloneable '
MotionRectangle.java_interfaces = ->
  return {Cloneable}
MotionRectangle._init_fields = =>
  if self.rectangle == nil
    self.rectangle = nil
  if self.pixelDeltaVector == nil
    self.pixelDeltaVector = nil
  return
MotionRectangle._jinit = (self, rectangle) ->
  MotionRectangle._init_fields(self)
  self\setRectangle(rectangle)
  self\setPixelDeltaVector(BasicArrayListD.new())
  return self
MotionRectangle.new = (...) ->
  self = setmetatable({}, MotionRectangle)
  MotionRectangle._jinit(self, ...)
  return self
MotionRectangle.getRectangle = =>
  return self.rectangle
MotionRectangle.setRectangle = (rectangle) =>
  self.rectangle = rectangle
  return
MotionRectangle.getPixelDeltaVector = =>
  return self.pixelDeltaVector
MotionRectangle.setPixelDeltaVector = (pixelDeltaVector) =>
  self.pixelDeltaVector = pixelDeltaVector
  return
MotionRectangle.clone = =>
  motionRectangle = MotionRectangle.new(self\getRectangle()\clone())
  motionRectangle\setPixelDeltaVector(self\getPixelDeltaVector()\clone())
  return motionRectangle
return MotionRectangle

