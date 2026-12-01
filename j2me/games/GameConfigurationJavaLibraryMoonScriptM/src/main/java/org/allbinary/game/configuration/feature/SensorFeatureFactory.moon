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
-- package org.allbinary.game.configuration.feature
SensorFeatureFactory = {}
package.loaded['org.allbinary.game.configuration.feature.SensorFeatureFactory'] = SensorFeatureFactory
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
SensorFeature = java_lazy('org.allbinary.game.configuration.feature.SensorFeature')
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
SensorFeatureFactory.__index = SensorFeatureFactory
SensorFeatureFactory.className = 'SensorFeatureFactory'
SensorFeatureFactory.javaClassName = 'org.allbinary.game.configuration.feature.SensorFeatureFactory'
SensorFeatureFactory._init_fields = =>
  self.NO_ORIENTATION = SensorFeature.new('No Orientation')
  self.ORIENTATION_SENSORS = SensorFeature.new('Orientation Sensors')
  self.SIMULATED_ORIENTATION_SENSORS = SensorFeature.new('Simulated Orientation Sensors')
  self.YAW = SensorFeature.new('Yaw')
  self.YAW_MINUS_RIGHT_PLUS_LEFT = SensorFeature.new('Yaw -Right +Left')
  self.YAW_MINUS_LEFT_PLUS_RIGHT = SensorFeature.new('Yaw -Left +Right ')
  self.PITCH = SensorFeature.new('Pitch')
  self.ROLL = SensorFeature.new('Roll')
  return
SensorFeatureFactory.getInstance = ->
  return SensorFeatureFactory.instance_f
SensorFeatureFactory._jinit = (self) ->
  SensorFeatureFactory._init_fields(self)
  return self
SensorFeatureFactory.new = (...) ->
  self = setmetatable({}, SensorFeatureFactory)
  SensorFeatureFactory._jinit(self, ...)
  return self
SensorFeatureFactory.instance_f = SensorFeatureFactory.new()
return SensorFeatureFactory

