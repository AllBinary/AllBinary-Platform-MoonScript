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
OpenGLImageCache = {}
package.loaded['org.allbinary.image.opengles.OpenGLImageCache'] = OpenGLImageCache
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
InputStream = java_lazy('java.io.InputStream')
GL10 = java_lazy('javax.microedition.khronos.opengles.GL10')
Image = java_lazy('javax.microedition.lcdui.Image')
NullImage = java_lazy('javax.microedition.lcdui.NullImage')
NullGL10 = java_lazy('org.allbinary.device.NullGL10')
AllBinaryRendererBase3 = java_lazy('org.allbinary.graphics.opengles.renderer.AllBinaryRendererBase3')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
ImageCache = require('org.allbinary.image.ImageCache')
ImageCacheFactory = java_lazy('org.allbinary.image.ImageCacheFactory')
PreResourceImageUtil = java_lazy('org.allbinary.image.PreResourceImageUtil')
SynchObject = java_lazy('org.allbinary.thread.SynchObject')
OpenGLESImage = java_lazy('org.allbinary.image.opengles.OpenGLESImage')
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
OpenGLImageCache.__index = OpenGLImageCache
OpenGLImageCache.className = 'OpenGLImageCache'
OpenGLImageCache.javaClassName = 'org.allbinary.image.opengles.OpenGLImageCache'
setmetatable(OpenGLImageCache, {__index: ImageCache})
OpenGLImageCache._init_fields = =>
  self.imageCache_pOpenGLImageCache = ImageCacheFactory.getInstance()
  self.preResourceImageUtil_pOpenGLImageCache = PreResourceImageUtil.getInstance()
  self.gl_pOpenGLImageCache = NullGL10.NULL_GL10
  self.lock_pOpenGLImageCache = SynchObject.new()
  self.list_pOpenGLImageCache = BasicArrayListD.new()
  self.renderer_pOpenGLImageCache = AllBinaryRendererBase3.new()
  return
OpenGLImageCache._jinit = (self) ->
  java_super_init(ImageCache, self)
  OpenGLImageCache._init_fields(self)
  return self
OpenGLImageCache.new = (...) ->
  self = setmetatable({}, OpenGLImageCache)
  OpenGLImageCache._jinit(self, ...)
  return self
OpenGLImageCache.addListener = (renderer) =>
  self.renderer_pOpenGLImageCache = renderer
  return
java_overload(OpenGLImageCache, 'addListener', 1, nil, 'ClassOrInterfaceType:Any')
OpenGLImageCache.update = (gl) =>
  self.gl_pOpenGLImageCache = gl
  do
    for index = self.list_pOpenGLImageCache\size() - 1, 0, -1
      openGLESImage = (self.list_pOpenGLImageCache.objectArray[index + 1])
      if not rawequal(openGLESImage, OpenGLESImage.NULL_OPENGL_IMAGE)
        openGLESImage\set(gl)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GL10'))
  java_overload(OpenGLImageCache, 'update', 1, jm_fn_4, 'ClassOrInterfaceType:GL10')
OpenGLImageCache.createImage = (caller, width, height) =>
  textureSize = width
  if height > width
    textureSize = height
  while not rawequal((java_fmod(textureSize, 4)), 0)
    textureSize = (((textureSize + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  width = textureSize
  height = textureSize
  image2 = self.imageCache_pOpenGLImageCache\get(caller, width, height)
  image = self.preResourceImageUtil_pOpenGLImageCache\encapsulate(image2)
  do
    if not rawequal(image, NullImage.NULL_IMAGE)
      self.list_pOpenGLImageCache\add(image)
  return image
do
  jm_fn_5 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(OpenGLImageCache, 'createImage', 3, jm_fn_5, 'ClassOrInterfaceType:String,INT:,INT:')
OpenGLImageCache.createImageFromInputStream = (key, inputStream) =>
  cachedImage = self.imageCache_pOpenGLImageCache\getWithKey(key)
  image = self.preResourceImageUtil_pOpenGLImageCache\encapsulate(cachedImage)
  do
    if not rawequal(image, NullImage.NULL_IMAGE)
      self.list_pOpenGLImageCache\add(image)
  return image
do
  jm_fn_6 = (java_a1, java_a2) ->
    return true and (java_a2 == nil or java_is(java_a2, 'InputStream'))
  java_overload(OpenGLImageCache, 'createImageFromInputStream', 2, jm_fn_6, 'ClassOrInterfaceType:Any,ClassOrInterfaceType:InputStream')
OpenGLImageCache.getGlP = =>
  return self.gl_pOpenGLImageCache
java_overload(OpenGLImageCache, 'getGlP', 0, nil, '')
OpenGLImageCache.init = (image) =>
  jm_fn_7 = ->
    do
      if self.list_pOpenGLImageCache\contains(image)
        error(require('java.lang.RuntimeException').new(), 0)
      self.list_pOpenGLImageCache\add(image)
    self.renderer_pOpenGLImageCache\add(image)
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.INIT, e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Image'))
  java_overload(OpenGLImageCache, 'init', 1, jm_fn_8, 'ClassOrInterfaceType:Image')
return OpenGLImageCache

