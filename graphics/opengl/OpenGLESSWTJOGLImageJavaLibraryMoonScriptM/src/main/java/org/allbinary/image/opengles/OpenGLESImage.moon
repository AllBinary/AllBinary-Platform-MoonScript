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
Image = require('javax.microedition.lcdui.Image')
NullImage = java_lazy('javax.microedition.lcdui.NullImage')
OpenGLESPostLoadPlatformImage = java_lazy('javax.microedition.lcdui.OpenGLESPostLoadPlatformImage')
PostLoadImageProcessor = java_lazy('javax.microedition.lcdui.PostLoadImageProcessor')
GraphicsStrings = java_lazy('org.allbinary.graphics.GraphicsStrings')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
PlatformBitmapBase = java_lazy('org.allbinary.platform.graphics.PlatformBitmapBase')
PlatformBitmapBaseFactory = java_lazy('org.allbinary.platform.graphics.PlatformBitmapBaseFactory')
PlatformTextureBaseFactory = java_lazy('org.allbinary.platform.opengles.PlatformTextureBaseFactory')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
OpenGLSurfaceChangedInterface = require('org.allbinary.image.opengles.OpenGLSurfaceChangedInterface')
OpenGLESImageProcessor = java_lazy('org.allbinary.image.opengles.OpenGLESImageProcessor')
OpenGLESImageProperties = java_lazy('org.allbinary.image.opengles.OpenGLESImageProperties')
OpenGLESImageTranslate = java_lazy('org.allbinary.image.opengles.OpenGLESImageTranslate')
OpenGLImageCacheFactory = java_lazy('org.allbinary.image.opengles.OpenGLImageCacheFactory')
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
local java_super_init
java_super_init = (base, self, ...) ->
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
java_super_found = setmetatable({}, {__mode: 'k'})
local java_super
java_super = (class_jm, name, count) ->
  byName = java_super_found[class_jm]
  byCount = byName and byName[name]
  found = byCount and byCount[count]
  if found != nil
    return found
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method == nil
      method = rawget(current, name)
      if method != nil and method == rawget(current, name .. '__jdispatcher')
        method = nil
    if method != nil
      found = method
      break
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  if found == nil
    return class_jm[name]
  if byName == nil
    byName = {}
    java_super_found[class_jm] = byName
  if byCount == nil
    byCount = {}
    byName[name] = byCount
  byCount[count] = found
  return found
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
setmetatable(OpenGLESImage, {__index: Image})
OpenGLESImage.java_implements = ' OpenGLSurfaceChangedInterface '
OpenGLESImage.java_interfaces = ->
  return {OpenGLSurfaceChangedInterface}
OpenGLESImage._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.textureFactory == nil
    self.textureFactory = nil
  if self.openGLBitmap == nil
    self.openGLBitmap = nil
  self.imageProcessor = OpenGLESImageProcessor.getInstance()
  self.openGLESImageTranslate = OpenGLESImageTranslate.getInstance()
  self.openGLESImageProperties = OpenGLESImageProperties.new()
  return
OpenGLESImage._jinit = (self, image, bitmapFactory, textureFactory) ->
  java_super_init(Image, self, image\getName(), PostLoadImageProcessor.NULL_POST_LOAD_IMAGE_PROCESSOR)
  OpenGLESImage._init_fields(self)
  self.openGLBitmap = bitmapFactory\createBitmap(image)
  self.textureFactory = textureFactory
  OpenGLImageCacheFactory.getInstance()\init(self)
  self.platformImage = OpenGLESPostLoadPlatformImage.getInstance()
  return self
OpenGLESImage.new = (...) ->
  self = setmetatable({}, OpenGLESImage)
  OpenGLESImage._jinit(self, ...)
  return self
OpenGLESImage.getHeight = =>
  return java_int((self.openGLBitmap\getHeight() * self.openGLESImageProperties.scaleY2))
java_overload(OpenGLESImage, 'getHeight', 0, nil, '')
OpenGLESImage.getWidth = =>
  return java_int((self.openGLBitmap\getWidth() * self.openGLESImageProperties.scaleX2))
