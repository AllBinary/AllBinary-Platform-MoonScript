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
AllBinarySensor = {}
package.loaded['org.allbinary.input.AllBinarySensor'] = AllBinarySensor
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
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
AllBinarySensorListener = require('org.allbinary.input.AllBinarySensorListener')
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
AllBinarySensor.__index = AllBinarySensor
AllBinarySensor.className = 'AllBinarySensor'
AllBinarySensor.javaClassName = 'org.allbinary.input.AllBinarySensor'
AllBinarySensor.java_implements = ' AllBinarySensorListener '
AllBinarySensor.java_interfaces = ->
  return {AllBinarySensorListener}
AllBinarySensor._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  return
AllBinarySensor._jinit = (self) ->
  AllBinarySensor._init_fields(self)
  return self
AllBinarySensor.new = (...) ->
  self = setmetatable({}, AllBinarySensor)
  AllBinarySensor._jinit(self, ...)
  return self
AllBinarySensor.init = =>
  return
AllBinarySensor.update = =>
  return
AllBinarySensor.setMax = (max) ->
  AllBinarySensor.max = max
  return
AllBinarySensor.getMax = ->
  return AllBinarySensor.max
AllBinarySensor.getId = =>
  return AllBinarySensor.getMax()
AllBinarySensor.shutdown = =>
  self.logUtil\putF(self.commonStrings.START, self, 'shutdown')
  return
AllBinarySensor.onSensorChange = =>
  ForcedLogUtil.log(self.commonStrings.NOT_IMPLEMENTED, self)
  return
AllBinarySensor.NULL_ALLBINARY_SENSOR = AllBinarySensor.new()
AllBinarySensor.max = 100
return AllBinarySensor

