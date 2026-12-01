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
IndependentVectorExplosionRotationAnimationFactory = {}
package.loaded['org.allbinary.animation.IndependentVectorExplosionRotationAnimationFactory'] = IndependentVectorExplosionRotationAnimationFactory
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
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
VectorInfo = java_lazy('org.allbinary.vector.VectorInfo')
ProceduralAnimationInterfaceFactoryInterface = require('org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface')
Animation = java_lazy('org.allbinary.animation.Animation')
IndexedAnimation = java_lazy('org.allbinary.animation.IndexedAnimation')
VectorAnimationFactoryInterface = java_lazy('org.allbinary.animation.VectorAnimationFactoryInterface')
VectorExplosionGenerator = java_lazy('org.allbinary.animation.VectorExplosionGenerator')
VectorRotationGenerator = java_lazy('org.allbinary.animation.VectorRotationGenerator')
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
IndependentVectorExplosionRotationAnimationFactory.__index = IndependentVectorExplosionRotationAnimationFactory
IndependentVectorExplosionRotationAnimationFactory.className = 'IndependentVectorExplosionRotationAnimationFactory'
IndependentVectorExplosionRotationAnimationFactory.javaClassName = 'org.allbinary.animation.IndependentVectorExplosionRotationAnimationFactory'
IndependentVectorExplosionRotationAnimationFactory.java_implements = ' ProceduralAnimationInterfaceFactoryInterface '
IndependentVectorExplosionRotationAnimationFactory.java_interfaces = ->
  return {ProceduralAnimationInterfaceFactoryInterface}
IndependentVectorExplosionRotationAnimationFactory._init_fields = =>
  self.framePoints = NullUtil.getInstance().NULL_INT_ARRAY_ARRAY_ARRAY
  if self.vectorInfo == nil
    self.vectorInfo = nil
  if self.basicColor == nil
    self.basicColor = nil
  if self.vectorAnimationFactoryInterface == nil
    self.vectorAnimationFactoryInterface = nil
  self.vectorExplosionGenerator = VectorExplosionGenerator.getInstance()
  return
IndependentVectorExplosionRotationAnimationFactory._jinit = (self, vectorInfo, basicColor, vectorAnimationFactoryInterface) ->
  IndependentVectorExplosionRotationAnimationFactory._init_fields(self)
  self.vectorInfo = vectorInfo
  self.basicColor = basicColor
  self.vectorAnimationFactoryInterface = vectorAnimationFactoryInterface
  self\init()
  return self
IndependentVectorExplosionRotationAnimationFactory.new = (...) ->
  self = setmetatable({}, IndependentVectorExplosionRotationAnimationFactory)
  IndependentVectorExplosionRotationAnimationFactory._jinit(self, ...)
  return self
IndependentVectorExplosionRotationAnimationFactory.init = =>
  self.framePoints = VectorRotationGenerator.getInstance()\getInstance(self.vectorInfo)
  return
IndependentVectorExplosionRotationAnimationFactory.getInstanceAnimation = (animationInterface) =>
  frame = 0
  if not rawequal(animationInterface, nil)
    rotationAnimationInterface = animationInterface
    frame = rotationAnimationInterface\getFrame()
  points = self.vectorExplosionGenerator\getInstance(self.framePoints[frame + 1], 6, self.vectorExplosionGenerator.ROTATION)
  return self.vectorAnimationFactoryInterface\getInstance(points, self.basicColor)
return IndependentVectorExplosionRotationAnimationFactory

