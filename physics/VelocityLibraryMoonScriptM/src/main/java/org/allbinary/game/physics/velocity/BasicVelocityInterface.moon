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
-- package org.allbinary.game.physics.velocity
BasicVelocityInterface = {}
package.loaded['org.allbinary.game.physics.velocity.BasicVelocityInterface'] = BasicVelocityInterface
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
Direction = java_lazy('org.allbinary.direction.Direction')
BasicDecimal = java_lazy('org.allbinary.logic.math.BasicDecimal')
Angle = java_lazy('org.allbinary.math.Angle')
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
BasicVelocityInterface.__index = BasicVelocityInterface
BasicVelocityInterface.className = 'BasicVelocityInterface'
BasicVelocityInterface.javaClassName = 'org.allbinary.game.physics.velocity.BasicVelocityInterface'
BasicVelocityInterface.getVelocityXBasicDecimalP = =>
  error('abstract method getVelocityXBasicDecimalP')
  return
BasicVelocityInterface.getVelocityYBasicDecimalP = =>
  error('abstract method getVelocityYBasicDecimalP')
  return
BasicVelocityInterface.zero = =>
  error('abstract method zero')
  return
BasicVelocityInterface.setVelocityWithBigDecimalAndDirection = (magnitudeBasicDecimal, direction, otherDirection) =>
  error('abstract method setVelocityWithBigDecimalAndDirection')
  return
BasicVelocityInterface.addVelocityWithBigDecimalAndDirection = (magnitudeBasicDecimal, direction, otherDirection) =>
  error('abstract method addVelocityWithBigDecimalAndDirection')
  return
BasicVelocityInterface.setVelocityWithDirection = (magnitude, direction, otherDirection) =>
  error('abstract method setVelocityWithDirection')
  return
BasicVelocityInterface.addVelocityWithDirection = (magnitude, direction, otherDirection) =>
  error('abstract method addVelocityWithDirection')
  return
BasicVelocityInterface.setVelocityWithBigDecimal = (magnitudeBasicDecimal, angle, otherAngle) =>
  error('abstract method setVelocityWithBigDecimal')
  return
BasicVelocityInterface.addVelocityWithBigDecimal = (magnitudeBasicDecimal, angle, otherAngle) =>
  error('abstract method addVelocityWithBigDecimal')
  return
BasicVelocityInterface.setVelocity = (magnitude, angle, otherAngle) =>
  error('abstract method setVelocity')
  return
BasicVelocityInterface.addVelocity = (magnitude, angle, otherAngle) =>
  error('abstract method addVelocity')
  return
BasicVelocityInterface.addVelocityi = (magnitude, angle, otherAngle) =>
  error('abstract method addVelocityi')
  return
return BasicVelocityInterface

