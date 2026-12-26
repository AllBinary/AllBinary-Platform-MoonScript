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
ImageUnifierUtil = {}
package.loaded['org.allbinary.media.image.ImageUnifierUtil'] = ImageUnifierUtil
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
GraphicsEnvironment = java_lazy('java.awt.GraphicsEnvironment')
GraphicsDevice = java_lazy('java.awt.GraphicsDevice')
GraphicsConfiguration = java_lazy('java.awt.GraphicsConfiguration')
Graphics2D = java_lazy('java.awt.Graphics2D')
BufferedImage = java_lazy('java.awt.image.BufferedImage')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
ImageUnifierProperties = java_lazy('org.allbinary.media.image.ImageUnifierProperties')
ImageUtil = java_lazy('org.allbinary.media.image.ImageUtil')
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
ImageUnifierUtil.__index = ImageUnifierUtil
ImageUnifierUtil.className = 'ImageUnifierUtil'
ImageUnifierUtil.javaClassName = 'org.allbinary.media.image.ImageUnifierUtil'
ImageUnifierUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.imageUtil_pImageUnifierUtil = ImageUtil.getInstance()
  return
ImageUnifierUtil.getInstance = ->
  return ImageUnifierUtil.instance_f
ImageUnifierUtil._jinit = (self) ->
  ImageUnifierUtil._init_fields(self)
  return self
ImageUnifierUtil.new = (...) ->
  self = setmetatable({}, ImageUnifierUtil)
  ImageUnifierUtil._jinit(self, ...)
  return self
ImageUnifierUtil.getDefaultConfiguration = =>
  ge = GraphicsEnvironment.getLocalGraphicsEnvironment()
  gd = ge\getDefaultScreenDevice()
  return gd\getDefaultConfiguration()
ImageUnifierUtil.getImage = (bufferedImageArray, imageUnifierProperties) =>
  newBufferedImage = self.imageUtil_pImageUnifierUtil\create(imageUnifierProperties\getWidth(), imageUnifierProperties\getHeight())
  commonLabels = CommonLabels.getInstance()
  self.logUtil\putF('Setting Image - ' .. require('allbinary_java').to_string(commonLabels.WIDTH_LABEL) .. require('allbinary_java').to_string(newBufferedImage\getWidth()) .. require('allbinary_java').to_string(commonLabels.HEIGHT_LABEL) .. require('allbinary_java').to_string(newBufferedImage\getHeight()), self, 'getImage')
  g = newBufferedImage\createGraphics()
  columnIndex = 0
  rowIndex = 0
  for index = 0, (bufferedImageArray.n or (#bufferedImageArray)) - 1
    jm_fn_3 = ->
      java_v = columnIndex
      columnIndex = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      return java_v
    x = (((require('allbinary_java').number_value(imageUnifierProperties\getImageUnifierCell()\getWidth(), 'intValue') * (jm_fn_3)()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    y = (((require('allbinary_java').number_value(imageUnifierProperties\getImageUnifierCell()\getHeight(), 'intValue') * rowIndex) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    self.logUtil\putF('Adding Image: ' .. require('allbinary_java').to_string(index) .. ' x: ' .. require('allbinary_java').to_string(x) .. ' y: ' .. require('allbinary_java').to_string(y), self, 'getImage')
    g\drawImage(bufferedImageArray[index + 1], x, y, require('allbinary_java').number_value(imageUnifierProperties\getImageUnifierCell()\getWidth(), 'intValue'), require('allbinary_java').number_value(imageUnifierProperties\getImageUnifierCell()\getHeight(), 'intValue'), nil)
    totalColumnsMinusOne = ((((require('allbinary_java').number_value(imageUnifierProperties\getColumns(), 'intValue') - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
    if columnIndex > totalColumnsMinusOne
      rowIndex = (((rowIndex + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      columnIndex = 0
  g\dispose()
  return newBufferedImage
ImageUnifierUtil.instance_f = ImageUnifierUtil.new()
return ImageUnifierUtil

