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
-- package org.allbinary.media.image.cache
BufferedImageFrameCacheable = {}
package.loaded['org.allbinary.media.image.cache.BufferedImageFrameCacheable'] = BufferedImageFrameCacheable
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
BufferedImage = java_lazy('java.awt.image.BufferedImage')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CacheableInterface = java_lazy('org.allbinary.logic.util.cache.CacheableInterface')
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
BufferedImageFrameCacheable.__index = BufferedImageFrameCacheable
BufferedImageFrameCacheable.className = 'BufferedImageFrameCacheable'
BufferedImageFrameCacheable.javaClassName = 'org.allbinary.media.image.cache.BufferedImageFrameCacheable'
BufferedImageFrameCacheable.java_implements = ' CacheableInterface '
BufferedImageFrameCacheable.java_interfaces = ->
  return {CacheableInterface}
BufferedImageFrameCacheable._init_fields = =>
  if self.frame == nil
    self.frame = nil
  if self.bufferedImage == nil
    self.bufferedImage = nil
  return
BufferedImageFrameCacheable._jinit = (self, bufferedImage, frame) ->
  BufferedImageFrameCacheable._init_fields(self)
  self.frame = frame
  self\setBufferedImage(bufferedImage)
  return self
BufferedImageFrameCacheable.new = (...) ->
  self = setmetatable({}, BufferedImageFrameCacheable)
  BufferedImageFrameCacheable._jinit(self, ...)
  return self
BufferedImageFrameCacheable.getKey = =>
  return self.frame
BufferedImageFrameCacheable.getBufferedImage = =>
  return self.bufferedImage
BufferedImageFrameCacheable.setBufferedImage = (bufferedImage) =>
  self.bufferedImage = bufferedImage
  return
BufferedImageFrameCacheable.getFrame = =>
  return self.frame
BufferedImageFrameCacheable.setFrame = (frame) =>
  self.frame = frame
  return
BufferedImageFrameCacheable.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append((getmetatable(self).javaClassName or getmetatable(self).className))
  stringBuffer\append(' Frame: ')
  stringBuffer\appendlong(self\getFrame())
  return tostring(stringBuffer)
BufferedImageFrameCacheable.__tostring = (self) ->
  return self\toString()
return BufferedImageFrameCacheable

