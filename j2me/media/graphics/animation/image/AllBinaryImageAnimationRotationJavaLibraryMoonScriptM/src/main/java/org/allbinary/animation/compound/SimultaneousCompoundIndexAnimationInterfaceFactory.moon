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
SimultaneousCompoundIndexAnimationInterfaceFactory = {}
package.loaded['org.allbinary.animation.compound.SimultaneousCompoundIndexAnimationInterfaceFactory'] = SimultaneousCompoundIndexAnimationInterfaceFactory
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
IndexedAnimation = java_lazy('org.allbinary.animation.IndexedAnimation')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
ScaleProperties = java_lazy('org.allbinary.media.ScaleProperties')
SimultaneousCompoundIndexAnimation = java_lazy('org.allbinary.animation.compound.SimultaneousCompoundIndexAnimation')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
SimultaneousCompoundIndexAnimationInterfaceFactory.__index = SimultaneousCompoundIndexAnimationInterfaceFactory
SimultaneousCompoundIndexAnimationInterfaceFactory.className = 'SimultaneousCompoundIndexAnimationInterfaceFactory'
SimultaneousCompoundIndexAnimationInterfaceFactory.javaClassName = 'org.allbinary.animation.compound.SimultaneousCompoundIndexAnimationInterfaceFactory'
SimultaneousCompoundIndexAnimationInterfaceFactory.java_implements = ' AnimationInterfaceFactoryInterface '
SimultaneousCompoundIndexAnimationInterfaceFactory.java_interfaces = ->
  return {AnimationInterfaceFactoryInterface}
SimultaneousCompoundIndexAnimationInterfaceFactory._init_fields = =>
  if self.basicAnimationInterfaceFactoryInterfaceArray == nil
    self.basicAnimationInterfaceFactoryInterfaceArray = nil
  if self.animationBehaviorFactory == nil
    self.animationBehaviorFactory = nil
  return
SimultaneousCompoundIndexAnimationInterfaceFactory._jinit = (self, basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory) ->
  SimultaneousCompoundIndexAnimationInterfaceFactory._init_fields(self)
  self.basicAnimationInterfaceFactoryInterfaceArray = basicAnimationInterfaceFactoryInterfaceArray
  self.animationBehaviorFactory = animationBehaviorFactory
  return self
SimultaneousCompoundIndexAnimationInterfaceFactory.new = (...) ->
  self = setmetatable({}, SimultaneousCompoundIndexAnimationInterfaceFactory)
  SimultaneousCompoundIndexAnimationInterfaceFactory._jinit(self, ...)
  return self
SimultaneousCompoundIndexAnimationInterfaceFactory.getInstance = (instanceId) =>
  size = (self.basicAnimationInterfaceFactoryInterfaceArray.n or (#self.basicAnimationInterfaceFactoryInterfaceArray))
  animationInterfaceArray = java_new_array(nil, size)
  for index = 0, size - 1
    animationInterfaceArray[index + 1] = self.basicAnimationInterfaceFactoryInterfaceArray[index + 1]\getInstance(instanceId)
  return self\getOrCreate(animationInterfaceArray)
SimultaneousCompoundIndexAnimationInterfaceFactory.getOrCreate = (animationInterfaceArray) =>
  return SimultaneousCompoundIndexAnimation.new(animationInterfaceArray, self.animationBehaviorFactory\getOrCreateInstance())
SimultaneousCompoundIndexAnimationInterfaceFactory.getBasicAnimationInterfaceFactoryInterfaceArray = =>
  return self.basicAnimationInterfaceFactoryInterfaceArray
SimultaneousCompoundIndexAnimationInterfaceFactory.setInitialScale = (scaleProperties) =>
  return
return SimultaneousCompoundIndexAnimationInterfaceFactory

