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
-- package org.allbinary.animation.compound
CompoundAnimationInterfaceFactory = {}
package.loaded['org.allbinary.animation.compound.CompoundAnimationInterfaceFactory'] = CompoundAnimationInterfaceFactory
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
AnimationBehaviorFactory = java_lazy('org.allbinary.animation.AnimationBehaviorFactory')
AnimationInterfaceFactoryInterface = java_lazy('org.allbinary.animation.AnimationInterfaceFactoryInterface')
NullAnimationFactory = java_lazy('org.allbinary.animation.NullAnimationFactory')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
ScaleProperties = java_lazy('org.allbinary.media.ScaleProperties')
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
CompoundAnimationInterfaceFactory.__index = CompoundAnimationInterfaceFactory
CompoundAnimationInterfaceFactory.className = 'CompoundAnimationInterfaceFactory'
CompoundAnimationInterfaceFactory.javaClassName = 'org.allbinary.animation.compound.CompoundAnimationInterfaceFactory'
CompoundAnimationInterfaceFactory.java_implements = ' AnimationInterfaceFactoryInterface '
CompoundAnimationInterfaceFactory.java_interfaces = ->
  return {AnimationInterfaceFactoryInterface}
CompoundAnimationInterfaceFactory._init_fields = =>
  if self.basicAnimationInterfaceFactoryInterfaceArrayP == nil
    self.basicAnimationInterfaceFactoryInterfaceArrayP = nil
  if self.animationBehaviorFactory == nil
    self.animationBehaviorFactory = nil
  return
CompoundAnimationInterfaceFactory._jinit = (self, basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory) ->
  CompoundAnimationInterfaceFactory._init_fields(self)
  self.basicAnimationInterfaceFactoryInterfaceArrayP = basicAnimationInterfaceFactoryInterfaceArray
  self.animationBehaviorFactory = animationBehaviorFactory
  return self
CompoundAnimationInterfaceFactory.new = (...) ->
  self = setmetatable({}, CompoundAnimationInterfaceFactory)
  CompoundAnimationInterfaceFactory._jinit(self, ...)
  return self
CompoundAnimationInterfaceFactory.getInstance = (instanceId) =>
  size = (self.basicAnimationInterfaceFactoryInterfaceArrayP.n or (#self.basicAnimationInterfaceFactoryInterfaceArrayP))
  animationInterfaceArray = self\createArray(size)
  for index = 0, size - 1
    animationInterfaceArray[index + 1] = self.basicAnimationInterfaceFactoryInterfaceArrayP[index + 1]\getInstance(instanceId)
  return self\createAnimation(animationInterfaceArray)
CompoundAnimationInterfaceFactory.createArray = (size) =>
  return NullAnimationFactory.getFactoryInstance().EMPTY_ARRAY
CompoundAnimationInterfaceFactory.createAnimation = (animationInterfaceArray) =>
  return NullAnimationFactory.getFactoryInstance()\getInstance(0)
CompoundAnimationInterfaceFactory.getBasicAnimationInterfaceFactoryInterfaceArray = =>
  return self.basicAnimationInterfaceFactoryInterfaceArrayP
CompoundAnimationInterfaceFactory.setInitialScale = (scaleProperties) =>
  size = (self.basicAnimationInterfaceFactoryInterfaceArrayP.n or (#self.basicAnimationInterfaceFactoryInterfaceArrayP))
  for index = 0, size - 1
    self.basicAnimationInterfaceFactoryInterfaceArrayP[index + 1]\setInitialScale(scaleProperties)
  return
return CompoundAnimationInterfaceFactory

