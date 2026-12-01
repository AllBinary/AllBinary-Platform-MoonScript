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
-- package org.allbinary.game.displayable
RepaintBehavior = {}
package.loaded['org.allbinary.game.displayable.RepaintBehavior'] = RepaintBehavior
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
Canvas = java_lazy('javax.microedition.lcdui.Canvas')
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
DisplayInfoSingleton = java_lazy('org.allbinary.graphics.displayable.DisplayInfoSingleton')
OpenGLFeatureFactory = java_lazy('org.allbinary.graphics.opengles.OpenGLFeatureFactory')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
NullRunnable = java_lazy('org.allbinary.thread.NullRunnable')
RepaintRunnable = java_lazy('org.allbinary.game.displayable.RepaintRunnable')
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
RepaintBehavior.__index = RepaintBehavior
RepaintBehavior.className = 'RepaintBehavior'
RepaintBehavior.javaClassName = 'org.allbinary.game.displayable.RepaintBehavior'
RepaintBehavior._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.NAME = 'RepaintBehavior'
  return
RepaintBehavior._jinit = (self) ->
  RepaintBehavior._init_fields(self)
  return self
RepaintBehavior.new = ->
  return RepaintBehavior._jinit(setmetatable({}, RepaintBehavior))
RepaintBehavior.getInstance = ->
  return RepaintBehavior.instance_f
RepaintBehavior.repaint = (canvas) =>
  return
RepaintBehavior.onChangeRepaint = (canvas) =>
  features = Features.getInstance()
  openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
  if features\isFeature(openGLFeatureFactory.OPENGL)
    DisplayInfoSingleton.getInstance()\process()
  else
    thread = require('java.lang.Thread').new(RepaintRunnable.new(canvas), self.NAME)
    thread\start()
  return
RepaintBehavior.instance_f = RepaintBehavior.new()
return RepaintBehavior

