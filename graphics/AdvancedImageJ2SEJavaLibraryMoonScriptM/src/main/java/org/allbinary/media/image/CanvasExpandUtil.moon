-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2022 AllBinary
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
-- package org.allbinary.media.image
CanvasExpandUtil = {}
package.loaded['org.allbinary.media.image.CanvasExpandUtil'] = CanvasExpandUtil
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
ImageProcessedVisitor = java_lazy('org.allbinary.media.image.ImageProcessedVisitor')
ImageProcessorInput = java_lazy('org.allbinary.media.image.ImageProcessorInput')
ImageUtil = java_lazy('org.allbinary.media.image.ImageUtil')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
CanvasExpandUtil.__index = CanvasExpandUtil
CanvasExpandUtil.className = 'CanvasExpandUtil'
CanvasExpandUtil.javaClassName = 'org.allbinary.media.image.CanvasExpandUtil'
CanvasExpandUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.stringUtil = StringUtil.getInstance()
  return
CanvasExpandUtil._jinit = (self) ->
  CanvasExpandUtil._init_fields(self)
  return self
CanvasExpandUtil.new = ->
  return CanvasExpandUtil._jinit(setmetatable({}, CanvasExpandUtil))
CanvasExpandUtil.getInstance = ->
  return CanvasExpandUtil.instance_f
CanvasExpandUtil.process = (imageProcessorInput, increaseX, increaseY, visitor) =>
  imageUtil = ImageUtil.getInstance()
  bufferedImageArray = imageProcessorInput\getBufferedImageArray()
  subBufferedImageArray = java_new_array(nil, (bufferedImageArray.n or (#bufferedImageArray)))
  size = (bufferedImageArray.n or (#bufferedImageArray))
  bufferedImage = nil
  for index = 0, size - 1
    bufferedImage = bufferedImageArray[index + 1]
    subBufferedImageArray[index + 1] = imageUtil\createBufferedImage(bufferedImage, bufferedImage\getWidth() + increaseX, bufferedImage\getHeight() + increaseY, false)
    visitor\visit(subBufferedImageArray[index + 1], self.stringUtil.EMPTY_STRING, index)
  return
CanvasExpandUtil.instance_f = CanvasExpandUtil.new()
return CanvasExpandUtil

