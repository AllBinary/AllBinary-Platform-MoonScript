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
ChangedPixelsUtil = {}
package.loaded['org.allbinary.media.image.comparison.ChangedPixelsUtil'] = ChangedPixelsUtil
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
PoolInterface = java_lazy('org.allbinary.logic.util.cache.PoolInterface')
BufferedImageCacheable = java_lazy('org.allbinary.media.image.cache.BufferedImageCacheable')
BufferedImageInfo = java_lazy('org.allbinary.media.image.cache.BufferedImageInfo')
BufferedImageInfoFactory = java_lazy('org.allbinary.media.image.cache.BufferedImageInfoFactory')
BufferedImagePoolSingleton = java_lazy('org.allbinary.media.image.cache.BufferedImagePoolSingleton')
PixelDelta = java_lazy('org.allbinary.media.image.comparison.pixel.PixelDelta')
ImageComparisonResult = java_lazy('org.allbinary.media.image.comparison.ImageComparisonResult')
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
ChangedPixelsUtil.__index = ChangedPixelsUtil
ChangedPixelsUtil.className = 'ChangedPixelsUtil'
ChangedPixelsUtil.javaClassName = 'org.allbinary.media.image.comparison.ChangedPixelsUtil'
ChangedPixelsUtil._jinit = (self) ->
  return self
ChangedPixelsUtil.new = (...) ->
  self = setmetatable({}, ChangedPixelsUtil)
  ChangedPixelsUtil._jinit(self, ...)
  return self
ChangedPixelsUtil.generateBufferedImageChacheables = (imageComparisonInfo) ->
  bufferedImageCacheables = nil
  originalBufferedImage = imageComparisonInfo\getBufferedImages()[1]
  bufferedImageCacheables = java_new_array(nil, 2)
  bufferedImageInfo = BufferedImageInfoFactory.getInstance(imageComparisonInfo.imageWidth, imageComparisonInfo.imageHeight, originalBufferedImage\getType())
  poolInterface = BufferedImagePoolSingleton.getInstance()
  for index = 0, (bufferedImageCacheables.n or (#bufferedImageCacheables)) - 1
    bufferedImageCacheable = poolInterface\remove(bufferedImageInfo)
    bufferedImageCacheables[index + 1] = bufferedImageCacheable
    bufferedImageCacheables[index + 1]\getBufferedImage()\setRGB(ChangedPixelsUtil.START_X, ChangedPixelsUtil.START_Y, bufferedImageInfo\getWidth(), bufferedImageInfo\getHeight(), ChangedPixelsUtil.CLEAR_INT_ARRAY, ChangedPixelsUtil.OFFSET, ChangedPixelsUtil.SCAN_SIZE)
  vector = imageComparisonInfo\getNonMatchingPixelVector()
  size = vector\size()
  for index = 0, size - 1
    pixelDelta = vector\get(index)
    if rawequal(pixelDelta\getColorDelta(), nil)
      io.write(tostring('ColorDelta'))
      os.exit(0)
    bufferedImageCacheables[1]\getBufferedImage()\setRGB(pixelDelta\getPoint()\getX(), pixelDelta\getPoint()\getY(), pixelDelta\getColorDelta()\getRgb1())
    bufferedImageCacheables[2]\getBufferedImage()\setRGB(pixelDelta\getPoint()\getX(), pixelDelta\getPoint()\getY(), pixelDelta\getColorDelta()\getRgb2())
  return bufferedImageCacheables
ChangedPixelsUtil.START_X = 0
ChangedPixelsUtil.START_Y = 0
ChangedPixelsUtil.OFFSET = 0
ChangedPixelsUtil.SCAN_SIZE = 0
ChangedPixelsUtil.CLEAR_INT_ARRAY = java_typed_array('I', java_new_array(0, 1800 * 1600))
return ChangedPixelsUtil

