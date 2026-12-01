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
VectorExplosionAnimationFactory = {}
package.loaded['org.allbinary.animation.VectorExplosionAnimationFactory'] = VectorExplosionAnimationFactory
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
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
ProceduralAnimationInterfaceFactoryInterface = require('org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface')
Animation = java_lazy('org.allbinary.animation.Animation')
AnimationBehaviorFactory = java_lazy('org.allbinary.animation.AnimationBehaviorFactory')
VectorAnimationInterface = java_lazy('org.allbinary.animation.VectorAnimationInterface')
VectorExplosionGenerator = java_lazy('org.allbinary.animation.VectorExplosionGenerator')
VectorRotationAnimation = java_lazy('org.allbinary.animation.VectorRotationAnimation')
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
VectorExplosionAnimationFactory.__index = VectorExplosionAnimationFactory
VectorExplosionAnimationFactory.className = 'VectorExplosionAnimationFactory'
VectorExplosionAnimationFactory.javaClassName = 'org.allbinary.animation.VectorExplosionAnimationFactory'
VectorExplosionAnimationFactory.java_implements = ' ProceduralAnimationInterfaceFactoryInterface '
VectorExplosionAnimationFactory.java_interfaces = ->
  return {ProceduralAnimationInterfaceFactoryInterface}
VectorExplosionAnimationFactory._init_fields = =>
  self.vectorExplosionGenerator = VectorExplosionGenerator.getInstance()
  self.basicColor = BasicColorFactory.getInstance().WHITE
  if self.animationBehaviorFactory == nil
    self.animationBehaviorFactory = nil
  return
VectorExplosionAnimationFactory._jinit = (self, basicColor, animationBehaviorFactory) ->
  VectorExplosionAnimationFactory._init_fields(self)
  self.animationBehaviorFactory = animationBehaviorFactory
  self\setBasicColorP(basicColor)
  return self
VectorExplosionAnimationFactory.new = (...) ->
  self = setmetatable({}, VectorExplosionAnimationFactory)
  VectorExplosionAnimationFactory._jinit(self, ...)
  return self
VectorExplosionAnimationFactory.getInstanceAnimation = (animationInterface) =>
  vectorRotationAnimationInterface = animationInterface
  frame = vectorRotationAnimationInterface\getFrame()
  framePoints = vectorRotationAnimationInterface\getPoints(frame)
  points = self.vectorExplosionGenerator\getInstance(framePoints, 6, self.vectorExplosionGenerator.ROTATION)
  return VectorRotationAnimation.new(points, self\getBasicColorP(), self.animationBehaviorFactory\getOrCreateInstance())
VectorExplosionAnimationFactory.setBasicColorP = (basicColor) =>
  self.basicColor = basicColor
  return
VectorExplosionAnimationFactory.getBasicColorP = =>
  return self.basicColor
return VectorExplosionAnimationFactory

