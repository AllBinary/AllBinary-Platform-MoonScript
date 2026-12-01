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
ImageArrayRotationUtil = {}
package.loaded['org.allbinary.media.image.ImageArrayRotationUtil'] = ImageArrayRotationUtil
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
IOException = java_lazy('java.io.IOException')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
ImageJ2SERotationUtil = java_lazy('org.allbinary.media.image.ImageJ2SERotationUtil')
ImageProcessedVisitor = java_lazy('org.allbinary.media.image.ImageProcessedVisitor')
ImageProcessorInput = java_lazy('org.allbinary.media.image.ImageProcessorInput')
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
ImageArrayRotationUtil.__index = ImageArrayRotationUtil
ImageArrayRotationUtil.className = 'ImageArrayRotationUtil'
ImageArrayRotationUtil.javaClassName = 'org.allbinary.media.image.ImageArrayRotationUtil'
ImageArrayRotationUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.TOTAL_ANGLE = 'totalAngle: '
  return
ImageArrayRotationUtil._jinit = (self) ->
  ImageArrayRotationUtil._init_fields(self)
  return self
ImageArrayRotationUtil.new = ->
  return ImageArrayRotationUtil._jinit(setmetatable({}, ImageArrayRotationUtil))
ImageArrayRotationUtil.getInstance = ->
  return ImageArrayRotationUtil.instance_f
ImageArrayRotationUtil.process = (imageProcessorInput, input, visitor) =>
  totalAngle = nil
  if rawequal(input, self.commonStrings.UP)
    totalAngle = tostring(-90)
  elseif rawequal(input, self.commonStrings.DOWN)
    totalAngle = tostring(90)
  else
    totalAngle = tostring(input)
  generatedBufferedImage = nil
  bufferedImageArray = imageProcessorInput\getBufferedImageArray()
  for index = 0, (bufferedImageArray.n or (#bufferedImageArray)) - 1
    self.logUtil\putF(require('allbinary_java').to_string(self.TOTAL_ANGLE) .. require('allbinary_java').to_string(totalAngle), self, self.commonStrings.RUN)
    generatedBufferedImage = ImageJ2SERotationUtil.getInstance()\getRotatedImage(bufferedImageArray[index + 1], require('allbinary_java').number_value(totalAngle, 'intValue'))
    visitor\visit(generatedBufferedImage, input, index)
  return
ImageArrayRotationUtil.instance_f = ImageArrayRotationUtil.new()
return ImageArrayRotationUtil

