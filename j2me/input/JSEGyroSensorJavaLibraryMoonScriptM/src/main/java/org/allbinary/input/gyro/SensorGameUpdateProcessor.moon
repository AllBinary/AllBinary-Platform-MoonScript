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
-- package org.allbinary.input.gyro
SensorGameUpdateProcessor = {}
package.loaded['org.allbinary.input.gyro.SensorGameUpdateProcessor'] = SensorGameUpdateProcessor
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
NoCompleteMotionGestureInputEventListener = java_lazy('org.allbinary.game.input.motion.action.NoCompleteMotionGestureInputEventListener')
AllBinarySensor = java_lazy('org.allbinary.input.AllBinarySensor')
NoAllBinarySensor = java_lazy('org.allbinary.input.NoAllBinarySensor')
AccelerometerSensorFactory = java_lazy('org.allbinary.input.accelerometer.AccelerometerSensorFactory')
GyroSensorFactory = java_lazy('org.allbinary.input.gyro.GyroSensorFactory')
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
SensorGameUpdateProcessor.__index = SensorGameUpdateProcessor
SensorGameUpdateProcessor.className = 'SensorGameUpdateProcessor'
SensorGameUpdateProcessor.javaClassName = 'org.allbinary.input.gyro.SensorGameUpdateProcessor'
SensorGameUpdateProcessor._init_fields = =>
  if self.inputSensor == nil
    self.inputSensor = nil
  return
SensorGameUpdateProcessor._jinit = (self) ->
  SensorGameUpdateProcessor._init_fields(self)
  return self
SensorGameUpdateProcessor.new = ->
  return SensorGameUpdateProcessor._jinit(setmetatable({}, SensorGameUpdateProcessor))
SensorGameUpdateProcessor.setInputSensor = (inputSensor) =>
  self.inputSensor = inputSensor
  return
SensorGameUpdateProcessor.getInputSensor = =>
  return self.inputSensor
SensorGameUpdateProcessor.process = (anyType) =>
  return
SensorGameUpdateProcessor.sendNotifications = (anyType) =>
  return
SensorGameUpdateProcessor.isAnySensor = =>
  if rawequal(self.inputSensor, NoAllBinarySensor.getInstance())
    return false
  else
    return true
  return
SensorGameUpdateProcessor.setNoSensors = =>
  GyroSensorFactory.getInstance()\setCompleteMotionGestureInputEventListener(NoCompleteMotionGestureInputEventListener.getInstance())
  AccelerometerSensorFactory.getInstance()\setCompleteMotionGestureInputEventListener(NoCompleteMotionGestureInputEventListener.getInstance())
  self\setInputSensor(NoAllBinarySensor.getInstance())
  return
return SensorGameUpdateProcessor

