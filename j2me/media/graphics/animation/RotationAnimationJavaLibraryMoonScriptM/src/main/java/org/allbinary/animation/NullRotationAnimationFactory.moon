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
NullRotationAnimationFactory = {}
package.loaded['org.allbinary.animation.NullRotationAnimationFactory'] = NullRotationAnimationFactory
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
ScaleProperties = java_lazy('org.allbinary.media.ScaleProperties')
AnimationInterfaceFactoryInterface = require('org.allbinary.animation.AnimationInterfaceFactoryInterface')
ProceduralAnimationInterfaceFactoryInterface = require('org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface')
Animation = java_lazy('org.allbinary.animation.Animation')
NullRotationAnimation2 = java_lazy('org.allbinary.animation.NullRotationAnimation2')
RotationAnimation = java_lazy('org.allbinary.animation.RotationAnimation')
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
NullRotationAnimationFactory.__index = NullRotationAnimationFactory
NullRotationAnimationFactory.className = 'NullRotationAnimationFactory'
NullRotationAnimationFactory.javaClassName = 'org.allbinary.animation.NullRotationAnimationFactory'
NullRotationAnimationFactory.java_implements = ' AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface '
NullRotationAnimationFactory.java_interfaces = ->
  return {AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface}
NullRotationAnimationFactory._init_fields = =>
  self.NULL_ROTATION_ANIMATION_ARRAY = java_new_array(nil, 0)
  self.NULL_ANIMATION = NullRotationAnimation2.new()
  return
NullRotationAnimationFactory._jinit = (self) ->
  NullRotationAnimationFactory._init_fields(self)
  return self
NullRotationAnimationFactory.new = (...) ->
  self = setmetatable({}, NullRotationAnimationFactory)
  NullRotationAnimationFactory._jinit(self, ...)
  return self
NullRotationAnimationFactory.getFactoryInstance = ->
  return NullRotationAnimationFactory.NULL_ROTATION_ANIMATION_FACTORY
NullRotationAnimationFactory.getInstance = (instanceId) =>
  return self.NULL_ANIMATION
NullRotationAnimationFactory.getInstanceAnimation = (animationInterface) =>
  return self.NULL_ANIMATION
NullRotationAnimationFactory.setInitialScale = (scaleProperties) =>
  return
NullRotationAnimationFactory.NULL_ROTATION_ANIMATION_FACTORY = NullRotationAnimationFactory.new()
return NullRotationAnimationFactory

