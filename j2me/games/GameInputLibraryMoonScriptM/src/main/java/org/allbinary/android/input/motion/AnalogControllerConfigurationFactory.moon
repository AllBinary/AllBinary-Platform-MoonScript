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
-- package org.allbinary.android.input.motion
AnalogControllerConfigurationFactory = {}
package.loaded['org.allbinary.android.input.motion.AnalogControllerConfigurationFactory'] = AnalogControllerConfigurationFactory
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
AnalogControllerConfigurationEvent = java_lazy('org.allbinary.android.input.motion.event.AnalogControllerConfigurationEvent')
AnalogControllerConfigurationEventHandler = java_lazy('org.allbinary.android.input.motion.event.AnalogControllerConfigurationEventHandler')
ScaleFactorFactory = java_lazy('org.allbinary.logic.math.ScaleFactorFactory')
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
AnalogControllerConfigurationFactory.__index = AnalogControllerConfigurationFactory
AnalogControllerConfigurationFactory.className = 'AnalogControllerConfigurationFactory'
AnalogControllerConfigurationFactory.javaClassName = 'org.allbinary.android.input.motion.AnalogControllerConfigurationFactory'
AnalogControllerConfigurationFactory._init_fields = =>
  self.SCALE_FACTOR = ScaleFactorFactory.getInstance().DEFAULT_SCALE_FACTOR
  self.SCALE_VALUE = ScaleFactorFactory.getInstance().DEFAULT_SCALE_VALUE
  if self.available == nil
    self.available = false
  self.analogControllerConfigurationEvent = AnalogControllerConfigurationEvent.new(self)
  return
AnalogControllerConfigurationFactory.getInstance = ->
  return AnalogControllerConfigurationFactory.instance_f
AnalogControllerConfigurationFactory._jinit = (self) ->
  AnalogControllerConfigurationFactory._init_fields(self)
  return self
AnalogControllerConfigurationFactory.new = (...) ->
  self = setmetatable({}, AnalogControllerConfigurationFactory)
  AnalogControllerConfigurationFactory._jinit(self, ...)
  return self
AnalogControllerConfigurationFactory.isAvailable = =>
  return self.available
AnalogControllerConfigurationFactory.setAvailable = (available) =>
  self.available = available
  AnalogControllerConfigurationEventHandler.getInstance()\fireEvent(self.analogControllerConfigurationEvent)
  return
AnalogControllerConfigurationFactory.instance_f = AnalogControllerConfigurationFactory.new()
return AnalogControllerConfigurationFactory

