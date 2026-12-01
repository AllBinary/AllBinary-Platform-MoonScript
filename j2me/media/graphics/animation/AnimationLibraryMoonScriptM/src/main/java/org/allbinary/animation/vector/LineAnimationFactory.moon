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
-- package org.allbinary.animation.vector
LineAnimationFactory = {}
package.loaded['org.allbinary.animation.vector.LineAnimationFactory'] = LineAnimationFactory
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
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
ScaleProperties = java_lazy('org.allbinary.media.ScaleProperties')
LineAnimation = java_lazy('org.allbinary.animation.vector.LineAnimation')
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
LineAnimationFactory.__index = LineAnimationFactory
LineAnimationFactory.className = 'LineAnimationFactory'
LineAnimationFactory.javaClassName = 'org.allbinary.animation.vector.LineAnimationFactory'
LineAnimationFactory.java_implements = ' AnimationInterfaceFactoryInterface '
LineAnimationFactory.java_interfaces = ->
  return {AnimationInterfaceFactoryInterface}
LineAnimationFactory._init_fields = =>
  if self.basicColor == nil
    self.basicColor = nil
  return
LineAnimationFactory._jinit = (self, basicColor) ->
  LineAnimationFactory._init_fields(self)
  self.basicColor = basicColor
  return self
LineAnimationFactory.new = (...) ->
  self = setmetatable({}, LineAnimationFactory)
  LineAnimationFactory._jinit(self, ...)
  return self
LineAnimationFactory.getInstance = (instanceId) =>
  return LineAnimation.new(self.basicColor)
LineAnimationFactory.setInitialScale = (scaleProperties) =>
  return
return LineAnimationFactory

