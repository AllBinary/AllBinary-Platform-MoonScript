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
-- package org.allbinary.canvas
SpecialMessageUtil = {}
package.loaded['org.allbinary.canvas.SpecialMessageUtil'] = SpecialMessageUtil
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
OpenGLFeatureFactory = java_lazy('org.allbinary.graphics.opengles.OpenGLFeatureFactory')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
Memory = java_lazy('org.allbinary.system.Memory')
GameStatisticsFactory = java_lazy('org.allbinary.canvas.GameStatisticsFactory')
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
SpecialMessageUtil.__index = SpecialMessageUtil
SpecialMessageUtil.className = 'SpecialMessageUtil'
SpecialMessageUtil.javaClassName = 'org.allbinary.canvas.SpecialMessageUtil'
SpecialMessageUtil._jinit = (self) ->
  return self
SpecialMessageUtil.new = ->
  return SpecialMessageUtil._jinit(setmetatable({}, SpecialMessageUtil))
SpecialMessageUtil.getInstance = ->
  return SpecialMessageUtil.SINGLETON
SpecialMessageUtil.get = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(Memory.getInfo())
  stringBuffer\append(CommonSeps.getInstance().SPACE)
  stringBuffer\append(tostring(GameStatisticsFactory.getInstance()))
  stringBuffer\append(CommonSeps.getInstance().SPACE)
  stringBuffer\append(' Option: ')
  if Features.getInstance()\isDefault(OpenGLFeatureFactory.getInstance().OPENGL_AUTO_SELECT)
    stringBuffer\append(OpenGLFeatureFactory.getInstance().OPENGL_AUTO_SELECT\getName())
  else
    stringBuffer\append(OpenGLFeatureFactory.getInstance().OPENGL_MINIMUM\getName())
  return tostring(stringBuffer)
SpecialMessageUtil.SINGLETON = SpecialMessageUtil.new()
return SpecialMessageUtil

