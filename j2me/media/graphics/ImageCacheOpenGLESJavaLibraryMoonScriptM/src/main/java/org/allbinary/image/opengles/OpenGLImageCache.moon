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
java_overload = (class_jm, name, count, test) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  typed = (self, ...) ->
    if test == nil or test(...)
      return override(self, ...)
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return override(self, ...)
    return inherited(self, ...)
  class_jm[mangled] = typed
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
OpenGLImageCache.__index = OpenGLImageCache
OpenGLImageCache.className = 'OpenGLImageCache'
OpenGLImageCache.javaClassName = 'org.allbinary.image.opengles.OpenGLImageCache'
setmetatable(OpenGLImageCache, {__index: ImageCache})
OpenGLImageCache._init_fields = =>
  self.imageCache = ImageCacheFactory.getInstance()
  self.preResourceImageUtil = PreResourceImageUtil.getInstance()
  self.gl = NullGL10.NULL_GL10
  self.lock = SynchObject.new()
  self.list = BasicArrayListD.new()
  self.renderer = AllBinaryRendererBase3.new()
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
  self.renderer = renderer
  return
java_overload(OpenGLImageCache, 'addListener', 1)
OpenGLImageCache.update = (gl) =>
  self.gl = gl
  do
    for index = self.list\size() - 1, 0, -1
      openGLESImage = (self.list.objectArray[index + 1])
      if not rawequal(openGLESImage, OpenGLESImage.NULL_OPENGL_IMAGE)
        openGLESImage\set(gl)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GL10'))
  java_overload(OpenGLImageCache, 'update', 1, jm_fn_4)
OpenGLImageCache.createImage = (caller, width, height) =>
  textureSize = width
  if height > width
    textureSize = height
  while not rawequal((math.fmod(textureSize, 4)), 0)
    textureSize = textureSize + 1
  width = textureSize
  height = textureSize
  image2 = self.imageCache\get(caller, width, height)
  image = self.preResourceImageUtil\encapsulate(image2)
  do
    if not rawequal(image, NullImage.NULL_IMAGE)
      self.list\add(image)
  return image
do
  jm_fn_5 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(OpenGLImageCache, 'createImage', 3, jm_fn_5)
OpenGLImageCache.createImageFromInputStream = (key, inputStream) =>
  cachedImage = self.imageCache\getWithKey(key)
  image = self.preResourceImageUtil\encapsulate(cachedImage)
  do
    if not rawequal(image, NullImage.NULL_IMAGE)
      self.list\add(image)
  return image
do
  jm_fn_6 = (java_a1, java_a2) ->
    return true and (java_a2 == nil or java_is(java_a2, 'InputStream'))
  java_overload(OpenGLImageCache, 'createImageFromInputStream', 2, jm_fn_6)
OpenGLImageCache.getGlP = =>
  return self.gl
java_overload(OpenGLImageCache, 'getGlP', 0)
OpenGLImageCache.init = (image) =>
  jm_fn_7 = ->
    do
      if self.list\contains(image)
        error(require('java.lang.RuntimeException').new(), 0)
      self.list\add(image)
    self.renderer\add(image)
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.INIT, e)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Image'))
  java_overload(OpenGLImageCache, 'init', 1, jm_fn_8)
return OpenGLImageCache

