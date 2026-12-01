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
FullScreenUtil = {}
package.loaded['org.allbinary.canvas.FullScreenUtil'] = FullScreenUtil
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
MainFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.MainFeatureFactory')
CommandListener = java_lazy('javax.microedition.lcdui.CommandListener')
RunnableCanvas = java_lazy('org.allbinary.canvas.RunnableCanvas')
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
FullScreenUtil.__index = FullScreenUtil
FullScreenUtil.className = 'FullScreenUtil'
FullScreenUtil.javaClassName = 'org.allbinary.canvas.FullScreenUtil'
FullScreenUtil._jinit = (self) ->
  return self
FullScreenUtil.new = ->
  return FullScreenUtil._jinit(setmetatable({}, FullScreenUtil))
FullScreenUtil.getInstance = ->
  return FullScreenUtil.instance_f
FullScreenUtil.initOnRun = (fullScreenInterface, commandListener) =>
  (fullScreenInterface)\waitOnNotify(0)
  if not rawequal(commandListener, nil)
    self\init(fullScreenInterface)
  return
FullScreenUtil.init = (fullScreenInterface) =>
  mainFeatureFactory = MainFeatureFactory.getInstance()
  features = Features.getInstance()
  if features\isFeature(mainFeatureFactory.FULL_SCREEN)
    fullScreenInterface\setFullScreenMode(true)
  else
    fullScreenInterface\setFullScreenMode(false)
  return
FullScreenUtil.isScreenChange = (isFullScreen) =>
  mainFeatureFactory = MainFeatureFactory.getInstance()
  features = Features.getInstance()
  if not rawequal(features\isFeature(mainFeatureFactory.FULL_SCREEN), isFullScreen)
    return true
  return false
FullScreenUtil.isScreenChangeCanvas = (fullScreenInterface) =>
  return self\isScreenChange(fullScreenInterface\isFullScreenMode())
FullScreenUtil.instance_f = FullScreenUtil.new()
return FullScreenUtil

