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
ImagePersistanceUtil.__index = ImagePersistanceUtil
ImagePersistanceUtil.className = 'ImagePersistanceUtil'
ImagePersistanceUtil.javaClassName = 'org.allbinary.media.image.ImagePersistanceUtil'
ImagePersistanceUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pImagePersistanceUtil = CommonStrings.getInstance()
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
  self.logUtil\putF('Wrote Image: ' .. require('allbinary_java').to_string(file\getAbsolutePath()), self, self.commonStrings_pImagePersistanceUtil.SAVE)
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
      self.logUtil\putF('Unable to save image to jpeg file type.', self, self.commonStrings_pImagePersistanceUtil.SAVE)
      do
        return '__jreturn'
    writer = iter\next()
    ios = ImageIO.createImageOutputStream(file)
    writer\setOutput(ios)
    iwp = writer\getDefaultWriteParam()
    iwp\setCompressionMode(ImageWriteParam.MODE_EXPLICIT)
    iwp\setCompressionQuality(0.95)
    writer\write(nil, IIOImage.new(bufferedImage, nil, nil), iwp)
    self.logUtil\putF('Wrote Image: ' .. require('allbinary_java').to_string(file\getAbsolutePath()), self, self.commonStrings_pImagePersistanceUtil.SAVE)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      jm_fn_5 = (e) ->
        self.logUtil\put(self.commonStrings_pImagePersistanceUtil.EXCEPTION, self, self.commonStrings_pImagePersistanceUtil.SAVE, e)
        return
      try_ok, try_error, try_value = pcall(jm_fn_5, try_error)
  do
    jm_fn_6 = ->
      if not rawequal(ios, nil)
        ios\flush()
        jm_fn_7 = ->
          if not rawequal(ios, nil)
            self.logUtil\putF(require('allbinary_java').to_string(ios), ios, self.commonStrings_pImagePersistanceUtil.CLOSE)
            ios\close()
          return
        try_ok_jm8, try_error_jm9, try_value_jm10 = pcall(jm_fn_7)
        if not try_ok_jm8
          try_error_jm9 = require('allbinary_java').throwable(try_error_jm9)
          if require('allbinary_java').catches(try_error_jm9, 'Exception')
            try_ok_jm8 = true
            e = try_error_jm9
            self.logUtil\put(self.commonStrings_pImagePersistanceUtil.EXCEPTION, ios, self.commonStrings_pImagePersistanceUtil.CLOSE, e)
        if not try_ok_jm8
          error(try_error_jm9, 0)
      if not rawequal(writer, nil)
        writer\dispose()
      return
    try_ok_jm11, try_error_jm12, try_value_jm13 = pcall(jm_fn_6)
    if not try_ok_jm11
      try_error_jm12 = require('allbinary_java').throwable(try_error_jm12)
      if require('allbinary_java').catches(try_error_jm12, 'IOException')
        try_ok_jm11 = true
        e2 = try_error_jm12
        self.logUtil\put(self.commonStrings_pImagePersistanceUtil.EXCEPTION, self, self.commonStrings_pImagePersistanceUtil.SAVE, e2)
    if not try_ok_jm11
      error(try_error_jm12, 0)
  if not try_ok
    error(try_error, 0)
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

