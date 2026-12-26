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
OpenGLFeatureFactory = {}
package.loaded['org.allbinary.graphics.opengles.OpenGLFeatureFactory'] = OpenGLFeatureFactory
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
OpenGLFeature = java_lazy('org.allbinary.graphics.opengles.OpenGLFeature')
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
OpenGLFeatureFactory.__index = OpenGLFeatureFactory
OpenGLFeatureFactory.className = 'OpenGLFeatureFactory'
OpenGLFeatureFactory.javaClassName = 'org.allbinary.graphics.opengles.OpenGLFeatureFactory'
OpenGLFeatureFactory._init_fields = =>
  self.OPENGL_OPTIONS = OpenGLFeature.new('OpenGL Options')
  self.OPENGL = OpenGLFeature.new('OpenGL')
  self.OPENGL_SURFACE_VIEW = OpenGLFeature.new('GLSurfaceView')
  self.OPENGL_2D = OpenGLFeature.new('OpenGL 2D')
  self.OPENGL_3D = OpenGLFeature.new('OpenGL 3D')
  self.OPENGL_2D_AND_3D = OpenGLFeature.new('OpenGL 2D/3D')
  self.OPENGL_AUTO_SELECT = OpenGLFeature.new('Auto Select')
  self.OPENGL_MINIMUM = OpenGLFeature.new('Minimum')
  self.OPENGL_AS_GAME_THREAD = OpenGLFeature.new('As game thread')
  self.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS = OpenGLFeature.new('As different threads')
  self.IMAGE_COLOR_DEPTH_4444 = OpenGLFeature.new('4444')
  self.IMAGE_COLOR_DEPTH_8888 = OpenGLFeature.new('8888')
  self.IMAGE_COLOR_DEPTH_565 = OpenGLFeature.new('565')
  self.OPENGL_COLOR_DEPTH_4444 = OpenGLFeature.new('4444')
  self.OPENGL_COLOR_DEPTH_8888 = OpenGLFeature.new('8888')
  self.OPENGL_COLOR_DEPTH_565 = OpenGLFeature.new('565')
  self.OPENGL_DRAW_TEXTURE = OpenGLFeature.new('GL_OES_draw_texture')
  self.OPENGL_VERTEX_BUFFER_OBJECT = OpenGLFeature.new('vertex_buffer_object')
  self.OPENGL_SIMPLE_OBJECT3D_PROCESSOR = OpenGLFeature.new('Simple Object3d Processor')
  self.OPENGL_COMPLEX_OBJECT3D_PROCESSOR = OpenGLFeature.new('Complex Object3d Processor')
  self.OPENGL_SIMPLE_TEXTURE_PROCESSOR = OpenGLFeature.new('Simple Texture Processor')
  self.OPENGL_COMPLEX_TEXTURE_PROCESSOR = OpenGLFeature.new('Complex Texture Processor')
  return
OpenGLFeatureFactory.getInstance = ->
  return OpenGLFeatureFactory.instance_f
OpenGLFeatureFactory._jinit = (self) ->
  OpenGLFeatureFactory._init_fields(self)
  return self
OpenGLFeatureFactory.new = (...) ->
  self = setmetatable({}, OpenGLFeatureFactory)
  OpenGLFeatureFactory._jinit(self, ...)
  return self
OpenGLFeatureFactory.instance_f = OpenGLFeatureFactory.new()
return OpenGLFeatureFactory

