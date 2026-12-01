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
-- package org.allbinary.input.automation.module
MotionRectangleConstraints = {}
package.loaded['org.allbinary.input.automation.module.MotionRectangleConstraints'] = MotionRectangleConstraints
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
Dimension = java_lazy('java.awt.Dimension')
Rectangle = java_lazy('java.awt.Rectangle')
BufferedImage = java_lazy('java.awt.image.BufferedImage')
MotionRectangleConstraintsInterface = java_lazy('org.allbinary.media.image.comparison.motion.MotionRectangleConstraintsInterface')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
MotionRectangleConstraints.__index = MotionRectangleConstraints
MotionRectangleConstraints.className = 'MotionRectangleConstraints'
MotionRectangleConstraints.javaClassName = 'org.allbinary.input.automation.module.MotionRectangleConstraints'
MotionRectangleConstraints.java_implements = ' MotionRectangleConstraintsInterface '
MotionRectangleConstraints.java_interfaces = ->
  return {MotionRectangleConstraintsInterface}
MotionRectangleConstraints._init_fields = =>
  if self.minDimension == nil
    self.minDimension = nil
  if self.maxDimension == nil
    self.maxDimension = nil
  if self.maxMotionRectangles == nil
    self.maxMotionRectangles = 0
  if self.minArea == nil
    self.minArea = 0
  return
MotionRectangleConstraints._jinit = (self) ->
  MotionRectangleConstraints._init_fields(self)
  return self
MotionRectangleConstraints.new = (...) ->
  self = setmetatable({}, MotionRectangleConstraints)
  MotionRectangleConstraints._jinit(self, ...)
  return self
MotionRectangleConstraints.getMinDimension = =>
  return self.minDimension
MotionRectangleConstraints.getMaxDimension = =>
  return self.maxDimension
MotionRectangleConstraints.isTooSmall = (rectangle) =>
  if rectangle.width < self\getMinDimension().width or rectangle.height < self\getMinDimension().height
    return true
  else
    return false
  return
MotionRectangleConstraints.isAreaTooSmall = (rectangle) =>
  if rectangle.width * rectangle.height < self\getMinArea()
    return true
  else
    return false
  return
MotionRectangleConstraints.isTooBig = (rectangle) =>
  if rectangle.width > self\getMaxDimension().width or rectangle.height > self\getMaxDimension().height
    return true
  else
    return false
  return
MotionRectangleConstraints.isValid = (frame, bufferedImage, rectangle) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
MotionRectangleConstraints.setMinDimension = (minDimension) =>
  self.minDimension = minDimension
  return
MotionRectangleConstraints.setMaxDimension = (maxDimension) =>
  self.maxDimension = maxDimension
  return
MotionRectangleConstraints.getMaxMotionRectangles = =>
  return self.maxMotionRectangles
MotionRectangleConstraints.setMaxMotionRectangles = (maxMotionRectangles) =>
  self.maxMotionRectangles = maxMotionRectangles
  return
MotionRectangleConstraints.getMinArea = =>
  return self.minArea
MotionRectangleConstraints.setMinArea = (minArea) =>
  self.minArea = minArea
  return
return MotionRectangleConstraints

