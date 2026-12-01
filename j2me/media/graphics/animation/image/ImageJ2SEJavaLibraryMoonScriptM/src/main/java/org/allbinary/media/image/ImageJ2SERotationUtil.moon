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
ImageJ2SERotationUtil = {}
package.loaded['org.allbinary.media.image.ImageJ2SERotationUtil'] = ImageJ2SERotationUtil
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
Image = java_lazy('java.awt.Image')
BufferedImage = java_lazy('java.awt.image.BufferedImage')
ImageJ2SEUtil = java_lazy('org.allbinary.media.image.ImageJ2SEUtil')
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
ImageJ2SERotationUtil.__index = ImageJ2SERotationUtil
ImageJ2SERotationUtil.className = 'ImageJ2SERotationUtil'
ImageJ2SERotationUtil.javaClassName = 'org.allbinary.media.image.ImageJ2SERotationUtil'
ImageJ2SERotationUtil._init_fields = =>
  self.imageUtil = ImageUtil.getInstance()
  self.imageJ2SEUtil = ImageJ2SEUtil.getInstance()
  self.TWO_PIE = 2 * require('java.lang.Math').PI
  return
ImageJ2SERotationUtil.getInstance = ->
  return ImageJ2SERotationUtil.instance_f
ImageJ2SERotationUtil._jinit = (self) ->
  ImageJ2SERotationUtil._init_fields(self)
  return self
ImageJ2SERotationUtil.new = (...) ->
  self = setmetatable({}, ImageJ2SERotationUtil)
  ImageJ2SERotationUtil._jinit(self, ...)
  return self
ImageJ2SERotationUtil.getRotatedImage = (bufferedImage, totalAngle) =>
  return self\getRotatedImageRadians(bufferedImage, self.TWO_PIE * (totalAngle + 0.0) / 360.0)
ImageJ2SERotationUtil.getRotatedImageRadians = (bufferedImage, radians) =>
  newBufferedImage = self.imageUtil\create(bufferedImage\getWidth(nil), bufferedImage\getHeight(nil))
  return self\drawRotatedImageRadians(bufferedImage, newBufferedImage, newBufferedImage\createGraphics(), radians)
ImageJ2SERotationUtil.drawRotatedImageRadians = (bufferedImage, newBufferedImage, g, radians) =>
  g\rotate(radians, newBufferedImage\getWidth(nil) / 2, newBufferedImage\getHeight(nil) / 2)
  g\drawImage(bufferedImage, 0, 0, bufferedImage\getWidth(nil), bufferedImage\getHeight(nil), nil)
  g\dispose()
  return newBufferedImage
ImageJ2SERotationUtil.rotateImage = (bufferedImage, newBufferedImage, totalAngle) =>
  g = newBufferedImage\createGraphics()
  g\setBackground(self.imageJ2SEUtil.TRANSPARENT_COLOR)
  g\clearRect(0, 0, newBufferedImage\getWidth(), newBufferedImage\getHeight())
  return self\drawRotatedImageRadians(bufferedImage, newBufferedImage, g, self.TWO_PIE * (totalAngle + 0.0) / 360.0)
ImageJ2SERotationUtil.createRotatedImage = (bufferedImage, newBufferedImage, totalAngle) =>
  g = newBufferedImage\createGraphics()
  return self\drawRotatedImageRadians(bufferedImage, newBufferedImage, g, self.TWO_PIE * (totalAngle + 0.0) / 360.0)
ImageJ2SERotationUtil.getRotatedImages = (bufferedImage, numberOfFrames, totalAngle) =>
  bufferedImageArray = java_new_array(nil, numberOfFrames)
  arc = (self.TWO_PIE) * (totalAngle + 0.0) / 360.0
  size = (bufferedImageArray.n or (#bufferedImageArray))
  for index = 0, size - 1
    radians = (arc / (size + 0.0)) * (index + 0.0)
    bufferedImageArray[index + 1] = self\getRotatedImageRadians(bufferedImage, radians)
  return bufferedImageArray
ImageJ2SERotationUtil.createSpriteImage = (bufferedImageArray) =>
  columns = 9
  rows = 0
  size = (bufferedImageArray.n or (#bufferedImageArray))
  if size < columns
    columns = size
  rows = (java_idiv(size, columns))
  if not rawequal(math.fmod(size, columns), 0)
    rows = rows + 1
  firstBufferedImage = bufferedImageArray[1]
  bufferedImage = self.imageUtil\create(firstBufferedImage\getWidth(nil) * columns, firstBufferedImage\getHeight(nil) * rows)
  g = bufferedImage\createGraphics()
  columnIndex = 0
  rowIndex = 0
  nextBufferedImage = nil
  for index = 0, size - 1
    if (not rawequal(java_idiv(index, 9), 0)) and rawequal(math.fmod(index, 9), 0)
      rowIndex = rowIndex + 1
      columnIndex = 0
    nextBufferedImage = bufferedImageArray[index + 1]
    g\drawImage(nextBufferedImage, nextBufferedImage\getWidth(nil) * columnIndex, nextBufferedImage\getHeight(nil) * rowIndex, nextBufferedImage\getWidth(nil), nextBufferedImage\getHeight(nil), nil)
    columnIndex = columnIndex + 1
  g\dispose()
  return bufferedImage
ImageJ2SERotationUtil.instance_f = ImageJ2SERotationUtil.new()
return ImageJ2SERotationUtil

