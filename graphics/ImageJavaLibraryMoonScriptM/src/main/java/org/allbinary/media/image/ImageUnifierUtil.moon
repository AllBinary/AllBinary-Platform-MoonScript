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
GraphicsEnvironment = java_lazy('java.awt.GraphicsEnvironment')
GraphicsDevice = java_lazy('java.awt.GraphicsDevice')
GraphicsConfiguration = java_lazy('java.awt.GraphicsConfiguration')
Graphics2D = java_lazy('java.awt.Graphics2D')
BufferedImage = java_lazy('java.awt.image.BufferedImage')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
ImageUnifierProperties = java_lazy('org.allbinary.media.image.ImageUnifierProperties')
ImageUtil = java_lazy('org.allbinary.media.image.ImageUtil')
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
ImageUnifierUtil.__index = ImageUnifierUtil
ImageUnifierUtil.className = 'ImageUnifierUtil'
ImageUnifierUtil.javaClassName = 'org.allbinary.media.image.ImageUnifierUtil'
ImageUnifierUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.imageUtil = ImageUtil.getInstance()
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
  newBufferedImage = self.imageUtil\create(imageUnifierProperties\getWidth(), imageUnifierProperties\getHeight())
  commonLabels = CommonLabels.getInstance()
  self.logUtil\putF(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('Setting Image - ') .. require('allbinary_java').to_string(commonLabels.WIDTH_LABEL)) .. require('allbinary_java').to_string(newBufferedImage\getWidth())) .. require('allbinary_java').to_string(commonLabels.HEIGHT_LABEL)) .. require('allbinary_java').to_string(newBufferedImage\getHeight()), self, 'getImage')
  g = newBufferedImage\createGraphics()
  columnIndex = 0
  rowIndex = 0
  for index = 0, (bufferedImageArray.n or (#bufferedImageArray)) - 1
    jm_fn_3 = ->
      value = columnIndex
      columnIndex = value + 1
      return value
    x = require('allbinary_java').number_value(imageUnifierProperties\getImageUnifierCell()\getWidth(), 'intValue') * (jm_fn_3)()
    y = require('allbinary_java').number_value(imageUnifierProperties\getImageUnifierCell()\getHeight(), 'intValue') * rowIndex
    self.logUtil\putF(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('Adding Image: ') .. require('allbinary_java').to_string(index)) .. require('allbinary_java').to_string(' x: ')) .. require('allbinary_java').to_string(x)) .. require('allbinary_java').to_string(' y: ')) .. require('allbinary_java').to_string(y), self, 'getImage')
    g\drawImage(bufferedImageArray[index + 1], x, y, require('allbinary_java').number_value(imageUnifierProperties\getImageUnifierCell()\getWidth(), 'intValue'), require('allbinary_java').number_value(imageUnifierProperties\getImageUnifierCell()\getHeight(), 'intValue'), nil)
    totalColumnsMinusOne = (require('allbinary_java').number_value(imageUnifierProperties\getColumns(), 'intValue') - 1)
    if columnIndex > totalColumnsMinusOne
      rowIndex = rowIndex + 1
      columnIndex = 0
  g\dispose()
  return newBufferedImage
ImageUnifierUtil.instance_f = ImageUnifierUtil.new()
return ImageUnifierUtil

