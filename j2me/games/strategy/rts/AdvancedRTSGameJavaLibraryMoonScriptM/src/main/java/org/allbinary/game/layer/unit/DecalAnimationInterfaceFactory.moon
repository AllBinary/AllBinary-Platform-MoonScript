-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2006 AllBinary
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
-- package org.allbinary.game.layer.unit
DecalAnimationInterfaceFactory = {}
package.loaded['org.allbinary.game.layer.unit.DecalAnimationInterfaceFactory'] = DecalAnimationInterfaceFactory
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
BasicGameResources = java_lazy('org.allbinary.game.layer.resources.BasicGameResources')
AnimationInterfaceFactoryInterface = java_lazy('org.allbinary.animation.AnimationInterfaceFactoryInterface')
FeaturedAnimationInterfaceFactoryInterfaceFactory = java_lazy('org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory')
NullRotationAnimationFactory = java_lazy('org.allbinary.animation.NullRotationAnimationFactory')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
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
DecalAnimationInterfaceFactory.__index = DecalAnimationInterfaceFactory
DecalAnimationInterfaceFactory.className = 'DecalAnimationInterfaceFactory'
DecalAnimationInterfaceFactory.javaClassName = 'org.allbinary.game.layer.unit.DecalAnimationInterfaceFactory'
DecalAnimationInterfaceFactory._jinit = (self) ->
  return self
DecalAnimationInterfaceFactory.new = ->
  return DecalAnimationInterfaceFactory._jinit(setmetatable({}, DecalAnimationInterfaceFactory))
DecalAnimationInterfaceFactory.getInstance = ->
  return DecalAnimationInterfaceFactory.instance_f
DecalAnimationInterfaceFactory.getAnimationFactory = (basicGameResources, basicColor) =>
  animationInterfaceFactoryInterface = nil
  if rawequal(basicColor, BasicColorFactory.getInstance().RED)
    animationInterfaceFactoryInterface = FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance()\get(basicGameResources.RESOURCE)
  else
    animationInterfaceFactoryInterface = NullRotationAnimationFactory.getFactoryInstance()
  return animationInterfaceFactoryInterface
DecalAnimationInterfaceFactory.instance_f = DecalAnimationInterfaceFactory.new()
return DecalAnimationInterfaceFactory

