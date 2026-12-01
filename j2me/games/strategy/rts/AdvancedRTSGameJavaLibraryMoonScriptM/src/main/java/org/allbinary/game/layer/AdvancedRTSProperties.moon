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
-- package org.allbinary.game.layer
AdvancedRTSProperties = {}
package.loaded['org.allbinary.game.layer.AdvancedRTSProperties'] = AdvancedRTSProperties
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
NoShakeAnimationListener = java_lazy('org.allbinary.animation.transition.shake.NoShakeAnimationListener')
ShakeAnimationListener = java_lazy('org.allbinary.animation.transition.shake.ShakeAnimationListener')
ShakeAnimationListenerFactory = java_lazy('org.allbinary.animation.transition.shake.ShakeAnimationListenerFactory')
GameConfigurationCentral = java_lazy('org.allbinary.game.configuration.GameConfigurationCentral')
TickableInterface = java_lazy('org.allbinary.game.tick.TickableInterface')
AllBinaryNoVibration = java_lazy('org.allbinary.media.AllBinaryNoVibration')
AllBinaryVibration = java_lazy('org.allbinary.media.AllBinaryVibration')
AllBinaryVibrationME = java_lazy('org.allbinary.media.AllBinaryVibrationME')
WaypointBehaviorBase = java_lazy('org.allbinary.game.layer.WaypointBehaviorBase')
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
AdvancedRTSProperties.__index = AdvancedRTSProperties
AdvancedRTSProperties.className = 'AdvancedRTSProperties'
AdvancedRTSProperties.javaClassName = 'org.allbinary.game.layer.AdvancedRTSProperties'
AdvancedRTSProperties._init_fields = =>
  if self.shakeListener == nil
    self.shakeListener = nil
  if self.vibration == nil
    self.vibration = nil
  if self.duration == nil
    self.duration = 0
  if self.waypointBehaviorBase == nil
    self.waypointBehaviorBase = nil
  return
AdvancedRTSProperties.createPropertiesSimulated = ->
  return AdvancedRTSProperties.new(NoShakeAnimationListener.NO_SHAKE_ANIMATION_LISTENER, AllBinaryNoVibration.NO_VIBRATION, 0, WaypointBehaviorBase.new())
AdvancedRTSProperties.createProperties = ->
  return AdvancedRTSProperties.new(ShakeAnimationListenerFactory.getInstance(), AllBinaryVibration.getInstance(), require('allbinary_java').number_value(GameConfigurationCentral.getInstance().VIBRATION\getValue(), 'intValue') * 100, WaypointBehaviorBase.new())
AdvancedRTSProperties._jinit = (self, shakeListener, vibration, duration, waypointBehaviorBase) ->
  AdvancedRTSProperties._init_fields(self)
  self.shakeListener = shakeListener
  self.vibration = vibration
  self.duration = duration
  self.waypointBehaviorBase = waypointBehaviorBase
  return self
AdvancedRTSProperties.new = (...) ->
  self = setmetatable({}, AdvancedRTSProperties)
  AdvancedRTSProperties._jinit(self, ...)
  return self
return AdvancedRTSProperties

