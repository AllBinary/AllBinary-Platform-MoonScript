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
-- package org.allbinary.animation
RotationAnimationFactory = {}
package.loaded['org.allbinary.animation.RotationAnimationFactory'] = RotationAnimationFactory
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
GameConfigurationCentral = java_lazy('org.allbinary.game.configuration.GameConfigurationCentral')
AngleFactory = java_lazy('org.allbinary.math.AngleFactory')
AngleInfo = java_lazy('org.allbinary.math.AngleInfo')
ScaleProperties = java_lazy('org.allbinary.media.ScaleProperties')
AnimationInterfaceFactoryInterface = require('org.allbinary.animation.AnimationInterfaceFactoryInterface')
ProceduralAnimationInterfaceFactoryInterface = require('org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface')
Animation = java_lazy('org.allbinary.animation.Animation')
AnimationBehavior = java_lazy('org.allbinary.animation.AnimationBehavior')
NullRotationAnimation = java_lazy('org.allbinary.animation.NullRotationAnimation')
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
RotationAnimationFactory.__index = RotationAnimationFactory
RotationAnimationFactory.className = 'RotationAnimationFactory'
RotationAnimationFactory.javaClassName = 'org.allbinary.animation.RotationAnimationFactory'
RotationAnimationFactory.java_implements = ' AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface '
RotationAnimationFactory.java_interfaces = ->
  return {AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface}
RotationAnimationFactory._init_fields = =>
  if self.totalAngle == nil
    self.totalAngle = 0
  if self.angleIncrement == nil
    self.angleIncrement = 0
  return
RotationAnimationFactory.createFactory = ->
  totalAngle = AngleFactory.getInstance().TOTAL_ANGLE
  return RotationAnimationFactory.new(totalAngle, java_int((totalAngle / GameConfigurationCentral.getInstance()\getGameControlFidelity())))
RotationAnimationFactory._jinit = (self, totalAngle, angleIncrement) ->
  RotationAnimationFactory._init_fields(self)
  self.totalAngle = totalAngle
  self.angleIncrement = angleIncrement
  return self
RotationAnimationFactory.new = (...) ->
  self = setmetatable({}, RotationAnimationFactory)
  RotationAnimationFactory._jinit(self, ...)
  return self
RotationAnimationFactory.getInstance = (instanceId) =>
  return NullRotationAnimation.createTotalAngle(AngleInfo.getInstance(self.angleIncrement), self.totalAngle, AnimationBehavior.getInstance())
RotationAnimationFactory.getInstanceAnimation = (animationInterface) =>
  return NullRotationAnimation.createTotalAngle(AngleInfo.getInstance(self.angleIncrement), self.totalAngle, AnimationBehavior.getInstance())
RotationAnimationFactory.setInitialScale = (scaleProperties) =>
  return
return RotationAnimationFactory

