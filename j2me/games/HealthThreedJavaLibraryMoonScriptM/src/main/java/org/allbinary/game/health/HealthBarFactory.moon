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
HealthBarFactory = {}
package.loaded['org.allbinary.game.health.HealthBarFactory'] = HealthBarFactory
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
OpenGLFeatureUtil = java_lazy('org.allbinary.graphics.opengles.OpenGLFeatureUtil')
FeaturedAnimationInterfaceFactoryInterfaceFactory = java_lazy('org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
Health = java_lazy('org.allbinary.game.health.Health')
HealthBar = java_lazy('org.allbinary.game.health.HealthBar')
HealthBarAnimationInterfaceFactory = java_lazy('org.allbinary.game.health.HealthBarAnimationInterfaceFactory')
HealthBarTwodAnimation = java_lazy('org.allbinary.game.health.HealthBarTwodAnimation')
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
HealthBarFactory.__index = HealthBarFactory
HealthBarFactory.className = 'HealthBarFactory'
HealthBarFactory.javaClassName = 'org.allbinary.game.health.HealthBarFactory'
HealthBarFactory._jinit = (self) ->
  return self
HealthBarFactory.new = ->
  return HealthBarFactory._jinit(setmetatable({}, HealthBarFactory))
HealthBarFactory.getInstance = (layerInterface, healthInterface, location, direction) =>
  if OpenGLFeatureUtil.getInstance()\isAnyThreed()
    featuredAnimationInterfaceFactoryInterfaceFactory = FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance()
    healthBarAnimationInterfaceFactory = featuredAnimationInterfaceFactoryInterfaceFactory\get(Health.NAME)
    return HealthBar.new(layerInterface, healthInterface, healthBarAnimationInterfaceFactory\getInstanceByLocation(layerInterface, location), direction)
  else
    return HealthBar.new(layerInterface, healthInterface, HealthBarTwodAnimation.new(layerInterface, location), direction)
  return
return HealthBarFactory

