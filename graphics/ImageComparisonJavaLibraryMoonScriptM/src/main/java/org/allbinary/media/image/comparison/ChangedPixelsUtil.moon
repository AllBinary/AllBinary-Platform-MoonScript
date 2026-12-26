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
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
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
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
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