java_overload(OpenGLESImage, 'getWidth', 0, nil, '')
OpenGLESImage.set = (gl) =>
  error(require('java.lang.Exception').new(self.commonStrings.NOT_IMPLEMENTED), 0)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GL'))
  java_overload(OpenGLESImage, 'set', 1, jm_fn_4, 'ClassOrInterfaceType:GL')
OpenGLESImage.initTexture = (gl) =>
  if not (OpenGLESImage.texture2dList\contains(self))
    OpenGLESImage.texture2dList\add(self)
    textures = java_typed_array('I', java_new_array(0, 1))
    gl\glEnable(GL10.GL_TEXTURE_2D)
    if not rawequal(self.openGLESImageProperties.textureID, -(1))
      textures[1] = self.openGLESImageProperties.textureID
      gl\glDeleteTextures(1, textures, 0)
    gl\glGenTextures(1, textures, 0)
    self.openGLESImageProperties.textureID = textures[1]
    gl\glBindTexture(GL10.GL_TEXTURE_2D, self.openGLESImageProperties.textureID)
    gl\glTexParameterf(GL10.GL_TEXTURE_2D, GL10.GL_TEXTURE_MIN_FILTER, GL10.GL_NEAREST)
    gl\glTexParameterf(GL10.GL_TEXTURE_2D, GL10.GL_TEXTURE_WRAP_S, GL10.GL_CLAMP_TO_EDGE)
    gl\glTexParameterf(GL10.GL_TEXTURE_2D, GL10.GL_TEXTURE_WRAP_T, GL10.GL_CLAMP_TO_EDGE)
    return true
  return false
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GL10'))
  java_overload(OpenGLESImage, 'initTexture', 1, jm_fn_5, 'ClassOrInterfaceType:GL10')
OpenGLESImage.drawRegion = (gl, viewHeight, x_src, y_src, width, height, x, y, z) =>
  x_src = x_src + 0.0
  y_src = y_src + 0.0
  width = width + 0.0
  height = height + 0.0
  return
do
  jm_fn_6 = (java_a1, java_a2, java_a3, java_a4, java_a5, java_a6, java_a7, java_a8, java_a9) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GL10')) and type(java_a2) == 'number' and type(java_a3) == 'number' and type(java_a4) == 'number' and type(java_a5) == 'number' and type(java_a6) == 'number' and type(java_a7) == 'number' and type(java_a8) == 'number' and type(java_a9) == 'number'
  java_overload(OpenGLESImage, 'drawRegion', 9, jm_fn_6, 'ClassOrInterfaceType:GL10,INT:,FLOAT:,FLOAT:,FLOAT:,FLOAT:,INT:,INT:,INT:')
OpenGLESImage.draw = (gl, x, y, z) =>
  return
do
  jm_fn_7 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GL10')) and type(java_a2) == 'number' and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(OpenGLESImage, 'draw', 4, jm_fn_7, 'ClassOrInterfaceType:GL10,INT:,INT:,INT:')
OpenGLESImage.getType = =>
  return OpenGLESImage.TYPE
java_overload(OpenGLESImage, 'getType', 0, nil, '')
OpenGLESImage.toString = =>
  graphicsStrings = GraphicsStrings.getInstance()
  return require('allbinary_java').to_string(StringMaker.new()\append(self\getName())\append(tostring(Image))\append(graphicsStrings.OPACITY)\appendfloat(self.openGLESImageProperties.alphaf))
java_overload(OpenGLESImage, 'toString', 0, nil, '')
OpenGLESImage.__tostring = (self) ->
  return self\toString()
OpenGLESImage.NULL_OPENGL_IMAGE = OpenGLESImage.new(NullImage.NULL_IMAGE, PlatformBitmapBaseFactory.NULL_PLATFORM_BITMAP_BASE_FACTORY, PlatformTextureBaseFactory.NULL_PLATFORM_TEXTURE_BASE_FACTORY)
OpenGLESImage.texture2dList = BasicArrayListD.new()
OpenGLESImage.TYPE = 4
return OpenGLESImage

