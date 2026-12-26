-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2023 AllBinary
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
ImageJ2MEScaleUtil = {}
package.loaded['org.allbinary.media.image.ImageJ2MEScaleUtil'] = ImageJ2MEScaleUtil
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
Image = java_lazy('javax.microedition.lcdui.Image')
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
ImageJ2MEScaleUtil.__index = ImageJ2MEScaleUtil
ImageJ2MEScaleUtil.className = 'ImageJ2MEScaleUtil'
ImageJ2MEScaleUtil.javaClassName = 'org.allbinary.media.image.ImageJ2MEScaleUtil'
ImageJ2MEScaleUtil.getInstance = ->
  return ImageJ2MEScaleUtil.instance_f
ImageJ2MEScaleUtil._jinit = (self) ->
  return self
ImageJ2MEScaleUtil.new = (...) ->
  self = setmetatable({}, ImageJ2MEScaleUtil)
  ImageJ2MEScaleUtil._jinit(self, ...)
  return self
ImageJ2MEScaleUtil.scaleArray = (images, width, height) =>
  scaledImages = java_new_array(nil, (images.n or (#images)))
  do
    index = (images.n or (#images))
    jm_fn_3 = ->
      java_v = (((index - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      index = java_v
      return java_v
    while (jm_fn_3)() >= 0
      scaledImages[index + 1] = self\scale(images[index + 1], width, height)
  return scaledImages
ImageJ2MEScaleUtil.scale = (image, width, height) =>
  sourceWidth = image\getWidth()
  sourceHeight = image\getHeight()
  originalData = java_typed_array('I', java_new_array(0, (((image\getWidth() * image\getHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
  image\getRGB(originalData, 0, image\getWidth(), 0, 0, image\getWidth(), image\getHeight())
  scaledData = java_typed_array('I', java_new_array(0, (((width * height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
  heightRatioFactor = java_idiv(((((8 * sourceHeight) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), height)
  widthRatioFactor = java_idiv(((((8 * sourceWidth) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), width)
  scaledIndex = (scaledData.n or (#scaledData)) - 1
  dx = 0
  dy = 0
  do
    index = height
    jm_fn_4 = ->
      java_v = (((index - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      index = java_v
      return java_v
    while (jm_fn_4)() >= 0
      dy = ((((((index * heightRatioFactor) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))) // (1 << ((3) & 31)))
      do
        index2 = width
        jm_fn_5 = ->
          java_v = (((index2 - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
          index2 = java_v
          return java_v
        while (jm_fn_5)() >= 0
          dx = ((((((index2 * widthRatioFactor) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))) // (1 << ((3) & 31)))
          do
            jm_fn_6 = ->
              java_v = scaledIndex
              scaledIndex = (((java_v - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
              return java_v
            java_a, java_i = scaledData, (jm_fn_6)()
            java_a[java_i + 1] = originalData[(sourceWidth * dy) + dx + 1]
  scaledImage = Image.createRGBImage(scaledData, width, height, true)
  return scaledImage
ImageJ2MEScaleUtil.instance_f = ImageJ2MEScaleUtil.new()
return ImageJ2MEScaleUtil

