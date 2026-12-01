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
ImageComparatorConstraints = {}
package.loaded['org.allbinary.input.automation.module.ImageComparatorConstraints'] = ImageComparatorConstraints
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
Color = java_lazy('java.awt.Color')
Rectangle = java_lazy('java.awt.Rectangle')
BufferedImage = java_lazy('java.awt.image.BufferedImage')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
RectangleCollisionUtil = java_lazy('org.allbinary.collision.RectangleCollisionUtil')
GPoint = java_lazy('org.allbinary.graphics.GPoint')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
ImageComparatorConstraintsInterface = java_lazy('org.allbinary.media.image.comparison.ImageComparatorConstraintsInterface')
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
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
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
ImageComparatorConstraints.__index = ImageComparatorConstraints
ImageComparatorConstraints.className = 'ImageComparatorConstraints'
ImageComparatorConstraints.javaClassName = 'org.allbinary.input.automation.module.ImageComparatorConstraints'
ImageComparatorConstraints.java_implements = ' ImageComparatorConstraintsInterface '
ImageComparatorConstraints.java_interfaces = ->
  return {ImageComparatorConstraintsInterface}
ImageComparatorConstraints._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.avoidVector == nil
    self.avoidVector = nil
  if self.maxNonMatchingPixelDeltas == nil
    self.maxNonMatchingPixelDeltas = 0
  if self.doImageComparisonEveryNthFrame == nil
    self.doImageComparisonEveryNthFrame = 0
  return
ImageComparatorConstraints._jinit = (self, doImageComparisonEveryNthFrame) ->
  ImageComparatorConstraints._init_fields(self)
  self.doImageComparisonEveryNthFrame = doImageComparisonEveryNthFrame
  self\setAvoidVector(BasicArrayListD.new())
  return self
ImageComparatorConstraints.new = (...) ->
  self = setmetatable({}, ImageComparatorConstraints)
  ImageComparatorConstraints._jinit(self, ...)
  return self
ImageComparatorConstraints.getAvoidVector = =>
  return self.avoidVector
ImageComparatorConstraints.isColorAllowed = (frame, point, color) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
ImageComparatorConstraints.isCollisionWithAvoidRectangles_j1_1 = (rectangle) =>
  isCollsionWithAvoidRectangles = false
  avoidVector = self\getAvoidVector()
  size = avoidVector\size()
  for index = 0, size - 1
    avoidRectangle = avoidVector\get(index)
    if RectangleCollisionUtil.isCollision(avoidRectangle, rectangle)
      isCollsionWithAvoidRectangles = true
  return isCollsionWithAvoidRectangles
ImageComparatorConstraints.isCollisionWithAvoidRectangles_j1_2 = (point) =>
  isCollsionWithAvoidRectangles = false
  avoidVector = self\getAvoidVector()
  size = avoidVector\size()
  for index = 0, size - 1
    avoidRectangle = avoidVector\get(index)
    if RectangleCollisionUtil.isCollision(avoidRectangle, point)
      isCollsionWithAvoidRectangles = true
      break
  return isCollsionWithAvoidRectangles
ImageComparatorConstraints.isCollisionWithAvoidRectangles = (...) =>
  count = select('#', ...)
  if count == 1
    return self\isCollisionWithAvoidRectangles_j1(...)
  error('No method isCollisionWithAvoidRectangles takes ' .. count .. ' arguments')
  return
ImageComparatorConstraints.isCollisionWithAvoidRectangles__jdispatcher = ImageComparatorConstraints.isCollisionWithAvoidRectangles
ImageComparatorConstraints.isCollisionWithAvoidRectangles_j1 = (...) =>
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'Rectangle'))
    return ImageComparatorConstraints.isCollisionWithAvoidRectangles_j1_1(self, ...)
  return ImageComparatorConstraints.isCollisionWithAvoidRectangles_j1_2(self, ...)
ImageComparatorConstraints.setAvoidVector = (avoidVector) =>
  self.avoidVector = avoidVector
  return
ImageComparatorConstraints.getMaxNonMatchingPixelDeltas = =>
  return self.maxNonMatchingPixelDeltas
ImageComparatorConstraints.setMaxNonMatchingPixelDeltas = (maxNonMatchingPixelDeltas) =>
  self.maxNonMatchingPixelDeltas = maxNonMatchingPixelDeltas
  return
ImageComparatorConstraints.isFrameAllowed = (frame) =>
  remainder = (math.fmod((frame + 1), self.doImageComparisonEveryNthFrame))
  self.logUtil\putF(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(' Frame: ') .. require('allbinary_java').to_string(frame)) .. require('allbinary_java').to_string(' remainder: ')) .. require('allbinary_java').to_string(remainder)) .. require('allbinary_java').to_string(' this.doImageComparisonEveryNthFrame: ')) .. require('allbinary_java').to_string(self.doImageComparisonEveryNthFrame), self, 'isCollisionWithAvoidRectangles')
  if rawequal(remainder, 0)
    return true
  else
    return false
  return
ImageComparatorConstraints.isImageValid = (bufferedImage) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
ImageComparatorConstraints.log = =>
  avoidVector = self\getAvoidVector()
  size = avoidVector\size()
  for index = 0, size - 1
    avoidRectangle = avoidVector\get(index)
    self.logUtil\putF(require('allbinary_java').to_string('Avoid Rectangle: ') .. require('allbinary_java').to_string(avoidRectangle), self, 'log')
  return
return ImageComparatorConstraints

