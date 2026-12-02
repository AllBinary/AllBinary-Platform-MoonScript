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
-- package org.allbinary.physics.movement
NoZBasicConstantVelocityMovement = {}
package.loaded['org.allbinary.physics.movement.NoZBasicConstantVelocityMovement'] = NoZBasicConstantVelocityMovement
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
AllBinaryGameLayer = java_lazy('org.allbinary.game.layer.AllBinaryGameLayer')
BasicVelocityProperties = java_lazy('org.allbinary.game.physics.velocity.BasicVelocityProperties')
VelocityInterfaceCompositeInterface = java_lazy('org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
BasicDecimal = java_lazy('org.allbinary.logic.math.BasicDecimal')
AxisMathVectorUtil = java_lazy('org.allbinary.logic.math.vector.AxisMathVectorUtil')
AngleFactory = java_lazy('org.allbinary.math.AngleFactory')
Movement = require('org.allbinary.physics.movement.Movement')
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
java_overload = (class_jm, name, count, test) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  typed = (self, ...) ->
    if test == nil or test(...)
      return override(self, ...)
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return override(self, ...)
    return inherited(self, ...)
  class_jm[mangled] = typed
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
NoZBasicConstantVelocityMovement.__index = NoZBasicConstantVelocityMovement
NoZBasicConstantVelocityMovement.className = 'NoZBasicConstantVelocityMovement'
NoZBasicConstantVelocityMovement.javaClassName = 'org.allbinary.physics.movement.NoZBasicConstantVelocityMovement'
setmetatable(NoZBasicConstantVelocityMovement, {__index: Movement})
NoZBasicConstantVelocityMovement.java_implements = ' VelocityInterfaceCompositeInterface '
NoZBasicConstantVelocityMovement.java_interfaces = ->
  return {VelocityInterfaceCompositeInterface}
NoZBasicConstantVelocityMovement._init_fields = =>
  if self.velocityProperties == nil
    self.velocityProperties = nil
  self.speedBasicDecimal = BasicDecimal.ZERO_BIGDECIMAL
  self.axisMathVectorUtil = AxisMathVectorUtil.getInstance()
  return
NoZBasicConstantVelocityMovement._jinit = (self, basicDecimal, velocityProperties) ->
  java_super_init(Movement, self)
  NoZBasicConstantVelocityMovement._init_fields(self)
  self\setSpeedBasicDecimal(basicDecimal)
  self.velocityProperties = velocityProperties
  return self
NoZBasicConstantVelocityMovement.new = (...) ->
  self = setmetatable({}, NoZBasicConstantVelocityMovement)
  NoZBasicConstantVelocityMovement._jinit(self, ...)
  return self
NoZBasicConstantVelocityMovement.init = (speedBasicDecimal, angle, otherAngle) =>
  self.speedBasicDecimal = speedBasicDecimal
  angleFactory = AngleFactory.getInstance()
  self.velocityProperties\setVelocityWithBigDecimal(speedBasicDecimal, angleFactory\getAt(angle), angleFactory\getAt(otherAngle))
  return
do
  jm_fn_3 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicDecimal')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(NoZBasicConstantVelocityMovement, 'init', 3, jm_fn_3)
NoZBasicConstantVelocityMovement.moveOutsideRadius = (layer, radius, angle, otherAngle) =>
  scaleFactorValue = self.speedBasicDecimal\getScaledFactorValue()
  xVector = java_int((self.axisMathVectorUtil\calculateX(radius, angle) / scaleFactorValue))
  yVector = java_int((self.axisMathVectorUtil\calculateY(radius, angle) / scaleFactorValue))
  layer\moveDXYZ(xVector, yVector, 0)
  return
do
  jm_fn_4 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayer')) and type(java_a2) == 'number' and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(NoZBasicConstantVelocityMovement, 'moveOutsideRadius', 4, jm_fn_4)
NoZBasicConstantVelocityMovement.process = (layer) =>
  layer\moveDXYZ(self.velocityProperties\getVelocityXBasicDecimalP()\getScaled(), self.velocityProperties\getVelocityYBasicDecimalP()\getScaled(), 0)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryGameLayer'))
  java_overload(NoZBasicConstantVelocityMovement, 'process', 1, jm_fn_5)
NoZBasicConstantVelocityMovement.toString = =>
  return tostring(self.velocityProperties)
java_overload(NoZBasicConstantVelocityMovement, 'toString', 0)
NoZBasicConstantVelocityMovement.__tostring = (self) ->
  return self\toString()
NoZBasicConstantVelocityMovement.stop = =>
  self.velocityProperties\zero()
  return
java_overload(NoZBasicConstantVelocityMovement, 'stop', 0)
NoZBasicConstantVelocityMovement.getVelocityProperties = =>
  return self.velocityProperties
java_overload(NoZBasicConstantVelocityMovement, 'getVelocityProperties', 0)
NoZBasicConstantVelocityMovement.setVelocityProperties = (velocityProperties) =>
  self.velocityProperties = velocityProperties
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicVelocityProperties'))
  java_overload(NoZBasicConstantVelocityMovement, 'setVelocityProperties', 1, jm_fn_6)
NoZBasicConstantVelocityMovement.setSpeedBasicDecimal = (speedBasicDecimal) =>
  self.speedBasicDecimal = speedBasicDecimal
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicDecimal'))
  java_overload(NoZBasicConstantVelocityMovement, 'setSpeedBasicDecimal', 1, jm_fn_7)
NoZBasicConstantVelocityMovement.getSpeedBasicDecimal = =>
  return self.speedBasicDecimal
java_overload(NoZBasicConstantVelocityMovement, 'getSpeedBasicDecimal', 0)
return NoZBasicConstantVelocityMovement

