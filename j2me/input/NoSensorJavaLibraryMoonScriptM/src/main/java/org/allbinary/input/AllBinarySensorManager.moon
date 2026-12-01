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
-- package org.allbinary.input
AllBinarySensorManager = {}
package.loaded['org.allbinary.input.AllBinarySensorManager'] = AllBinarySensorManager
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
AccelerometerSensorFactory = java_lazy('org.allbinary.input.accelerometer.AccelerometerSensorFactory')
GyroSensorFactory = java_lazy('org.allbinary.input.gyro.GyroSensorFactory')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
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
AllBinarySensorManager.__index = AllBinarySensorManager
AllBinarySensorManager.className = 'AllBinarySensorManager'
AllBinarySensorManager.javaClassName = 'org.allbinary.input.AllBinarySensorManager'
AllBinarySensorManager._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.ORIENTATION_SENSOR_INPUT = 'Orientation Sensor Input'
  self.ORIENTATION_TYPE = 'Orientation Type'
  self.list = BasicArrayListD.new()
  return
AllBinarySensorManager.getInstance = ->
  if rawequal(AllBinarySensorManager.instance_f, NullUtil.getInstance().NULL_OBJECT)
    AllBinarySensorManager.instance_f = AllBinarySensorManager.new()
  return AllBinarySensorManager.instance_f
AllBinarySensorManager._jinit = (self) ->
  AllBinarySensorManager._init_fields(self)
  jm_fn_3 = ->
    GyroSensorFactory.init()
    AccelerometerSensorFactory.init()
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
  return self
AllBinarySensorManager.new = (...) ->
  self = setmetatable({}, AllBinarySensorManager)
  AllBinarySensorManager._jinit(self, ...)
  return self
AllBinarySensorManager.init = =>
  return
AllBinarySensorManager.getSensorNamesList = =>
  return self.list
AllBinarySensorManager.shutdown = =>
  return
AllBinarySensorManager.instance_f = NullUtil.getInstance().NULL_OBJECT
return AllBinarySensorManager

