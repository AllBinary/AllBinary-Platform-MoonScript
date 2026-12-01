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
-- package org.allbinary.media.image
MirrorImageUtil = {}
package.loaded['org.allbinary.media.image.MirrorImageUtil'] = MirrorImageUtil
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
Graphics2D = java_lazy('java.awt.Graphics2D')
AffineTransform = java_lazy('java.awt.geom.AffineTransform')
AffineTransformOp = java_lazy('java.awt.image.AffineTransformOp')
BufferedImage = java_lazy('java.awt.image.BufferedImage')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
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
MirrorImageUtil.__index = MirrorImageUtil
MirrorImageUtil.className = 'MirrorImageUtil'
MirrorImageUtil.javaClassName = 'org.allbinary.media.image.MirrorImageUtil'
MirrorImageUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.imageUtil = ImageUtil.getInstance()
  return
MirrorImageUtil.getInstance = ->
  return MirrorImageUtil.instance_f
MirrorImageUtil._jinit = (self) ->
  MirrorImageUtil._init_fields(self)
  return self
MirrorImageUtil.new = (...) ->
  self = setmetatable({}, MirrorImageUtil)
  MirrorImageUtil._jinit(self, ...)
  return self
MirrorImageUtil.getImage = (bufferedImage, verticle, horizontal) =>
  self.logUtil\putF('Starting', self, 'getImage')
  newBufferedImage = self.imageUtil\create(bufferedImage\getWidth(nil), bufferedImage\getHeight(nil))
  g = newBufferedImage\createGraphics()
  if verticle
    tx = AffineTransform.getScaleInstance(1, -1)
    tx\translate(0, -bufferedImage\getHeight(nil))
    op = AffineTransformOp.new(tx, AffineTransformOp.TYPE_NEAREST_NEIGHBOR)
    bufferedImage = op\filter(bufferedImage, nil)
  if horizontal
    tx = AffineTransform.getScaleInstance(-1, 1)
    tx\translate(-bufferedImage\getWidth(nil), 0)
    op = AffineTransformOp.new(tx, AffineTransformOp.TYPE_NEAREST_NEIGHBOR)
    bufferedImage = op\filter(bufferedImage, nil)
  g\drawImage(bufferedImage, 0, 0, bufferedImage\getWidth(nil), bufferedImage\getHeight(nil), nil)
  g\dispose()
  return newBufferedImage
MirrorImageUtil.getImages = (bufferedImage, verticle, horizontal) =>
  width = bufferedImage\getWidth()
  height = bufferedImage\getHeight()
  cellHeight = height
  cellWidth = height
  numberOfFramesPerOrientation = java_idiv(width, cellWidth)
  numberOfFrames = numberOfFramesPerOrientation
  if verticle
    numberOfFrames = numberOfFrames * (2)
  if horizontal
    numberOfFrames = numberOfFrames * (2)
  self.logUtil\putF(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('numberOfFramesPerOrientation: ') .. require('allbinary_java').to_string(numberOfFramesPerOrientation)) .. require('allbinary_java').to_string(' numberOfFrames: ')) .. require('allbinary_java').to_string(numberOfFrames), self, 'getImages')
  bufferedImageArray = java_new_array(nil, numberOfFrames)
  y = 0
  for index = 0, numberOfFramesPerOrientation - 1
    x = index * cellWidth
    bufferedImageArray[index + 1] = bufferedImage\getSubimage(x, y, cellWidth, cellHeight)
  for index = 0, numberOfFramesPerOrientation - 1
    bufferedImageArray[index + numberOfFramesPerOrientation + 1] = self\getImage(bufferedImageArray[index + 1], verticle, horizontal)
  return bufferedImageArray
MirrorImageUtil.instance_f = MirrorImageUtil.new()
return MirrorImageUtil

