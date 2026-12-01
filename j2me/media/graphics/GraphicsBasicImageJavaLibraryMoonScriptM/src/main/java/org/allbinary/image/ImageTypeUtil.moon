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
-- package org.allbinary.image
ImageTypeUtil = {}
package.loaded['org.allbinary.image.ImageTypeUtil'] = ImageTypeUtil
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
ImageTypeUtil.__index = ImageTypeUtil
ImageTypeUtil.className = 'ImageTypeUtil'
ImageTypeUtil.javaClassName = 'org.allbinary.image.ImageTypeUtil'
ImageTypeUtil._init_fields = =>
  self.PNG = 'png'
  self.JPG = 'jpg'
  self.GIF = 'gif'
  self.list = BasicArrayListD.new()
  return
ImageTypeUtil._jinit = (self) ->
  ImageTypeUtil._init_fields(self)
  self.list\add(self.JPG)
  self.list\add(self.GIF)
  self.list\add(self.PNG)
  return self
ImageTypeUtil.new = (...) ->
  self = setmetatable({}, ImageTypeUtil)
  ImageTypeUtil._jinit(self, ...)
  return self
ImageTypeUtil.isSupported = (mediaFileType) =>
  mediaFileType = string.lower(mediaFileType)
  for index = self.list\size() - 1, 0, -1
    name = self.list\get(index)
    if rawequal(((mediaFileType < name and (-1)) or (mediaFileType > name and 1) or 0), 0)
      return true
  return false
ImageTypeUtil.getInstance = ->
  return ImageTypeUtil.SINGLETON
ImageTypeUtil.SINGLETON = ImageTypeUtil.new()
return ImageTypeUtil

