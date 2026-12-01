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
OpenGLOptions = {}
package.loaded['org.allbinary.graphics.opengles.OpenGLOptions'] = OpenGLOptions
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
GameFeatureChoiceGroups = java_lazy('org.allbinary.game.configuration.feature.GameFeatureChoiceGroups')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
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
OpenGLOptions.__index = OpenGLOptions
OpenGLOptions.className = 'OpenGLOptions'
OpenGLOptions.javaClassName = 'org.allbinary.graphics.opengles.OpenGLOptions'
OpenGLOptions._jinit = (self) ->
  return self
OpenGLOptions.new = ->
  return OpenGLOptions._jinit(setmetatable({}, OpenGLOptions))
OpenGLOptions.init = =>
  openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
  if Features.getInstance()\isFeature(openGLFeatureFactory.OPENGL_OPTIONS)
    openGLMultipleList = BasicArrayListD.new()
    openGLMultipleList\add(openGLFeatureFactory.OPENGL)
    GameFeatureChoiceGroups.getMultipleInstance()\add('OpenGL (Complete Restart)', openGLMultipleList)
    openGLVersionSelectorMultipleList = BasicArrayListD.new()
    openGLVersionSelectorMultipleList\add(openGLFeatureFactory.OPENGL_AUTO_SELECT)
    openGLVersionSelectorMultipleList\add(openGLFeatureFactory.OPENGL_MINIMUM)
    GameFeatureChoiceGroups.getExclusiveInstance()\add('OpenGL Version Selector', openGLVersionSelectorMultipleList)
    openGLImageColorMultipleList = BasicArrayListD.new()
    openGLImageColorMultipleList\add(openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)
    openGLImageColorMultipleList\add(openGLFeatureFactory.IMAGE_COLOR_DEPTH_8888)
    GameFeatureChoiceGroups.getExclusiveInstance()\add('OpenGL Image Color RGBA', openGLImageColorMultipleList)
  return
return OpenGLOptions

