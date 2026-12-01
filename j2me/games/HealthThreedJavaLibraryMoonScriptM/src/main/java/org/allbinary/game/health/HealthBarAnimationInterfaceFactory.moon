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
-- package org.allbinary.game.health
HealthBarAnimationInterfaceFactory = {}
package.loaded['org.allbinary.game.health.HealthBarAnimationInterfaceFactory'] = HealthBarAnimationInterfaceFactory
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
Animation = java_lazy('org.allbinary.animation.Animation')
AnimationInterfaceFactoryInterface = java_lazy('org.allbinary.animation.AnimationInterfaceFactoryInterface')
ProceduralAnimationInterfaceFactoryInterface = java_lazy('org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
ScaleProperties = java_lazy('org.allbinary.media.ScaleProperties')
HealthBarAnimation = java_lazy('org.allbinary.game.health.HealthBarAnimation')
HealthBarThreedAnimation = java_lazy('org.allbinary.game.health.HealthBarThreedAnimation')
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
HealthBarAnimationInterfaceFactory.__index = HealthBarAnimationInterfaceFactory
HealthBarAnimationInterfaceFactory.className = 'HealthBarAnimationInterfaceFactory'
HealthBarAnimationInterfaceFactory.javaClassName = 'org.allbinary.game.health.HealthBarAnimationInterfaceFactory'
HealthBarAnimationInterfaceFactory.java_implements = ' AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface '
HealthBarAnimationInterfaceFactory.java_interfaces = ->
  return {AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface}
HealthBarAnimationInterfaceFactory._jinit = (self) ->
  return self
HealthBarAnimationInterfaceFactory.new = (...) ->
  self = setmetatable({}, HealthBarAnimationInterfaceFactory)
  HealthBarAnimationInterfaceFactory._jinit(self, ...)
  return self
HealthBarAnimationInterfaceFactory.getInstanceByLocation = (layerInterface, location) =>
  return HealthBarThreedAnimation.new(layerInterface, location)
HealthBarAnimationInterfaceFactory.getInstance = (instanceId) =>
  return nil
HealthBarAnimationInterfaceFactory.getInstanceAnimation = (animationInterface) =>
  return nil
HealthBarAnimationInterfaceFactory.setInitialScale = (scaleProperties) =>
  return
return HealthBarAnimationInterfaceFactory

