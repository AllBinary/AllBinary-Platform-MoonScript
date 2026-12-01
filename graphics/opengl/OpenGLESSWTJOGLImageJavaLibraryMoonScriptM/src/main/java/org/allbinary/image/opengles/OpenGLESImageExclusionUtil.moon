-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2022 AllBinary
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
OpenGLESImageExclusionUtil = {}
package.loaded['org.allbinary.image.opengles.OpenGLESImageExclusionUtil'] = OpenGLESImageExclusionUtil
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
Image = java_lazy('javax.microedition.lcdui.Image')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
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
OpenGLESImageExclusionUtil.__index = OpenGLESImageExclusionUtil
OpenGLESImageExclusionUtil.className = 'OpenGLESImageExclusionUtil'
OpenGLESImageExclusionUtil.javaClassName = 'org.allbinary.image.opengles.OpenGLESImageExclusionUtil'
OpenGLESImageExclusionUtil._init_fields = =>
  self.EXCLUSION = 'font'
  self.list = BasicArrayListD.new()
  return
OpenGLESImageExclusionUtil.getInstance = ->
  return OpenGLESImageExclusionUtil.instance_f
OpenGLESImageExclusionUtil._jinit = (self) ->
  OpenGLESImageExclusionUtil._init_fields(self)
  return self
OpenGLESImageExclusionUtil.new = (...) ->
  self = setmetatable({}, OpenGLESImageExclusionUtil)
  OpenGLESImageExclusionUtil._jinit(self, ...)
  return self
OpenGLESImageExclusionUtil.isCustomScaling = (image) =>
  imageName = image\getName()
  isNormalScaling = rawequal(self.list\size(), 0) or (string.sub(imageName, 1, #self.EXCLUSION) == self.EXCLUSION)
  if isNormalScaling
    return false
  else
    size = self.list\size()
    name = nil
    for index = 0, size - 1
      name = self.list\get(index)
      if (string.sub(imageName, 1, #name) == name)
        isNormalScaling = true
  if isNormalScaling
    return false
  else
    return true
  return
OpenGLESImageExclusionUtil.instance_f = OpenGLESImageExclusionUtil.new()
return OpenGLESImageExclusionUtil

