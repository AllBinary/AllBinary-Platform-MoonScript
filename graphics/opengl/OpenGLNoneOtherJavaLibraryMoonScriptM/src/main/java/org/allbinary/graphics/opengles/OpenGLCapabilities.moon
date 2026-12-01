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
-- package org.allbinary.graphics.opengles
OpenGLCapabilities = {}
package.loaded['org.allbinary.graphics.opengles.OpenGLCapabilities'] = OpenGLCapabilities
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
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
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
OpenGLCapabilities.__index = OpenGLCapabilities
OpenGLCapabilities.className = 'OpenGLCapabilities'
OpenGLCapabilities.javaClassName = 'org.allbinary.graphics.opengles.OpenGLCapabilities'
OpenGLCapabilities._init_fields = =>
  self.CUSTOM_GL_SURFACE_VIEW = true
  self.VERSION_1_0 = '1.0'
  self.VERSION_1_1 = '1.1'
  self.VERSION_2_0 = '2.0'
  self.VERSION_3_0 = '3.0'
  self.VERSION_3_1 = '3.1'
  self.VERSION_3_2 = '3.2'
  self.VERSION_HIGHER_THAN_EXISTS = '999.999'
  self.glVersion = StringUtil.getInstance().EMPTY_STRING
  self.shaderVersion = 0
  self.glInstanceVersion = StringUtil.getInstance().EMPTY_STRING
  self.maxTextureSize = 64
  return
OpenGLCapabilities.getInstance = ->
  return OpenGLCapabilities.instance_f
OpenGLCapabilities._jinit = (self) ->
  OpenGLCapabilities._init_fields(self)
  return self
OpenGLCapabilities.new = (...) ->
  self = setmetatable({}, OpenGLCapabilities)
  OpenGLCapabilities._jinit(self, ...)
  return self
OpenGLCapabilities.isInitialized = =>
  return true
OpenGLCapabilities.initCapabilities = (gl) =>
  return
OpenGLCapabilities.isGlExtensionDrawTexture = =>
  return false
OpenGLCapabilities.getGlVersion = =>
  return self.glVersion
OpenGLCapabilities.isVertexBufferObjectSupport = =>
  return false
OpenGLCapabilities.isTextureSizeValid = (widthAndHeight) =>
  return true
OpenGLCapabilities.instance_f = OpenGLCapabilities.new()
return OpenGLCapabilities

