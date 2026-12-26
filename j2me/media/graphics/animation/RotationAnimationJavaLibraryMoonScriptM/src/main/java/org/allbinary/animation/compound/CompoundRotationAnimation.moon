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
CompoundRotationAnimation = {}
package.loaded['org.allbinary.animation.compound.CompoundRotationAnimation'] = CompoundRotationAnimation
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
GL = java_lazy('javax.microedition.khronos.opengles.GL')
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
AnimationBehavior = java_lazy('org.allbinary.animation.AnimationBehavior')
IndexedAnimation = java_lazy('org.allbinary.animation.IndexedAnimation')
RotationAnimation = require('org.allbinary.animation.RotationAnimation')
Direction = java_lazy('org.allbinary.direction.Direction')
PrimitiveIntUtil = java_lazy('org.allbinary.logic.math.PrimitiveIntUtil')
Angle = java_lazy('org.allbinary.math.Angle')
AngleFactory = java_lazy('org.allbinary.math.AngleFactory')
AngleInfo = java_lazy('org.allbinary.math.AngleInfo')
CircularIndexUtil = java_lazy('org.allbinary.util.CircularIndexUtil')
CompoundAnimationInterface = require('org.allbinary.animation.compound.CompoundAnimationInterface')
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
local java_super_init
java_super_init = (base, self, ...) ->
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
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
CompoundRotationAnimation.__index = CompoundRotationAnimation
CompoundRotationAnimation.className = 'CompoundRotationAnimation'
CompoundRotationAnimation.javaClassName = 'org.allbinary.animation.compound.CompoundRotationAnimation'
setmetatable(CompoundRotationAnimation, {__index: RotationAnimation})
CompoundRotationAnimation.java_implements = ' CompoundAnimationInterface '
CompoundRotationAnimation.java_interfaces = ->
  return {CompoundAnimationInterface}
CompoundRotationAnimation._init_fields = =>
  if self.animationInterfaceArray_pCompoundRotationAnimation == nil
    self.animationInterfaceArray_pCompoundRotationAnimation = nil
  return
