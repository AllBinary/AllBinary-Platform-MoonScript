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
MotionRectanglesResultsFrameCacheable = {}
package.loaded['org.allbinary.media.image.comparison.motion.MotionRectanglesResultsFrameCacheable'] = MotionRectanglesResultsFrameCacheable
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
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CacheableInterface = java_lazy('org.allbinary.logic.util.cache.CacheableInterface')
MotionRectangles = java_lazy('org.allbinary.media.image.comparison.motion.MotionRectangles')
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
MotionRectanglesResultsFrameCacheable.__index = MotionRectanglesResultsFrameCacheable
MotionRectanglesResultsFrameCacheable.className = 'MotionRectanglesResultsFrameCacheable'
MotionRectanglesResultsFrameCacheable.javaClassName = 'org.allbinary.media.image.comparison.motion.MotionRectanglesResultsFrameCacheable'
MotionRectanglesResultsFrameCacheable.java_implements = ' CacheableInterface '
MotionRectanglesResultsFrameCacheable.java_interfaces = ->
  return {CacheableInterface}
MotionRectanglesResultsFrameCacheable._init_fields = =>
  if self.motionRectangles == nil
    self.motionRectangles = nil
  if self.frame == nil
    self.frame = nil
  return
MotionRectanglesResultsFrameCacheable._jinit = (self, motionRectangles, frame) ->
  MotionRectanglesResultsFrameCacheable._init_fields(self)
  self.frame = frame
  self\setMotionRectangles(motionRectangles)
  return self
MotionRectanglesResultsFrameCacheable.new = (...) ->
  self = setmetatable({}, MotionRectanglesResultsFrameCacheable)
  MotionRectanglesResultsFrameCacheable._jinit(self, ...)
  return self
MotionRectanglesResultsFrameCacheable.getKey = =>
  return self.frame
MotionRectanglesResultsFrameCacheable.getMotionRectangles = =>
  return self.motionRectangles
MotionRectanglesResultsFrameCacheable.setMotionRectangles = (motionRectangles) =>
  self.motionRectangles = motionRectangles
  return
MotionRectanglesResultsFrameCacheable.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append((getmetatable(self).javaClassName or getmetatable(self).className))
  stringBuffer\append(' Frame: ')
  stringBuffer\append(tostring(self\getKey()))
  return tostring(stringBuffer)
MotionRectanglesResultsFrameCacheable.__tostring = (self) ->
  return self\toString()
return MotionRectanglesResultsFrameCacheable

