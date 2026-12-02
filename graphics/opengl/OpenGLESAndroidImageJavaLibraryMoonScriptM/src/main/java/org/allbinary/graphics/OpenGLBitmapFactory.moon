-- Generated Code Do Not Modify
-- package org.allbinary.graphics
OpenGLBitmapFactory = {}
package.loaded['org.allbinary.graphics.OpenGLBitmapFactory'] = OpenGLBitmapFactory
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
Image = java_lazy('javax.microedition.lcdui.Image')
Bitmap = java_lazy('android.graphics.Bitmap')
BitmapFactory = java_lazy('android.graphics.BitmapFactory')
IOException = java_lazy('java.io.IOException')
PlatformBitmapBaseFactory = require('org.allbinary.platform.graphics.PlatformBitmapBaseFactory')
PlatformBitmapBase = java_lazy('org.allbinary.platform.graphics.PlatformBitmapBase')
AndroidImageInterface = java_lazy('org.microemu.android.device.AndroidImageInterface')
OpenGLBitmap = java_lazy('org.allbinary.graphics.OpenGLBitmap')
OpenGLBitmapConfig = java_lazy('org.allbinary.graphics.OpenGLBitmapConfig')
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
OpenGLBitmapFactory.__index = OpenGLBitmapFactory
OpenGLBitmapFactory.className = 'OpenGLBitmapFactory'
OpenGLBitmapFactory.javaClassName = 'org.allbinary.graphics.OpenGLBitmapFactory'
setmetatable(OpenGLBitmapFactory, {__index: PlatformBitmapBaseFactory})
OpenGLBitmapFactory._init_fields = =>
  self.ARGB_8888 = OpenGLBitmapConfig.new(Bitmap.Config.ARGB_8888)
  return
OpenGLBitmapFactory._jinit = (self) ->
  java_super_init(PlatformBitmapBaseFactory, self)
  OpenGLBitmapFactory._init_fields(self)
  return self
OpenGLBitmapFactory.new = ->
  return OpenGLBitmapFactory._jinit(setmetatable({}, OpenGLBitmapFactory))
OpenGLBitmapFactory.getInstance = ->
  return OpenGLBitmapFactory.instance_f
OpenGLBitmapFactory.createBitmap_j3 = (width, height, config) =>
  return OpenGLBitmap.new(Bitmap.createBitmap(width, height, config.bitmapConfig))
OpenGLBitmapFactory.decodeStream = (inputStream) =>
  return OpenGLBitmap.new(BitmapFactory.decodeStream(inputStream))
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'InputStream'))
  java_overload(OpenGLBitmapFactory, 'decodeStream', 1, jm_fn_3)
OpenGLBitmapFactory.createBitmap_j1 = (image) =>
  return OpenGLBitmap.new((image)\getBitmap())
OpenGLBitmapFactory.createBitmap = (...) =>
  count = select('#', ...)
  if count == 3
    return self\createBitmap_j3(...)
  if count == 1
    return self\createBitmap_j1(...)
  parent = getmetatable(OpenGLBitmapFactory).__index
  if parent.createBitmap
    return parent.createBitmap(self, ...)
  error('No method createBitmap takes ' .. count .. ' arguments')
  return
OpenGLBitmapFactory.createBitmap__jdispatcher = OpenGLBitmapFactory.createBitmap
OpenGLBitmapFactory.instance_f = OpenGLBitmapFactory.new()
return OpenGLBitmapFactory

