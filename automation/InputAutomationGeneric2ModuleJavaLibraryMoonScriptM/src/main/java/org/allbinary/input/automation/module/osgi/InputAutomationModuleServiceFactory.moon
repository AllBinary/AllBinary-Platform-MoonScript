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
-- package org.allbinary.input.automation.module.osgi
InputAutomationModuleServiceFactory = {}
package.loaded['org.allbinary.input.automation.module.osgi.InputAutomationModuleServiceFactory'] = InputAutomationModuleServiceFactory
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
Bundle = java_lazy('org.osgi.framework.Bundle')
ServiceFactory = java_lazy('org.osgi.framework.ServiceFactory')
ServiceRegistration = java_lazy('org.osgi.framework.ServiceRegistration')
InputAutomationModuleService = java_lazy('bundle.input.automation.module.InputAutomationModuleService')
InputAutomationModuleFactoryInterface = java_lazy('org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
InputAutomationModuleServiceFactory.__index = InputAutomationModuleServiceFactory
InputAutomationModuleServiceFactory.className = 'InputAutomationModuleServiceFactory'
InputAutomationModuleServiceFactory.javaClassName = 'org.allbinary.input.automation.module.osgi.InputAutomationModuleServiceFactory'
InputAutomationModuleServiceFactory.java_implements = ' ServiceFactory '
InputAutomationModuleServiceFactory.java_interfaces = ->
  return {ServiceFactory}
InputAutomationModuleServiceFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.inputAutomationModuleInterfaceArray == nil
    self.inputAutomationModuleInterfaceArray = nil
  return
InputAutomationModuleServiceFactory._jinit = (self) ->
  InputAutomationModuleServiceFactory._init_fields(self)
  return self
InputAutomationModuleServiceFactory.new = (...) ->
  self = setmetatable({}, InputAutomationModuleServiceFactory)
  InputAutomationModuleServiceFactory._jinit(self, ...)
  return self
InputAutomationModuleServiceFactory.getService = (bundle, registration) =>
  self.logUtil\putF(self.commonStrings.START, self, 'getService')
  return InputAutomationModuleService.new(self\getInputAutomationModuleInterfaceArray())
InputAutomationModuleServiceFactory.ungetService = (bundle, registration, service) =>
  return
InputAutomationModuleServiceFactory.getInputAutomationModuleInterfaceArray = =>
  return self.inputAutomationModuleInterfaceArray
InputAutomationModuleServiceFactory.setInputAutomationModuleInterfaceArray = (inputAutomationModuleInterfaceArray) =>
  self.inputAutomationModuleInterfaceArray = inputAutomationModuleInterfaceArray
  return
return InputAutomationModuleServiceFactory

