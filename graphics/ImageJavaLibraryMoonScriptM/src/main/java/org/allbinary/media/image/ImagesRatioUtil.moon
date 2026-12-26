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
ImagesRatioUtil = {}
package.loaded['org.allbinary.media.image.ImagesRatioUtil'] = ImagesRatioUtil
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
Point = java_lazy('java.awt.Point')
Graphics2D = java_lazy('java.awt.Graphics2D')
BufferedImage = java_lazy('java.awt.image.BufferedImage')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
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
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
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
ImagesRatioUtil.__index = ImagesRatioUtil
ImagesRatioUtil.className = 'ImagesRatioUtil'
ImagesRatioUtil.javaClassName = 'org.allbinary.media.image.ImagesRatioUtil'
ImagesRatioUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.imageUtil_pImagesRatioUtil = ImageUtil.getInstance()
  return
ImagesRatioUtil.getInstance = ->
  return ImagesRatioUtil.instance_f
ImagesRatioUtil._jinit = (self) ->
  ImagesRatioUtil._init_fields(self)
  return self
ImagesRatioUtil.new = (...) ->
  self = setmetatable({}, ImagesRatioUtil)
  ImagesRatioUtil._jinit(self, ...)
  return self
ImagesRatioUtil.isEqual = (bufferedImageArray, totalImages) =>
  end_ = totalImages
  if (bufferedImageArray.n or (#bufferedImageArray)) < totalImages
    end_ = (bufferedImageArray.n or (#bufferedImageArray))
  ratio = (((bufferedImageArray[1]\getWidth() + 0.0) / bufferedImageArray[1]\getHeight()) + 0.0)
  for index = 1, end_ - 1
    if not rawequal(ratio, ((bufferedImageArray[index + 1]\getWidth() + 0.0) / bufferedImageArray[index + 1]\getHeight()))
      return false
  return true
ImagesRatioUtil.getAverage = (bufferedImageArray, totalImages) =>
  ratio = 0.0
  end_ = totalImages
  if (bufferedImageArray.n or (#bufferedImageArray)) < totalImages
    end_ = (bufferedImageArray.n or (#bufferedImageArray))
  for index = 0, end_ - 1
    ratio = ratio + (((bufferedImageArray[index + 1]\getWidth() + 0.0) / bufferedImageArray[index + 1]\getHeight()))
  return (ratio / (end_ + 0.0))
ImagesRatioUtil.fudge_j2 = (bufferedImage, ratio) =>
  ratio = ratio + 0.0
  imageRatio = (((bufferedImage\getWidth() + 0.0) / bufferedImage\getHeight()) + 0.0)
  point = Point.new()
  newHeight = bufferedImage\getHeight()
  newWidth = bufferedImage\getWidth()
  if ratio > imageRatio
    newWidth = java_int(((bufferedImage\getHeight() + 0.0) * ratio))
    point.x = java_div((newWidth - bufferedImage\getWidth()), 2)
  else
    newHeight = java_int(((bufferedImage\getWidth() + 0.0) / ratio))
    point.y = java_div((newHeight - bufferedImage\getHeight()), 2)
  commonLabels = CommonLabels.getInstance()
  self.logUtil\putF(require('allbinary_java').to_string(commonLabels.WIDTH_LABEL + bufferedImage\getWidth()) .. ' newWidth: ' .. require('allbinary_java').to_string(newWidth) .. require('allbinary_java').to_string(commonLabels.HEIGHT_LABEL) .. require('allbinary_java').to_string(bufferedImage\getHeight()) .. ' newHeight: ' .. require('allbinary_java').to_string(newHeight) .. ' needed ratio: ' .. require('allbinary_java').double_to_string(((newWidth + 0.0) / (newHeight + 0.0))), self, 'fudge')
  newBufferedImage = self.imageUtil_pImagesRatioUtil\create(newWidth, newHeight)
  g = newBufferedImage\createGraphics()
  if point.x > 0
    firstColumnBufferedImage = bufferedImage\getSubimage(0, 0, 1, bufferedImage\getHeight())
    lastColumnBufferedImage = bufferedImage\getSubimage(bufferedImage\getWidth() - 1, 0, 1, bufferedImage\getHeight())
    self.logUtil\putF('Draw some columns to fill in gap', self, 'fudge')
    for index = 0, point.x - 1
      g\drawImage(firstColumnBufferedImage, index, 0, nil)
      g\drawImage(lastColumnBufferedImage, (((newWidth - index) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 0, nil)
  if point.y > 0
    firstRowBufferedImage = bufferedImage\getSubimage(0, 0, bufferedImage\getWidth(), 1)
    lastRowBufferedImage = bufferedImage\getSubimage(0, bufferedImage\getHeight() - 1, bufferedImage\getWidth(), 1)
    self.logUtil\putF('Draw some rows to fill in gap', self, 'fudge')
    for index = 0, point.y - 1
      g\drawImage(firstRowBufferedImage, 0, index, nil)
      g\drawImage(lastRowBufferedImage, 0, (((newHeight - index) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), nil)
  g\drawImage(bufferedImage, point.x, point.y, bufferedImage\getWidth(), bufferedImage\getHeight(), nil)
  return newBufferedImage
ImagesRatioUtil.fudge_j3 = (bufferedImageArray, totalImages, ratio) =>
  ratio = ratio + 0.0
  end_ = totalImages
  if (bufferedImageArray.n or (#bufferedImageArray)) < totalImages
    end_ = (bufferedImageArray.n or (#bufferedImageArray))
  fudgedBufferedImageArray = java_new_array(nil, end_)
  for index = 0, end_ - 1
    fudgedBufferedImageArray[index + 1] = self\fudge(bufferedImageArray[index + 1], ratio)
  return fudgedBufferedImageArray
ImagesRatioUtil.fudge = (...) =>
  count = select('#', ...)
  if count == 2
    return self\fudge_j2(...)
  if count == 3
    return self\fudge_j3(...)
  error('No method fudge takes ' .. count .. ' arguments')
  return
ImagesRatioUtil.fudge__jdispatcher = ImagesRatioUtil.fudge
ImagesRatioUtil.instance_f = ImagesRatioUtil.new()
return ImagesRatioUtil