CompoundRotationAnimation._jinit = (self, animationInterfaceArray, animationBehavior) ->
  java_super_init(RotationAnimation, self, AngleInfo.getInstance(AngleFactory.getInstance().QUARTER_TOTAL_ANGLE), CircularIndexUtil.createInstance(4), animationBehavior)
  CompoundRotationAnimation._init_fields(self)
  self.animationInterfaceArray_pCompoundRotationAnimation = animationInterfaceArray
  self.circularIndexUtil = CircularIndexUtil.createInstance((self.animationInterfaceArray_pCompoundRotationAnimation.n or (#self.animationInterfaceArray_pCompoundRotationAnimation)))
  return self
CompoundRotationAnimation.new = (...) ->
  self = setmetatable({}, CompoundRotationAnimation)
  CompoundRotationAnimation._jinit(self, ...)
  return self
CompoundRotationAnimation.setFrame = (index) =>
  self.animationInterfaceArray_pCompoundRotationAnimation[self.circularIndexUtil\getIndex() + 1]\setFrame(index)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(CompoundRotationAnimation, 'setFrame', 1, jm_fn_3, 'INT:')
CompoundRotationAnimation.getFrame = =>
  return self.animationInterfaceArray_pCompoundRotationAnimation[self.circularIndexUtil\getIndex() + 1]\getFrame()
java_overload(CompoundRotationAnimation, 'getFrame', 0, nil, '')
CompoundRotationAnimation.getAnimationSize = =>
  return self.animationInterfaceArray_pCompoundRotationAnimation[self.circularIndexUtil\getIndex() + 1]\getAnimationSize()
java_overload(CompoundRotationAnimation, 'getAnimationSize', 0, nil, '')
CompoundRotationAnimation.getSize = =>
  return self.animationInterfaceArray_pCompoundRotationAnimation[self.circularIndexUtil\getIndex() + 1]\getSize()
java_overload(CompoundRotationAnimation, 'getSize', 0, nil, '')
CompoundRotationAnimation.previousFrame = =>
  self.animationInterfaceArray_pCompoundRotationAnimation[self.circularIndexUtil\getIndex() + 1]\previousFrame()
  return
java_overload(CompoundRotationAnimation, 'previousFrame', 0, nil, '')
CompoundRotationAnimation.nextFrame = =>
  self.animationInterfaceArray_pCompoundRotationAnimation[self.circularIndexUtil\getIndex() + 1]\nextFrame()
  return
java_overload(CompoundRotationAnimation, 'nextFrame', 0, nil, '')
CompoundRotationAnimation.previousRotation = =>
  self.animationInterfaceArray_pCompoundRotationAnimation[self.circularIndexUtil\getIndex() + 1]\previousRotation()
  return
java_overload(CompoundRotationAnimation, 'previousRotation', 0, nil, '')
CompoundRotationAnimation.nextRotation = =>
  self.animationInterfaceArray_pCompoundRotationAnimation[self.circularIndexUtil\getIndex() + 1]\nextRotation()
  return
java_overload(CompoundRotationAnimation, 'nextRotation', 0, nil, '')
CompoundRotationAnimation.setSequence = (sequence) =>
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and (java_a1.jt == nil or java_a1.jt == 'I') and (java_a1[1] == nil or math.type(java_a1[1]) == 'integer')))
  java_overload(CompoundRotationAnimation, 'setSequence', 1, jm_fn_4, 'ArrayType:[INT:')
CompoundRotationAnimation.getSequence = =>
  return PrimitiveIntUtil.getArrayInstance()
java_overload(CompoundRotationAnimation, 'getSequence', 0, nil, '')
CompoundRotationAnimation.paintXY = (graphics, x, y) =>
  self.animationInterfaceArray_pCompoundRotationAnimation[self.circularIndexUtil\getIndex() + 1]\paintXY(graphics, x, y)
  return
do
  jm_fn_5 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(CompoundRotationAnimation, 'paintXY', 3, jm_fn_5, 'ClassOrInterfaceType:Graphics,INT:,INT:')
CompoundRotationAnimation.paintThreedXYZ = (graphics, x, y, z) =>
  self.animationInterfaceArray_pCompoundRotationAnimation[self.circularIndexUtil\getIndex() + 1]\paintThreedXYZ(graphics, x, y, z)
  return
do
  jm_fn_6 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(CompoundRotationAnimation, 'paintThreedXYZ', 4, jm_fn_6, 'ClassOrInterfaceType:Graphics,INT:,INT:,INT:')
CompoundRotationAnimation.getCurrentAnimation = =>
  return self.animationInterfaceArray_pCompoundRotationAnimation[self.circularIndexUtil\getIndex() + 1]
java_overload(CompoundRotationAnimation, 'getCurrentAnimation', 0, nil, '')
CompoundRotationAnimation.nextAnimation = =>
  frame = self\getFrame()
  self.circularIndexUtil\next()
  self\setFrame(frame)
  return
java_overload(CompoundRotationAnimation, 'nextAnimation', 0, nil, '')
CompoundRotationAnimation.previousAnimation = =>
  frame = self\getFrame()
  self.circularIndexUtil\previous()
  self\setFrame(frame)
  return
java_overload(CompoundRotationAnimation, 'previousAnimation', 0, nil, '')
CompoundRotationAnimation.setAnimation = (index) =>
  frame = self\getFrame()
  self.circularIndexUtil\setIndex(index)
  self\setFrame(frame)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(CompoundRotationAnimation, 'setAnimation', 1, jm_fn_7, 'INT:')
CompoundRotationAnimation.setFrameByDirection = (direction) =>
  self.animationInterfaceArray_pCompoundRotationAnimation[self.circularIndexUtil\getIndex() + 1]\setFrameByDirection(direction)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Direction'))
  java_overload(CompoundRotationAnimation, 'setFrameByDirection', 1, jm_fn_8, 'ClassOrInterfaceType:Direction')
CompoundRotationAnimation.setFrameToAngle = (angle) =>
  self.animationInterfaceArray_pCompoundRotationAnimation[self.circularIndexUtil\getIndex() + 1]\setFrameToAngle(angle)
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Angle'))
  java_overload(CompoundRotationAnimation, 'setFrameToAngle', 1, jm_fn_9, 'ClassOrInterfaceType:Angle')
CompoundRotationAnimation.adjustFrameToAngle = (newAngle) =>
  self\adjustFrame(newAngle\getValue())
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Angle'))
  java_overload(CompoundRotationAnimation, 'adjustFrameToAngle', 1, jm_fn_10, 'ClassOrInterfaceType:Angle')
CompoundRotationAnimation.adjustFrame = (angle) =>
  self.animationInterfaceArray_pCompoundRotationAnimation[self.circularIndexUtil\getIndex() + 1]\adjustFrame(angle)
  return
do
  jm_fn_11 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(CompoundRotationAnimation, 'adjustFrame', 1, jm_fn_11, 'SHORT:')
CompoundRotationAnimation.getAngleInfoP = =>
  return self.animationInterfaceArray_pCompoundRotationAnimation[self.circularIndexUtil\getIndex() + 1]\getAngleInfoP()
java_overload(CompoundRotationAnimation, 'getAngleInfoP', 0, nil, '')
CompoundRotationAnimation.getAnimationInterfaceArray = =>
  return self.animationInterfaceArray_pCompoundRotationAnimation
java_overload(CompoundRotationAnimation, 'getAnimationInterfaceArray', 0, nil, '')
CompoundRotationAnimation.setAnimationInterfaceArray = (animationInterfaceArray) =>
  self.animationInterfaceArray_pCompoundRotationAnimation = animationInterfaceArray
  return
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == 'table')))
  java_overload(CompoundRotationAnimation, 'setAnimationInterfaceArray', 1, jm_fn_12, 'ArrayType:[ClassOrInterfaceType:RotationAnimation')
CompoundRotationAnimation.set = (gl) =>
  do
    index = (self.animationInterfaceArray_pCompoundRotationAnimation.n or (#self.animationInterfaceArray_pCompoundRotationAnimation))
    jm_fn_13 = ->
      java_v = (((index - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      index = java_v
      return java_v
    while (jm_fn_13)() >= 0
      self.animationInterfaceArray_pCompoundRotationAnimation[index + 1]\set(gl)
  return
do
  jm_fn_14 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GL'))
  java_overload(CompoundRotationAnimation, 'set', 1, jm_fn_14, 'ClassOrInterfaceType:GL')
return CompoundRotationAnimation

