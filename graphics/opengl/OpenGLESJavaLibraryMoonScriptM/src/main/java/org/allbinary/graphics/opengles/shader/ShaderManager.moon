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
-- package org.allbinary.graphics.opengles.shader
ShaderManager = {}
package.loaded['org.allbinary.graphics.opengles.shader.ShaderManager'] = ShaderManager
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
GL10 = java_lazy('javax.microedition.khronos.opengles.GL10')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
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
ShaderManager.__index = ShaderManager
ShaderManager.className = 'ShaderManager'
ShaderManager.javaClassName = 'org.allbinary.graphics.opengles.shader.ShaderManager'
ShaderManager._init_fields = =>
  self.commonStrings = CommonStrings.getInstance()
  self.LOAD_SHADER = 'loadShader'
  self.__VERSION__ = '__VERSION__'
  if self.GL_VERTEX_SHADER == nil
    self.GL_VERTEX_SHADER = 0
  if self.GL_FRAGMENT_SHADER == nil
    self.GL_FRAGMENT_SHADER = 0
  return
ShaderManager.getInstance = ->
  return ShaderManager.instance_f
ShaderManager._jinit = (self, GL_VERTEX_SHADER, GL_FRAGMENT_SHADER) ->
  ShaderManager._init_fields(self)
  self.GL_VERTEX_SHADER = GL_VERTEX_SHADER
  self.GL_FRAGMENT_SHADER = GL_FRAGMENT_SHADER
  return self
ShaderManager.new = (...) ->
  self = setmetatable({}, ShaderManager)
  ShaderManager._jinit(self, ...)
  return self
ShaderManager.load = (gl, resource, shaderAsStringArray, shaderType) =>
  return -1
ShaderManager.loadShader = (gl, resource, stringList, shaderType) =>
  return -1
ShaderManager.instance_f = ShaderManager.new(-1, -1)
return ShaderManager

