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
-- package org.allbinary.image.opengles
OpenGLESImageProperties = {}
package.loaded['org.allbinary.image.opengles.OpenGLESImageProperties'] = OpenGLESImageProperties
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
OpenGLESImageProperties.__index = OpenGLESImageProperties
OpenGLESImageProperties.className = 'OpenGLESImageProperties'
OpenGLESImageProperties.javaClassName = 'org.allbinary.image.opengles.OpenGLESImageProperties'
OpenGLESImageProperties._init_fields = =>
  self.textureID = -1
  self.scaleX = 1.0
  self.scaleY = 1.0
  self.scaleX2 = 1.0
  self.scaleY2 = 1.0
  if self.angle == nil
    self.angle = 0
  self.redf = 1.0
  self.greenf = 1.0
  self.bluef = 1.0
  if self.alphaf == nil
    self.alphaf = 0.0
  return
OpenGLESImageProperties._jinit = (self) ->
  OpenGLESImageProperties._init_fields(self)
  return self
OpenGLESImageProperties.new = ->
  return OpenGLESImageProperties._jinit(setmetatable({}, OpenGLESImageProperties))
return OpenGLESImageProperties

