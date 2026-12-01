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
BufferedImageInfo = {}
package.loaded['org.allbinary.media.image.cache.BufferedImageInfo'] = BufferedImageInfo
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
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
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
BufferedImageInfo.__index = BufferedImageInfo
BufferedImageInfo.className = 'BufferedImageInfo'
BufferedImageInfo.javaClassName = 'org.allbinary.media.image.cache.BufferedImageInfo'
BufferedImageInfo._init_fields = =>
  if self.width == nil
    self.width = 0
  if self.height == nil
    self.height = 0
  if self.type == nil
    self.type = 0
  return
BufferedImageInfo._jinit = (self, width, height, type) ->
  BufferedImageInfo._init_fields(self)
  self.width = width
  self.height = height
  self.type = type
  return self
BufferedImageInfo.new = (...) ->
  self = setmetatable({}, BufferedImageInfo)
  BufferedImageInfo._jinit(self, ...)
  return self
BufferedImageInfo.getWidth = =>
  return self.width
BufferedImageInfo.setWidth = (width) =>
  self.width = width
  return
BufferedImageInfo.getHeight = =>
  return self.height
BufferedImageInfo.setHeight = (height) =>
  self.height = height
  return
BufferedImageInfo.getType = =>
  return self.type
BufferedImageInfo.setType = (type) =>
  self.type = type
  return
BufferedImageInfo.toString = =>
  commonLabels = CommonLabels.getInstance()
  stringBuffer = StringMaker.new()
  stringBuffer\append('BufferedImageInfo -')
  stringBuffer\append(commonLabels.WIDTH_LABEL)
  stringBuffer\appendint(self\getWidth())
  stringBuffer\append(commonLabels.HEIGHT_LABEL)
  stringBuffer\appendint(self\getHeight())
  stringBuffer\append(' Type: ')
  stringBuffer\appendint(self\getType())
  return tostring(stringBuffer)
BufferedImageInfo.__tostring = (self) ->
  return self\toString()
return BufferedImageInfo

