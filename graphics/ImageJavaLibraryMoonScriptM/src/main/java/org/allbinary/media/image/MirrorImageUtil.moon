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
Graphics2D = java_lazy('java.awt.Graphics2D')
AffineTransform = java_lazy('java.awt.geom.AffineTransform')
AffineTransformOp = java_lazy('java.awt.image.AffineTransformOp')
BufferedImage = java_lazy('java.awt.image.BufferedImage')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
ImageUtil = java_lazy('org.allbinary.media.image.ImageUtil')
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
MirrorImageUtil.__index = MirrorImageUtil
MirrorImageUtil.className = 'MirrorImageUtil'
MirrorImageUtil.javaClassName = 'org.allbinary.media.image.MirrorImageUtil'
MirrorImageUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.imageUtil_pMirrorImageUtil = ImageUtil.getInstance()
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
  newBufferedImage = self.imageUtil_pMirrorImageUtil\create(bufferedImage\getWidth(nil), bufferedImage\getHeight(nil))
  g = newBufferedImage\createGraphics()
  if verticle
    tx = AffineTransform.getScaleInstance(1, -(1))
    tx\translate(0, -(bufferedImage\getHeight(nil)))
    op = AffineTransformOp.new(tx, AffineTransformOp.TYPE_NEAREST_NEIGHBOR)
    bufferedImage = op\filter(bufferedImage, nil)
  if horizontal
    tx = AffineTransform.getScaleInstance(-(1), 1)
    tx\translate(-(bufferedImage\getWidth(nil)), 0)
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
    numberOfFrames = (((numberOfFrames * (2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  if horizontal
    numberOfFrames = (((numberOfFrames * (2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.logUtil\putF('numberOfFramesPerOrientation: ' .. require('allbinary_java').to_string(numberOfFramesPerOrientation) .. ' numberOfFrames: ' .. require('allbinary_java').to_string(numberOfFrames), self, 'getImages')
  bufferedImageArray = java_new_array(nil, numberOfFrames)
  y = 0
  for index = 0, numberOfFramesPerOrientation - 1
    x = (((index * cellWidth) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    bufferedImageArray[index + 1] = bufferedImage\getSubimage(x, y, cellWidth, cellHeight)
  for index = 0, numberOfFramesPerOrientation - 1
    bufferedImageArray[index + numberOfFramesPerOrientation + 1] = self\getImage(bufferedImageArray[index + 1], verticle, horizontal)
  return bufferedImageArray
MirrorImageUtil.instance_f = MirrorImageUtil.new()
return MirrorImageUtil

