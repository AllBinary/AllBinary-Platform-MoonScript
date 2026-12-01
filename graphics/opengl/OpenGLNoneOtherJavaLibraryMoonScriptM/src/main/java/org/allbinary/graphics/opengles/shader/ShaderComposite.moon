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
ShaderComposite = {}
package.loaded['org.allbinary.graphics.opengles.shader.ShaderComposite'] = ShaderComposite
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
NullOpenGLProcessorFactory = java_lazy('org.allbinary.graphics.opengles.NullOpenGLProcessorFactory')
OpenGLProcessor = java_lazy('org.allbinary.graphics.opengles.OpenGLProcessor')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CompositeShaderUpdater = java_lazy('org.allbinary.graphics.opengles.shader.CompositeShaderUpdater')
ModelViewProjection = java_lazy('org.allbinary.graphics.opengles.shader.ModelViewProjection')
NullOpenGLTextureProcessor = java_lazy('org.allbinary.graphics.opengles.shader.NullOpenGLTextureProcessor')
OpenGLObject3dProcessor = java_lazy('org.allbinary.graphics.opengles.shader.OpenGLObject3dProcessor')
Shader = java_lazy('org.allbinary.graphics.opengles.shader.Shader')
ShaderInitializer = java_lazy('org.allbinary.graphics.opengles.shader.ShaderInitializer')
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
ShaderComposite.__index = ShaderComposite
ShaderComposite.className = 'ShaderComposite'
ShaderComposite.javaClassName = 'org.allbinary.graphics.opengles.shader.ShaderComposite'
ShaderComposite._init_fields = =>
  if self.disableProgramShaderOpenGLProcessor == nil
    self.disableProgramShaderOpenGLProcessor = nil
  if self.requiresOpenGLVersion == nil
    self.requiresOpenGLVersion = nil
  if self.shaderArray == nil
    self.shaderArray = nil
  if self.shaderInitializer == nil
    self.shaderInitializer = nil
  if self.compositeShaderUpdater == nil
    self.compositeShaderUpdater = nil
  if self.modelViewProjection == nil
    self.modelViewProjection = nil
  if self.colorOpenGLProcessor == nil
    self.colorOpenGLProcessor = nil
  if self.vertexOpenGLProcessor == nil
    self.vertexOpenGLProcessor = nil
  self.useProgramShaderOpenGLProcessor = NullOpenGLProcessorFactory.getInstance()
  self.shaderMatrixOpenGLProcessor = NullOpenGLProcessorFactory.getInstance()
  self.colorEnableVertexAttribArrayOpenGLProcessor = NullOpenGLProcessorFactory.getInstance()
  self.normalEnableVertexAttribArrayOpenGLProcessor = NullOpenGLProcessorFactory.getInstance()
  self.vertexEnableVertexAttribArrayOpenGLProcessor = NullOpenGLProcessorFactory.getInstance()
  self.textureEnableVertexAttribArrayOpenGLProcessor = NullOpenGLProcessorFactory.getInstance()
  self.colorDisableVertexAttribArrayOpenGLProcessor = NullOpenGLProcessorFactory.getInstance()
  self.normalDisableVertexAttribArrayOpenGLProcessor = NullOpenGLProcessorFactory.getInstance()
  self.vertexDisableVertexAttribArrayOpenGLProcessor = NullOpenGLProcessorFactory.getInstance()
  self.textureDisableVertexAttribArrayOpenGLProcessor = NullOpenGLProcessorFactory.getInstance()
  self.uniformLightPositionOpenGLProcessor = NullOpenGLTextureProcessor.getInstance()
  self.uniformLightColorOpenGLProcessor = NullOpenGLTextureProcessor.getInstance()
  self.uniformCameraPositionOpenGLProcessor = NullOpenGLTextureProcessor.getInstance()
  self.uniformTextureUnitOpenGLProcessor = NullOpenGLTextureProcessor.getInstance()
  if self.programHandle == nil
    self.programHandle = 0
  return
ShaderComposite._jinit = (self, requiresOpenGLVersion, shaderArray, compositeShaderUpdater, shaderInitializer, modelViewProjection, colorOpenGLProcessor, vertexOpenGLProcessor, disableProgramShaderOpenGLProcessor) ->
  ShaderComposite._init_fields(self)
  self.requiresOpenGLVersion = requiresOpenGLVersion
  self.shaderArray = shaderArray
  self.shaderInitializer = shaderInitializer
  self.compositeShaderUpdater = compositeShaderUpdater
  self.modelViewProjection = modelViewProjection
  self.colorOpenGLProcessor = colorOpenGLProcessor
  self.vertexOpenGLProcessor = vertexOpenGLProcessor
  self.disableProgramShaderOpenGLProcessor = disableProgramShaderOpenGLProcessor
  return self
ShaderComposite.new = (...) ->
  self = setmetatable({}, ShaderComposite)
  ShaderComposite._jinit(self, ...)
  return self
ShaderComposite.init = (gl) =>
  self.programHandle = self.shaderInitializer\init(gl, self.shaderArray, StringUtil.getInstance()\getArrayInstance())
  return
return ShaderComposite

