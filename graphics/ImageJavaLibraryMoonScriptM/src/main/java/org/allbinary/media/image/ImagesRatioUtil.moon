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
Point = java_lazy('java.awt.Point')
Graphics2D = java_lazy('java.awt.Graphics2D')
BufferedImage = java_lazy('java.awt.image.BufferedImage')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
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
ImagesRatioUtil.__index = ImagesRatioUtil
ImagesRatioUtil.className = 'ImagesRatioUtil'
ImagesRatioUtil.javaClassName = 'org.allbinary.media.image.ImagesRatioUtil'
ImagesRatioUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.imageUtil = ImageUtil.getInstance()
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
  ratio = ((bufferedImageArray[1]\getWidth() + 0.0) / bufferedImageArray[1]\getHeight())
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
  imageRatio = ((bufferedImage\getWidth() + 0.0) / bufferedImage\getHeight())
  point = Point.new()
  newHeight = bufferedImage\getHeight()
  newWidth = bufferedImage\getWidth()
  if ratio > imageRatio
    newWidth = java_int(((bufferedImage\getHeight() + 0.0) * ratio))
    point.x = (newWidth - bufferedImage\getWidth()) / 2
  else
    newHeight = java_int(((bufferedImage\getWidth() + 0.0) / ratio))
    point.y = (newHeight - bufferedImage\getHeight()) / 2
  commonLabels = CommonLabels.getInstance()
  self.logUtil\putF(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(commonLabels.WIDTH_LABEL + bufferedImage\getWidth()) .. require('allbinary_java').to_string(' newWidth: ')) .. require('allbinary_java').to_string(newWidth)) .. require('allbinary_java').to_string(commonLabels.HEIGHT_LABEL)) .. require('allbinary_java').to_string(bufferedImage\getHeight())) .. require('allbinary_java').to_string(' newHeight: ')) .. require('allbinary_java').to_string(newHeight)) .. require('allbinary_java').to_string(' needed ratio: ')) .. require('allbinary_java').to_string(((newWidth + 0.0) / (newHeight + 0.0))), self, 'fudge')
  newBufferedImage = self.imageUtil\create(newWidth, newHeight)
  g = newBufferedImage\createGraphics()
  if point.x > 0
    firstColumnBufferedImage = bufferedImage\getSubimage(0, 0, 1, bufferedImage\getHeight())
    lastColumnBufferedImage = bufferedImage\getSubimage(bufferedImage\getWidth() - 1, 0, 1, bufferedImage\getHeight())
    self.logUtil\putF('Draw some columns to fill in gap', self, 'fudge')
    for index = 0, point.x - 1
      g\drawImage(firstColumnBufferedImage, index, 0, nil)
      g\drawImage(lastColumnBufferedImage, newWidth - index, 0, nil)
  if point.y > 0
    firstRowBufferedImage = bufferedImage\getSubimage(0, 0, bufferedImage\getWidth(), 1)
    lastRowBufferedImage = bufferedImage\getSubimage(0, bufferedImage\getHeight() - 1, bufferedImage\getWidth(), 1)
    self.logUtil\putF('Draw some rows to fill in gap', self, 'fudge')
    for index = 0, point.y - 1
      g\drawImage(firstRowBufferedImage, 0, index, nil)
      g\drawImage(lastRowBufferedImage, 0, newHeight - index, nil)
  g\drawImage(bufferedImage, point.x, point.y, bufferedImage\getWidth(), bufferedImage\getHeight(), nil)
  return newBufferedImage
ImagesRatioUtil.fudge_j3 = (bufferedImageArray, totalImages, ratio) =>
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

