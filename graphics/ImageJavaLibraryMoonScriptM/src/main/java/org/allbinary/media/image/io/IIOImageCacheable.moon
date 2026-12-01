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
-- package org.allbinary.media.image.io
IIOImageCacheable = {}
package.loaded['org.allbinary.media.image.io.IIOImageCacheable'] = IIOImageCacheable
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
IIOImage = java_lazy('javax.imageio.IIOImage')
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
IIOImageCacheable.__index = IIOImageCacheable
IIOImageCacheable.className = 'IIOImageCacheable'
IIOImageCacheable.javaClassName = 'org.allbinary.media.image.io.IIOImageCacheable'
IIOImageCacheable.java_implements = ' CacheableInterface '
IIOImageCacheable.java_interfaces = ->
  return {CacheableInterface}
IIOImageCacheable._init_fields = =>
  if self.key == nil
    self.key = nil
  if self.iioImage == nil
    self.iioImage = nil
  return
IIOImageCacheable._jinit = (self, key) ->
  IIOImageCacheable._init_fields(self)
  self.key = key
  return self
IIOImageCacheable.new = (...) ->
  self = setmetatable({}, IIOImageCacheable)
  IIOImageCacheable._jinit(self, ...)
  return self
IIOImageCacheable.getKey = =>
  return self.key
IIOImageCacheable.setBufferedImage = (bufferedImage) =>
  self\setIioImage(IIOImage.new(bufferedImage, nil, nil))
  return
IIOImageCacheable.getIioImage = =>
  return self.iioImage
IIOImageCacheable.setIioImage = (iioImage) =>
  self.iioImage = iioImage
  return
IIOImageCacheable.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append((getmetatable(self).javaClassName or getmetatable(self).className))
  stringBuffer\append(' Reusable IIOImage')
  return tostring(stringBuffer)
IIOImageCacheable.__tostring = (self) ->
  return self\toString()
return IIOImageCacheable

