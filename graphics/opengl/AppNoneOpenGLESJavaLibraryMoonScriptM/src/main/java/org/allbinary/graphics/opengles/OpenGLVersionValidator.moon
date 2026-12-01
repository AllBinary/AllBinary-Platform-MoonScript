-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2025 AllBinary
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
OpenGLVersionValidator = {}
package.loaded['org.allbinary.graphics.opengles.OpenGLVersionValidator'] = OpenGLVersionValidator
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
ShaderComposite = java_lazy('org.allbinary.graphics.opengles.shader.ShaderComposite')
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
OpenGLVersionValidator.__index = OpenGLVersionValidator
OpenGLVersionValidator.className = 'OpenGLVersionValidator'
OpenGLVersionValidator.javaClassName = 'org.allbinary.graphics.opengles.OpenGLVersionValidator'
OpenGLVersionValidator._init_fields = =>
  self.EGL_CONTEXT_CLIENT_VERSION_VALUE = -1
  return
OpenGLVersionValidator._jinit = (self) ->
  OpenGLVersionValidator._init_fields(self)
  return self
OpenGLVersionValidator.new = ->
  return OpenGLVersionValidator._jinit(setmetatable({}, OpenGLVersionValidator))
OpenGLVersionValidator.getInstance = ->
  return OpenGLVersionValidator.instance_f
OpenGLVersionValidator.isGL31OrHigher = =>
  return false
OpenGLVersionValidator.isAvailable = (glVersionRequired) =>
  return false
OpenGLVersionValidator.setShaderComposite = (shaderComposite, anyType) =>
  return
OpenGLVersionValidator.instance_f = OpenGLVersionValidator.new()
return OpenGLVersionValidator

