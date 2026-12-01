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
VectorAnimationInterfaceFactory = {}
package.loaded['org.allbinary.animation.VectorAnimationInterfaceFactory'] = VectorAnimationInterfaceFactory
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
ScaleProperties = java_lazy('org.allbinary.media.ScaleProperties')
AnimationInterfaceFactoryInterface = require('org.allbinary.animation.AnimationInterfaceFactoryInterface')
Animation = java_lazy('org.allbinary.animation.Animation')
AnimationBehaviorFactory = java_lazy('org.allbinary.animation.AnimationBehaviorFactory')
VectorAnimation = java_lazy('org.allbinary.animation.VectorAnimation')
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
VectorAnimationInterfaceFactory.__index = VectorAnimationInterfaceFactory
VectorAnimationInterfaceFactory.className = 'VectorAnimationInterfaceFactory'
VectorAnimationInterfaceFactory.javaClassName = 'org.allbinary.animation.VectorAnimationInterfaceFactory'
VectorAnimationInterfaceFactory.java_implements = ' AnimationInterfaceFactoryInterface '
VectorAnimationInterfaceFactory.java_interfaces = ->
  return {AnimationInterfaceFactoryInterface}
VectorAnimationInterfaceFactory._init_fields = =>
  if self.currentPoints == nil
    self.currentPoints = nil
  self.basicColor = BasicColorFactory.getInstance().WHITE
  if self.animationBehaviorFactory == nil
    self.animationBehaviorFactory = nil
  return
VectorAnimationInterfaceFactory._jinit = (self, currentPoints, basicColor, animationBehaviorFactory) ->
  VectorAnimationInterfaceFactory._init_fields(self)
  self.currentPoints = currentPoints
  self\setBasicColorP(basicColor)
  self.animationBehaviorFactory = animationBehaviorFactory
  return self
VectorAnimationInterfaceFactory.new = (...) ->
  self = setmetatable({}, VectorAnimationInterfaceFactory)
  VectorAnimationInterfaceFactory._jinit(self, ...)
  return self
VectorAnimationInterfaceFactory.getInstance = (instanceId) =>
  return VectorAnimation.new(self.currentPoints, self\getBasicColorP(), self.animationBehaviorFactory\getOrCreateInstance())
VectorAnimationInterfaceFactory.setBasicColorP = (basicColor) =>
  self.basicColor = basicColor
  return
VectorAnimationInterfaceFactory.getBasicColorP = =>
  return self.basicColor
VectorAnimationInterfaceFactory.setInitialScale = (scaleProperties) =>
  return
return VectorAnimationInterfaceFactory

