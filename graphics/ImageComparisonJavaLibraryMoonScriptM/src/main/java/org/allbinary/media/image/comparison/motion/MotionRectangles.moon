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
MotionRectangles = {}
package.loaded['org.allbinary.media.image.comparison.motion.MotionRectangles'] = MotionRectangles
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
ImageComparisonResult = java_lazy('org.allbinary.media.image.comparison.ImageComparisonResult')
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
MotionRectangles.__index = MotionRectangles
MotionRectangles.className = 'MotionRectangles'
MotionRectangles.javaClassName = 'org.allbinary.media.image.comparison.motion.MotionRectangles'
MotionRectangles._init_fields = =>
  if self.name_f == nil
    self.name_f = nil
  if self.rectangleVector == nil
    self.rectangleVector = nil
  if self.imageComparisonResult == nil
    self.imageComparisonResult = nil
  self.MAX_PIXEL_DISTANCE_THRESHOLD = 2
  return
MotionRectangles._jinit = (self, name, imageComparisonResult) ->
  MotionRectangles._init_fields(self)
  self.name_f = name
  self\setImageComparisonResult(imageComparisonResult)
  self\setVector(BasicArrayListD.new())
  return self
MotionRectangles.new = (...) ->
  self = setmetatable({}, MotionRectangles)
  MotionRectangles._jinit(self, ...)
  return self
MotionRectangles.getVector = =>
  return self.rectangleVector
MotionRectangles.setVector = (rectangleVector) =>
  self.rectangleVector = rectangleVector
  return
MotionRectangles.getName = =>
  return self.name_f
MotionRectangles.getImageComparisonResult = =>
  return self.imageComparisonResult
MotionRectangles.setImageComparisonResult = (imageComparisonResult) =>
  self.imageComparisonResult = imageComparisonResult
  return
return MotionRectangles

