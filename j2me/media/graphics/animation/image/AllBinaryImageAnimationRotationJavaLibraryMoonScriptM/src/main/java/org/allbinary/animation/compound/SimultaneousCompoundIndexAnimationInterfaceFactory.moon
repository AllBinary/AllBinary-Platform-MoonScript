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
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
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
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
SimultaneousCompoundIndexAnimationInterfaceFactory.__index = SimultaneousCompoundIndexAnimationInterfaceFactory
SimultaneousCompoundIndexAnimationInterfaceFactory.className = 'SimultaneousCompoundIndexAnimationInterfaceFactory'
SimultaneousCompoundIndexAnimationInterfaceFactory.javaClassName = 'org.allbinary.animation.compound.SimultaneousCompoundIndexAnimationInterfaceFactory'
SimultaneousCompoundIndexAnimationInterfaceFactory.java_implements = ' AnimationInterfaceFactoryInterface '
SimultaneousCompoundIndexAnimationInterfaceFactory.java_interfaces = ->
  return {AnimationInterfaceFactoryInterface}
SimultaneousCompoundIndexAnimationInterfaceFactory._init_fields = =>
  if self.basicAnimationInterfaceFactoryInterfaceArray_pSimultaneousCompoundIndexAnimationInterfaceFactory == nil
    self.basicAnimationInterfaceFactoryInterfaceArray_pSimultaneousCompoundIndexAnimationInterfaceFactory = nil
  if self.animationBehaviorFactory_pSimultaneousCompoundIndexAnimationInterfaceFactory == nil
    self.animationBehaviorFactory_pSimultaneousCompoundIndexAnimationInterfaceFactory = nil
  return
SimultaneousCompoundIndexAnimationInterfaceFactory._jinit = (self, basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory) ->
  SimultaneousCompoundIndexAnimationInterfaceFactory._init_fields(self)
  self.basicAnimationInterfaceFactoryInterfaceArray_pSimultaneousCompoundIndexAnimationInterfaceFactory = basicAnimationInterfaceFactoryInterfaceArray
  self.animationBehaviorFactory_pSimultaneousCompoundIndexAnimationInterfaceFactory = animationBehaviorFactory
  return self
SimultaneousCompoundIndexAnimationInterfaceFactory.new = (...) ->
  self = setmetatable({}, SimultaneousCompoundIndexAnimationInterfaceFactory)
  SimultaneousCompoundIndexAnimationInterfaceFactory._jinit(self, ...)
  return self
SimultaneousCompoundIndexAnimationInterfaceFactory.getInstance = (instanceId) =>
  size = (self.basicAnimationInterfaceFactoryInterfaceArray_pSimultaneousCompoundIndexAnimationInterfaceFactory.n or (#self.basicAnimationInterfaceFactoryInterfaceArray_pSimultaneousCompoundIndexAnimationInterfaceFactory))
  animationInterfaceArray = java_new_array(nil, size)
  for index = 0, size - 1
    animationInterfaceArray[index + 1] = self.basicAnimationInterfaceFactoryInterfaceArray_pSimultaneousCompoundIndexAnimationInterfaceFactory[index + 1]\getInstance(instanceId)
  return self\getOrCreate(animationInterfaceArray)
SimultaneousCompoundIndexAnimationInterfaceFactory.getOrCreate = (animationInterfaceArray) =>
  return SimultaneousCompoundIndexAnimation.new(animationInterfaceArray, self.animationBehaviorFactory_pSimultaneousCompoundIndexAnimationInterfaceFactory\getOrCreateInstance())
SimultaneousCompoundIndexAnimationInterfaceFactory.getBasicAnimationInterfaceFactoryInterfaceArray = =>
  return self.basicAnimationInterfaceFactoryInterfaceArray_pSimultaneousCompoundIndexAnimationInterfaceFactory
SimultaneousCompoundIndexAnimationInterfaceFactory.setInitialScale = (scaleProperties) =>
  return
return SimultaneousCompoundIndexAnimationInterfaceFactory

