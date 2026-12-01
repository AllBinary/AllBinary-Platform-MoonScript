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
BasicVelocityProperties = {}
package.loaded['org.allbinary.game.physics.velocity.BasicVelocityProperties'] = BasicVelocityProperties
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
DirectionUtil = java_lazy('org.allbinary.direction.DirectionUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
BasicDecimal = java_lazy('org.allbinary.logic.math.BasicDecimal')
AxisMathVectorUtil = java_lazy('org.allbinary.logic.math.vector.AxisMathVectorUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
Angle = java_lazy('org.allbinary.math.Angle')
PositionStrings = java_lazy('org.allbinary.math.PositionStrings')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
BasicVelocityInterface = require('org.allbinary.game.physics.velocity.BasicVelocityInterface')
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
BasicVelocityProperties.__index = BasicVelocityProperties
BasicVelocityProperties.className = 'BasicVelocityProperties'
BasicVelocityProperties.javaClassName = 'org.allbinary.game.physics.velocity.BasicVelocityProperties'
BasicVelocityProperties.java_implements = ' BasicVelocityInterface '
BasicVelocityProperties.java_interfaces = ->
  return {BasicVelocityInterface}
BasicVelocityProperties._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.velocityXBasicDecimal == nil
    self.velocityXBasicDecimal = nil
  if self.velocityYBasicDecimal == nil
    self.velocityYBasicDecimal = nil
  if self.velocityZBasicDecimal == nil
    self.velocityZBasicDecimal = nil
  self.axisMathVectorUtil = AxisMathVectorUtil.getInstance()
  self.directionUtil = DirectionUtil.getInstance()
  return
BasicVelocityProperties._jinit = (self) ->
  BasicVelocityProperties._init_fields(self)
  self.velocityXBasicDecimal = BasicDecimal.new(0)
  self.velocityYBasicDecimal = BasicDecimal.new(0)
  self.velocityZBasicDecimal = BasicDecimal.new(0)
  return self
BasicVelocityProperties.new = (...) ->
  self = setmetatable({}, BasicVelocityProperties)
  BasicVelocityProperties._jinit(self, ...)
  return self
BasicVelocityProperties.zero = =>
  self.velocityXBasicDecimal\setint(0)
  self.velocityYBasicDecimal\setint(0)
  self.velocityZBasicDecimal\setint(0)
  return
BasicVelocityProperties.getVelocityXBasicDecimalP = =>
  return self.velocityXBasicDecimal
BasicVelocityProperties.getVelocityYBasicDecimalP = =>
  return self.velocityYBasicDecimal
BasicVelocityProperties.getVelocityZBasicDecimalP = =>
  return self.velocityZBasicDecimal
BasicVelocityProperties.setVelocityWithBigDecimalAndDirection = (magnitudeBasicDecimal, direction, otherDirection) =>
  angle = self.directionUtil\getAngle(direction)
  otherAngle = self.directionUtil\getAngle(otherDirection)
  self\setVelocityWithBigDecimal(magnitudeBasicDecimal, angle, otherAngle)
  return
BasicVelocityProperties.setVelocityWithDirection = (magnitude, direction, otherDirection) =>
  angle = self.directionUtil\getAngle(direction)
  otherAngle = self.directionUtil\getAngle(otherDirection)
  self\setVelocity(magnitude, angle, otherAngle)
  return
BasicVelocityProperties.addVelocityWithBigDecimalAndDirection = (magnitudeBasicDecimal, direction, otherDirection) =>
  angle = self.directionUtil\getAngle(direction)
  otherAngle = self.directionUtil\getAngle(otherDirection)
  self\addVelocityWithBigDecimal(magnitudeBasicDecimal, angle, otherAngle)
  return
BasicVelocityProperties.addVelocityWithDirection = (magnitude, direction, otherDirection) =>
  angle = self.directionUtil\getAngle(direction)
  otherAngle = self.directionUtil\getAngle(otherDirection)
  self\addVelocity(magnitude, angle, otherAngle)
  return
BasicVelocityProperties.setVelocityWithBigDecimal = (magnitudeBasicDecimal, angle, otherAngle) =>
  magnitude = magnitudeBasicDecimal\getUnscaled()
  self\setVelocity(magnitude, angle, otherAngle)
  return
BasicVelocityProperties.addVelocityWithBigDecimal = (magnitudeBasicDecimal, angle, otherAngle) =>
  magnitude = magnitudeBasicDecimal\getUnscaled()
  self\addVelocity(magnitude, angle, otherAngle)
  return
BasicVelocityProperties.setVelocity = (magnitude, angle, otherAngle) =>
  self\setVelocityi(magnitude, java_int(angle\getValue()), java_int(otherAngle\getValue()))
  return
BasicVelocityProperties.addVelocity = (magnitude, angle, otherAngle) =>
  self\addVelocityi(magnitude, java_int(angle\getValue()), java_int(otherAngle\getValue()))
  return
BasicVelocityProperties.setVelocityi = (magnitude, angle, otherAngle) =>
  xVector = (self.axisMathVectorUtil\calculateX(magnitude, angle) / self.velocityXBasicDecimal\getScaledFactorValue())
  yVector = (self.axisMathVectorUtil\calculateY(magnitude, angle) / self.velocityYBasicDecimal\getScaledFactorValue())
  zVector = (self.axisMathVectorUtil\calculateZ(magnitude, otherAngle) / self.velocityZBasicDecimal\getScaledFactorValue())
  self.velocityXBasicDecimal\setlong(xVector)
  self.velocityYBasicDecimal\setlong(yVector)
  self.velocityZBasicDecimal\setlong(zVector)
  return
BasicVelocityProperties.addVelocityi = (magnitude, angle, otherAngle) =>
  xVector = (self.axisMathVectorUtil\calculateX(magnitude, angle) / self.velocityXBasicDecimal\getScaledFactorValue())
  yVector = (self.axisMathVectorUtil\calculateY(magnitude, angle) / self.velocityYBasicDecimal\getScaledFactorValue())
  zVector = (self.axisMathVectorUtil\calculateZ(magnitude, otherAngle) / self.velocityZBasicDecimal\getScaledFactorValue())
  self.velocityXBasicDecimal\addlong(xVector)
  self.velocityYBasicDecimal\addlong(yVector)
  self.velocityZBasicDecimal\addlong(zVector)
  return
BasicVelocityProperties.toString = =>
  commonSeps = CommonSeps.getInstance()
  positionStrings = PositionStrings.getInstance()
  stringBuffer = StringMaker.new()
  stringUtil = StringUtil.getInstance()
  stringBuffer\append('Velocity ')
  stringBuffer\append(positionStrings.X_LABEL)
  stringBuffer\append(stringUtil\toString(self.velocityXBasicDecimal))
  stringBuffer\append(commonSeps.SPACE)
  stringBuffer\append(positionStrings.Y_LABEL)
  stringBuffer\append(stringUtil\toString(self.velocityYBasicDecimal))
  stringBuffer\append(commonSeps.SPACE)
  stringBuffer\append(positionStrings.Z_LABEL)
  stringBuffer\append(stringUtil\toString(self.velocityZBasicDecimal))
  return tostring(stringBuffer)
BasicVelocityProperties.__tostring = (self) ->
  return self\toString()
return BasicVelocityProperties

