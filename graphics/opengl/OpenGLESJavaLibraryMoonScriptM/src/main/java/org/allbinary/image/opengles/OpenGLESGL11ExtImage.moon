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
OpenGLESGL11ExtImage = {}
package.loaded['org.allbinary.image.opengles.OpenGLESGL11ExtImage'] = OpenGLESGL11ExtImage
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
GL = java_lazy('javax.microedition.khronos.opengles.GL')
GL10 = java_lazy('javax.microedition.khronos.opengles.GL10')
GL11 = java_lazy('javax.microedition.khronos.opengles.GL11')
GL11Ext = java_lazy('javax.microedition.khronos.opengles.GL11Ext')
Image = java_lazy('javax.microedition.lcdui.Image')
DisplayInfoSingleton = java_lazy('org.allbinary.graphics.displayable.DisplayInfoSingleton')
DisplayChangeEvent = java_lazy('org.allbinary.graphics.displayable.event.DisplayChangeEvent')
OpenGLLogUtil = java_lazy('org.allbinary.graphics.opengles.OpenGLLogUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
PlatformBitmapBaseFactory = java_lazy('org.allbinary.platform.graphics.PlatformBitmapBaseFactory')
PlatformTextureBaseFactory = java_lazy('org.allbinary.platform.opengles.PlatformTextureBaseFactory')
OpenGLESImage = require('org.allbinary.image.opengles.OpenGLESImage')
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
local java_super
java_super = (class_jm, name, count) ->
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method != nil
      return method
    method = rawget(current, name)
    if method != nil and method != rawget(current, name .. '__jdispatcher')
      return method
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  return class_jm[name]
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
OpenGLESGL11ExtImage.__index = OpenGLESGL11ExtImage
OpenGLESGL11ExtImage.className = 'OpenGLESGL11ExtImage'
OpenGLESGL11ExtImage.javaClassName = 'org.allbinary.image.opengles.OpenGLESGL11ExtImage'
setmetatable(OpenGLESGL11ExtImage, {__index: OpenGLESImage})
OpenGLESGL11ExtImage._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.a == nil
    self.a = 0
  if self.rectangle == nil
    self.rectangle = nil
  return
OpenGLESGL11ExtImage._jinit = (self, image, bitmapFactory, textureFactory) ->
  java_super_init(OpenGLESImage, self, image, bitmapFactory, textureFactory)
  OpenGLESGL11ExtImage._init_fields(self)
  self\onDisplayChangeEvent(DisplayInfoSingleton.getInstance().displayChangeEvent)
  self.rectangle = {jt: 'I', 0, self\getHeight(), self\getWidth(), -self\getHeight()}
  return self
OpenGLESGL11ExtImage.new = (...) ->
  self = setmetatable({}, OpenGLESGL11ExtImage)
  OpenGLESGL11ExtImage._jinit(self, ...)
  return self
OpenGLESGL11ExtImage.onDisplayChangeEvent = (displayChangeEvent) =>
  jm_fn_3 = ->
    self.logUtil\putF(self.commonStrings.START, self, 'onResize')
    self.a = DisplayInfoSingleton.getInstance()\getLastHeight() - self\getHeight()
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'onResize', e)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'DisplayChangeEvent'))
  java_overload(OpenGLESGL11ExtImage, 'onDisplayChangeEvent', 1, jm_fn_4)
OpenGLESGL11ExtImage.set = (gl) =>
  self\onDisplayChangeEvent(DisplayInfoSingleton.getInstance().displayChangeEvent)
  gl11 = gl
  if java_super(OpenGLESImage, 'initTexture', 1)(self, gl11)
    self.textureFactory\load(gl11, GL10.GL_TEXTURE_2D, 0, self, 0, true)
    gl11\glTexParameteriv(GL10.GL_TEXTURE_2D, GL11Ext.GL_TEXTURE_CROP_RECT_OES, self.rectangle, 0)
    gl11\glDisable(GL10.GL_TEXTURE_2D)
    OpenGLLogUtil.getInstance()\logError(gl11, self)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GL'))
  java_overload(OpenGLESGL11ExtImage, 'set', 1, jm_fn_5)
OpenGLESGL11ExtImage.draw = (gl, x, y, z) =>
  gl\glEnable(GL10.GL_TEXTURE_2D)
  gl\glBindTexture(GL10.GL_TEXTURE_2D, self.openGLESImageProperties.textureID)
  gl11Ext = gl
  gl11Ext\glDrawTexfOES((x + 0.0), ((self.a - y) + 0.0), (z + 0.0), (self\getWidth() + 0.0), (self\getHeight() + 0.0))
  gl\glDisable(GL10.GL_TEXTURE_2D)
  return
do
  jm_fn_6 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GL10')) and type(java_a2) == 'number' and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(OpenGLESGL11ExtImage, 'draw', 4, jm_fn_6)
return OpenGLESGL11ExtImage

