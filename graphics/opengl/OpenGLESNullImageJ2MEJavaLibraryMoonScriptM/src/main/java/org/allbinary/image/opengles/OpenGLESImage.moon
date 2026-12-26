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
-- package org.allbinary.image.opengles
OpenGLESImage = {}
package.loaded['org.allbinary.image.opengles.OpenGLESImage'] = OpenGLESImage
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
GL = java_lazy('javax.microedition.khronos.opengles.GL')
GL10 = java_lazy('javax.microedition.khronos.opengles.GL10')
Image = java_lazy('javax.microedition.lcdui.Image')
NullImage = java_lazy('javax.microedition.lcdui.NullImage')
PlatformBitmapBase = java_lazy('org.allbinary.platform.graphics.PlatformBitmapBase')
PlatformBitmapBaseFactory = java_lazy('org.allbinary.platform.graphics.PlatformBitmapBaseFactory')
PlatformTextureBaseFactory = java_lazy('org.allbinary.platform.opengles.PlatformTextureBaseFactory')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
OpenGLSurfaceChangedInterface = require('org.allbinary.image.opengles.OpenGLSurfaceChangedInterface')
OpenGLESImageProperties = java_lazy('org.allbinary.image.opengles.OpenGLESImageProperties')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
OpenGLESImage.__index = OpenGLESImage
OpenGLESImage.className = 'OpenGLESImage'
OpenGLESImage.javaClassName = 'org.allbinary.image.opengles.OpenGLESImage'
OpenGLESImage.java_implements = ' OpenGLSurfaceChangedInterface '
OpenGLESImage.java_interfaces = ->
  return {OpenGLSurfaceChangedInterface}
OpenGLESImage._init_fields = =>
  self.commonStrings = CommonStrings.getInstance()
  if self.textureFactory == nil
    self.textureFactory = nil
  if self.openGLBitmap == nil
    self.openGLBitmap = nil
  self.openGLESImageProperties = OpenGLESImageProperties.new()
  return
OpenGLESImage._jinit = (self, image, bitmapFactory, textureFactory) ->
  OpenGLESImage._init_fields(self)
  self.openGLBitmap = bitmapFactory\createBitmap(image)
  self.textureFactory = textureFactory
  return self
OpenGLESImage.new = (...) ->
  self = setmetatable({}, OpenGLESImage)
  OpenGLESImage._jinit(self, ...)
  return self
OpenGLESImage.set = (gl) =>
  error(require('java.lang.Exception').new(self.commonStrings.NOT_IMPLEMENTED), 0)
  return
OpenGLESImage.initTexture = (gl) =>
  return false
OpenGLESImage.drawRegion = (gl, viewHeight, x_src, y_src, width, height, x, y, z) =>
  x_src = x_src + 0.0
  y_src = y_src + 0.0
  width = width + 0.0
  height = height + 0.0
  return
OpenGLESImage.draw = (gl, x, y, z) =>
  return
OpenGLESImage.getType = =>
  return OpenGLESImage.TYPE
OpenGLESImage.NULL_OPENGL_IMAGE = OpenGLESImage.new(NullImage.NULL_IMAGE, PlatformBitmapBaseFactory.NULL_PLATFORM_BITMAP_BASE_FACTORY, PlatformTextureBaseFactory.NULL_PLATFORM_TEXTURE_BASE_FACTORY)
OpenGLESImage.texture2dList = BasicArrayListD.new()
OpenGLESImage.TYPE = 4
return OpenGLESImage

