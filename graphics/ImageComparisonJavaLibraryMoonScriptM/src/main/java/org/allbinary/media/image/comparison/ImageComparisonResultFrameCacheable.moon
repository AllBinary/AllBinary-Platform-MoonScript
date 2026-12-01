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
-- package org.allbinary.media.image.comparison
ImageComparisonResultFrameCacheable = {}
package.loaded['org.allbinary.media.image.comparison.ImageComparisonResultFrameCacheable'] = ImageComparisonResultFrameCacheable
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
ImageComparisonResultFrameCacheable.__index = ImageComparisonResultFrameCacheable
ImageComparisonResultFrameCacheable.className = 'ImageComparisonResultFrameCacheable'
ImageComparisonResultFrameCacheable.javaClassName = 'org.allbinary.media.image.comparison.ImageComparisonResultFrameCacheable'
ImageComparisonResultFrameCacheable.java_implements = ' CacheableInterface '
ImageComparisonResultFrameCacheable.java_interfaces = ->
  return {CacheableInterface}
ImageComparisonResultFrameCacheable._init_fields = =>
  if self.frame == nil
    self.frame = nil
  if self.imageComparisonResult == nil
    self.imageComparisonResult = nil
  return
ImageComparisonResultFrameCacheable._jinit = (self, imageComparisonResult, frame) ->
  ImageComparisonResultFrameCacheable._init_fields(self)
  self\setImageComparisonResult(imageComparisonResult)
  self.frame = frame
  return self
ImageComparisonResultFrameCacheable.new = (...) ->
  self = setmetatable({}, ImageComparisonResultFrameCacheable)
  ImageComparisonResultFrameCacheable._jinit(self, ...)
  return self
ImageComparisonResultFrameCacheable.getKey = =>
  return self.frame
ImageComparisonResultFrameCacheable.getFrame = =>
  return self.frame
ImageComparisonResultFrameCacheable.setFrame = (frame) =>
  self.frame = frame
  return
ImageComparisonResultFrameCacheable.getImageComparisonResult = =>
  return self.imageComparisonResult
ImageComparisonResultFrameCacheable.setImageComparisonResult = (imageComparisonResult) =>
  self.imageComparisonResult = imageComparisonResult
  return
ImageComparisonResultFrameCacheable.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append((getmetatable(self).javaClassName or getmetatable(self).className))
  stringBuffer\append(' Frame: ')
  stringBuffer\appendlong(self\getFrame())
  return tostring(stringBuffer)
ImageComparisonResultFrameCacheable.__tostring = (self) ->
  return self\toString()
return ImageComparisonResultFrameCacheable

