-- 
-- To change this license header, choose License Headers in Project Properties.
-- To change this template file, choose Tools | Templates
-- and open the template in the editor.
-- Generated Code Do Not Modify
-- package org.allbinary.media.image
ImagePersistanceUtil = {}
package.loaded['org.allbinary.media.image.ImagePersistanceUtil'] = ImagePersistanceUtil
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
File = java_lazy('java.io.File')
IOException = java_lazy('java.io.IOException')
Iterator = java_lazy('java.util.Iterator')
IIOImage = java_lazy('javax.imageio.IIOImage')
ImageIO = java_lazy('javax.imageio.ImageIO')
ImageWriteParam = java_lazy('javax.imageio.ImageWriteParam')
ImageWriter = java_lazy('javax.imageio.ImageWriter')
ImageOutputStream = java_lazy('javax.imageio.stream.ImageOutputStream')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbFileOutputStream = java_lazy('org.allbinary.logic.io.AbFileOutputStream')
StreamUtil = java_lazy('org.allbinary.logic.io.StreamUtil')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
PNGImageWriter = java_lazy('org.apache.batik.ext.awt.image.codec.png.PNGImageWriter')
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
ImagePersistanceUtil.__index = ImagePersistanceUtil
ImagePersistanceUtil.className = 'ImagePersistanceUtil'
ImagePersistanceUtil.javaClassName = 'org.allbinary.media.image.ImagePersistanceUtil'
ImagePersistanceUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  return
ImagePersistanceUtil._jinit = (self) ->
  ImagePersistanceUtil._init_fields(self)
  return self
ImagePersistanceUtil.new = ->
  return ImagePersistanceUtil._jinit(setmetatable({}, ImagePersistanceUtil))
ImagePersistanceUtil.getInstance = ->
  return ImagePersistanceUtil.instance_f
ImagePersistanceUtil.saveWithBatik = (file, bufferedImage) =>
  batikPNGImageWriter = PNGImageWriter.new()
  fileOutputStream = AbFileOutputStream.createFromAbFile(file)
  jm_fn_3 = ->
    batikPNGImageWriter\writeImage(bufferedImage, fileOutputStream)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  do
    fileOutputStream\flush()
    StreamUtil.getInstance()\close(fileOutputStream)
  if not try_ok
    error(try_error, 0)
  self.logUtil\putF(require('allbinary_java').to_string('Wrote Image: ') .. require('allbinary_java').to_string(file\getAbsolutePath()), self, self.commonStrings.SAVE)
  return
ImagePersistanceUtil.saveWithImageIO_j2_1 = (filePath, bufferedImage) =>
  self\saveWithImageIO(File.new(filePath), bufferedImage)
  return
ImagePersistanceUtil.saveWithImageIO_j2_2 = (file, bufferedImage) =>
  writer = nil
  ios = nil
  jm_fn_4 = ->
    iter = ImageIO.getImageWritersByFormatName('jpeg')
    if not (iter\hasNext())
      self.logUtil\putF('Unable to save image to jpeg file type.', self, self.commonStrings.SAVE)
      do
        return '__jreturn'
    writer = iter\next()
    ios = ImageIO.createImageOutputStream(file)
    writer\setOutput(ios)
    iwp = writer\getDefaultWriteParam()
    iwp\setCompressionMode(ImageWriteParam.MODE_EXPLICIT)
    iwp\setCompressionQuality(0.95)
    writer\write(nil, IIOImage.new(bufferedImage, nil, nil), iwp)
    self.logUtil\putF(require('allbinary_java').to_string('Wrote Image: ') .. require('allbinary_java').to_string(file\getAbsolutePath()), self, self.commonStrings.SAVE)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.SAVE, e)
  do
    jm_fn_5 = ->
      if not rawequal(ios, nil)
        ios\flush()
        jm_fn_6 = ->
          if not rawequal(ios, nil)
            self.logUtil\putF(tostring(ios), ios, self.commonStrings.CLOSE)
            ios\close()
          return
        try_ok_jm7, try_error_jm8, try_value_jm9 = pcall(jm_fn_6)
        if not try_ok_jm7
          e = try_error_jm8
          if type(e) != 'table'
            e = require('java.lang.RuntimeException').new(tostring(e))
          self.logUtil\put(self.commonStrings.EXCEPTION, ios, self.commonStrings.CLOSE, e)
      if not rawequal(writer, nil)
        writer\dispose()
      return
    try_ok_jm10, try_error_jm11, try_value_jm12 = pcall(jm_fn_5)
    if not try_ok_jm10
      e2 = try_error_jm11
      if type(e2) != 'table'
        e2 = require('java.lang.RuntimeException').new(tostring(e2))
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.SAVE, e2)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
ImagePersistanceUtil.saveWithImageIO = (...) =>
  count = select('#', ...)
  if count == 2
    return self\saveWithImageIO_j2(...)
  error('No method saveWithImageIO takes ' .. count .. ' arguments')
  return
ImagePersistanceUtil.saveWithImageIO__jdispatcher = ImagePersistanceUtil.saveWithImageIO
ImagePersistanceUtil.saveWithImageIO_j2 = (...) =>
  java_a1, java_a2 = ...
  if true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or java_is(java_a2, 'BufferedImage'))
    return ImagePersistanceUtil.saveWithImageIO_j2_1(self, ...)
  return ImagePersistanceUtil.saveWithImageIO_j2_2(self, ...)
ImagePersistanceUtil.instance_f = ImagePersistanceUtil.new()
return ImagePersistanceUtil

