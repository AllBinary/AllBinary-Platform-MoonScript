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
GyroSensorFactory = {}
package.loaded['org.allbinary.input.gyro.GyroSensorFactory'] = GyroSensorFactory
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
AllBinaryOrientationSensor = java_lazy('org.allbinary.input.gyro.AllBinaryOrientationSensor')
NoGyroSensor = java_lazy('org.allbinary.input.gyro.NoGyroSensor')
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
GyroSensorFactory.__index = GyroSensorFactory
GyroSensorFactory.className = 'GyroSensorFactory'
GyroSensorFactory.javaClassName = 'org.allbinary.input.gyro.GyroSensorFactory'
GyroSensorFactory._jinit = (self) ->
  return self
GyroSensorFactory.new = ->
  return GyroSensorFactory._jinit(setmetatable({}, GyroSensorFactory))
GyroSensorFactory.init = ->
  GyroSensorFactory.allBinaryGyroSensor = NoGyroSensor.new()
  return
GyroSensorFactory.getInstance = ->
  return GyroSensorFactory.allBinaryGyroSensor
GyroSensorFactory.allBinaryGyroSensor = AllBinaryOrientationSensor.NULL_ALLBINARY_ORIENTATION_SENSOR
return GyroSensorFactory

