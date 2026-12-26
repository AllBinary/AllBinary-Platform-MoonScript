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
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
VectorInfo = java_lazy('org.allbinary.vector.VectorInfo')
ProceduralAnimationInterfaceFactoryInterface = require('org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface')
Animation = java_lazy('org.allbinary.animation.Animation')
IndexedAnimation = java_lazy('org.allbinary.animation.IndexedAnimation')
VectorAnimationFactoryInterface = java_lazy('org.allbinary.animation.VectorAnimationFactoryInterface')
VectorExplosionGenerator = java_lazy('org.allbinary.animation.VectorExplosionGenerator')
VectorRotationGenerator = java_lazy('org.allbinary.animation.VectorRotationGenerator')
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
IndependentVectorExplosionRotationAnimationFactory.__index = IndependentVectorExplosionRotationAnimationFactory
IndependentVectorExplosionRotationAnimationFactory.className = 'IndependentVectorExplosionRotationAnimationFactory'
IndependentVectorExplosionRotationAnimationFactory.javaClassName = 'org.allbinary.animation.IndependentVectorExplosionRotationAnimationFactory'
IndependentVectorExplosionRotationAnimationFactory.java_implements = ' ProceduralAnimationInterfaceFactoryInterface '
IndependentVectorExplosionRotationAnimationFactory.java_interfaces = ->
  return {ProceduralAnimationInterfaceFactoryInterface}
IndependentVectorExplosionRotationAnimationFactory._init_fields = =>
  self.framePoints_pIndependentVectorExplosionRotationAnimationFactory = NullUtil.getInstance().NULL_INT_ARRAY_ARRAY_ARRAY
  if self.vectorInfo_pIndependentVectorExplosionRotationAnimationFactory == nil
    self.vectorInfo_pIndependentVectorExplosionRotationAnimationFactory = nil
  if self.basicColor_pIndependentVectorExplosionRotationAnimationFactory == nil
    self.basicColor_pIndependentVectorExplosionRotationAnimationFactory = nil
  if self.vectorAnimationFactoryInterface_pIndependentVectorExplosionRotationAnimationFactory == nil
    self.vectorAnimationFactoryInterface_pIndependentVectorExplosionRotationAnimationFactory = nil
  self.vectorExplosionGenerator_pIndependentVectorExplosionRotationAnimationFactory = VectorExplosionGenerator.getInstance()
  return
IndependentVectorExplosionRotationAnimationFactory._jinit = (self, vectorInfo, basicColor, vectorAnimationFactoryInterface) ->
  IndependentVectorExplosionRotationAnimationFactory._init_fields(self)
  self.vectorInfo_pIndependentVectorExplosionRotationAnimationFactory = vectorInfo
  self.basicColor_pIndependentVectorExplosionRotationAnimationFactory = basicColor
  self.vectorAnimationFactoryInterface_pIndependentVectorExplosionRotationAnimationFactory = vectorAnimationFactoryInterface
  self\init()
  return self
IndependentVectorExplosionRotationAnimationFactory.new = (...) ->
  self = setmetatable({}, IndependentVectorExplosionRotationAnimationFactory)
  IndependentVectorExplosionRotationAnimationFactory._jinit(self, ...)
  return self
IndependentVectorExplosionRotationAnimationFactory.init = =>
  self.framePoints_pIndependentVectorExplosionRotationAnimationFactory = VectorRotationGenerator.getInstance()\getInstance(self.vectorInfo_pIndependentVectorExplosionRotationAnimationFactory)
  return
IndependentVectorExplosionRotationAnimationFactory.getInstanceAnimation = (animationInterface) =>
  frame = 0
  if not rawequal(animationInterface, nil)
    rotationAnimationInterface = animationInterface
    frame = rotationAnimationInterface\getFrame()
  points = self.vectorExplosionGenerator_pIndependentVectorExplosionRotationAnimationFactory\getInstance(self.framePoints_pIndependentVectorExplosionRotationAnimationFactory[frame + 1], 6, self.vectorExplosionGenerator_pIndependentVectorExplosionRotationAnimationFactory.ROTATION)
  return self.vectorAnimationFactoryInterface_pIndependentVectorExplosionRotationAnimationFactory\getInstance(points, self.basicColor_pIndependentVectorExplosionRotationAnimationFactory)
return IndependentVectorExplosionRotationAnimationFactory

