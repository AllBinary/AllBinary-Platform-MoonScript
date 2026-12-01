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
OpenGLFeatureUtil = {}
package.loaded['org.allbinary.graphics.opengles.OpenGLFeatureUtil'] = OpenGLFeatureUtil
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
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
OpenGLConfiguration = java_lazy('org.allbinary.graphics.opengles.OpenGLConfiguration')
OpenGLFeatureFactory = java_lazy('org.allbinary.graphics.opengles.OpenGLFeatureFactory')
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
OpenGLFeatureUtil.__index = OpenGLFeatureUtil
OpenGLFeatureUtil.className = 'OpenGLFeatureUtil'
OpenGLFeatureUtil.javaClassName = 'org.allbinary.graphics.opengles.OpenGLFeatureUtil'
OpenGLFeatureUtil._init_fields = =>
  if self.anyThreed == nil
    self.anyThreed = false
  return
OpenGLFeatureUtil.getInstance = ->
  return OpenGLFeatureUtil.instance_f
OpenGLFeatureUtil._jinit = (self) ->
  OpenGLFeatureUtil._init_fields(self)
  openGLConfiguration = OpenGLConfiguration.getInstance()
  features = Features.getInstance()
  openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
  self.anyThreed = openGLConfiguration\isOpenGL() and (features\isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) or features\isFeature(openGLFeatureFactory.OPENGL_3D))
  return self
OpenGLFeatureUtil.new = (...) ->
  self = setmetatable({}, OpenGLFeatureUtil)
  OpenGLFeatureUtil._jinit(self, ...)
  return self
OpenGLFeatureUtil.isAnyThreed = =>
  return self.anyThreed
OpenGLFeatureUtil.instance_f = OpenGLFeatureUtil.new()
return OpenGLFeatureUtil

