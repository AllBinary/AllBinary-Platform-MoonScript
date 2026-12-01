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
OrientationToGameKeyEvent = {}
package.loaded['org.allbinary.input.gyro.OrientationToGameKeyEvent'] = OrientationToGameKeyEvent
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
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
SensorFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.SensorFeatureFactory')
Orientation = java_lazy('org.allbinary.logic.math.Orientation')
AllBinaryOrientationSensor = java_lazy('org.allbinary.input.gyro.AllBinaryOrientationSensor')
NoGyroSensor = java_lazy('org.allbinary.input.gyro.NoGyroSensor')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
OrientationToGameKeyEvent.__index = OrientationToGameKeyEvent
OrientationToGameKeyEvent.className = 'OrientationToGameKeyEvent'
OrientationToGameKeyEvent.javaClassName = 'org.allbinary.input.gyro.OrientationToGameKeyEvent'
OrientationToGameKeyEvent._init_fields = =>
  if self.allBinaryGyroSensor == nil
    self.allBinaryGyroSensor = nil
  self.MIN = 15
  return
OrientationToGameKeyEvent._jinit = (self) ->
  OrientationToGameKeyEvent._init_fields(self)
  if Features.getInstance()\isFeature(SensorFeatureFactory.getInstance().NO_ORIENTATION)
    self.allBinaryGyroSensor = NoGyroSensor.new()
  else
    error(require('java.lang.Exception').new('Not Such Feature'), 0)
  return self
OrientationToGameKeyEvent.new = (...) ->
  self = setmetatable({}, OrientationToGameKeyEvent)
  OrientationToGameKeyEvent._jinit(self, ...)
  return self
OrientationToGameKeyEvent.setAllBinaryGyroSensor = (allBinaryGyroSensor) =>
  self.allBinaryGyroSensor = allBinaryGyroSensor
  return
OrientationToGameKeyEvent.getAllBinaryGyroSensor = =>
  return self.allBinaryGyroSensor
OrientationToGameKeyEvent.process = =>
  return
OrientationToGameKeyEvent.updateGameKeyEvents = (orientation, yaw, pitch, roll) =>
  return
return OrientationToGameKeyEvent

