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
-- package org.allbinary.input.motion.button
TouchScreenTypeFactory = {}
package.loaded['org.allbinary.input.motion.button.TouchScreenTypeFactory'] = TouchScreenTypeFactory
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
Activity = java_lazy('android.app.Activity')
Configuration = java_lazy('android.content.res.Configuration')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
TouchScreenFactory = java_lazy('org.allbinary.input.motion.button.TouchScreenFactory')
TouchScreenTypesFactory = java_lazy('org.allbinary.input.motion.button.TouchScreenTypesFactory')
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
TouchScreenTypeFactory.__index = TouchScreenTypeFactory
TouchScreenTypeFactory.className = 'TouchScreenTypeFactory'
TouchScreenTypeFactory.javaClassName = 'org.allbinary.input.motion.button.TouchScreenTypeFactory'
TouchScreenTypeFactory._jinit = (self) ->
  return self
TouchScreenTypeFactory.new = ->
  return TouchScreenTypeFactory._jinit(setmetatable({}, TouchScreenTypeFactory))
TouchScreenTypeFactory.getInstance = ->
  return TouchScreenTypeFactory.instance_f
TouchScreenTypeFactory.update = (activity) =>
  commonStrings = CommonStrings.getInstance()
  touchScreenFactory = TouchScreenFactory.getInstance()
  touchScreenTypesFactory = TouchScreenTypesFactory.getInstance()
  configuration = activity\getResources()\getConfiguration()
  touchScreen = configuration.touchscreen
  if rawequal(touchScreen, Configuration.TOUCHSCREEN_FINGER)
    touchScreenFactory\setTouchScreenType(touchScreenTypesFactory.FINGER)
    if not (touchScreenFactory\isTouch())
      PreLogUtil.put('Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it', self, commonStrings.PROCESS)
      touchScreenFactory\setTouch(true)
  elseif rawequal(touchScreen, Configuration.TOUCHSCREEN_STYLUS)
    touchScreenFactory\setTouchScreenType(touchScreenTypesFactory.STYLUS)
    if not (touchScreenFactory\isTouch())
      PreLogUtil.put('Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it', self, commonStrings.PROCESS)
      touchScreenFactory\setTouch(true)
  elseif rawequal(touchScreen, Configuration.TOUCHSCREEN_NOTOUCH)
    touchScreenFactory\setTouchScreenType(touchScreenTypesFactory.NOTOUCH)
  elseif rawequal(touchScreen, Configuration.TOUCHSCREEN_UNDEFINED)
    touchScreenFactory\setTouchScreenType(touchScreenTypesFactory.UNDEFINED)
  return
TouchScreenTypeFactory.instance_f = TouchScreenTypeFactory.new()
return TouchScreenTypeFactory

