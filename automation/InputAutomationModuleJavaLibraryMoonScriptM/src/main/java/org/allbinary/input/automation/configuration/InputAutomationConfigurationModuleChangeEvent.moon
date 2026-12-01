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
-- package org.allbinary.input.automation.configuration
InputAutomationConfigurationModuleChangeEvent = {}
package.loaded['org.allbinary.input.automation.configuration.InputAutomationConfigurationModuleChangeEvent'] = InputAutomationConfigurationModuleChangeEvent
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
InputAutomationModuleConfiguration = java_lazy('org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration')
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
InputAutomationConfigurationModuleChangeEvent.__index = InputAutomationConfigurationModuleChangeEvent
InputAutomationConfigurationModuleChangeEvent.className = 'InputAutomationConfigurationModuleChangeEvent'
InputAutomationConfigurationModuleChangeEvent.javaClassName = 'org.allbinary.input.automation.configuration.InputAutomationConfigurationModuleChangeEvent'
InputAutomationConfigurationModuleChangeEvent._init_fields = =>
  if self.inputAutomationModuleConfiguration == nil
    self.inputAutomationModuleConfiguration = nil
  return
InputAutomationConfigurationModuleChangeEvent._jinit = (self, inputAutomationModuleConfiguration) ->
  InputAutomationConfigurationModuleChangeEvent._init_fields(self)
  self\setInputAutomationModuleConfiguration(inputAutomationModuleConfiguration)
  return self
InputAutomationConfigurationModuleChangeEvent.new = (...) ->
  self = setmetatable({}, InputAutomationConfigurationModuleChangeEvent)
  InputAutomationConfigurationModuleChangeEvent._jinit(self, ...)
  return self
InputAutomationConfigurationModuleChangeEvent.getInputAutomationModuleConfiguration = =>
  return self.inputAutomationModuleConfiguration
InputAutomationConfigurationModuleChangeEvent.setInputAutomationModuleConfiguration = (inputAutomationModuleConfiguration) =>
  self.inputAutomationModuleConfiguration = inputAutomationModuleConfiguration
  return
return InputAutomationConfigurationModuleChangeEvent

