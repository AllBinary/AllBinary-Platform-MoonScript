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
InputAutomationModuleBundleActivator = {}
package.loaded['org.allbinary.input.automation.module.osgi.InputAutomationModuleBundleActivator'] = InputAutomationModuleBundleActivator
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
BundleActivator = java_lazy('org.osgi.framework.BundleActivator')
BundleContext = java_lazy('org.osgi.framework.BundleContext')
ServiceFactory = java_lazy('org.osgi.framework.ServiceFactory')
ServiceReference = java_lazy('org.osgi.framework.ServiceReference')
InputAutomationModuleServiceInterface = java_lazy('bundle.input.automation.module.InputAutomationModuleServiceInterface')
InputAutomationConfigurationModuleChangeListener = java_lazy('bundle.input.automation.module.configuration.InputAutomationConfigurationModuleChangeListener')
InputAutomationConfigurationModuleChangeEvent = java_lazy('org.allbinary.input.automation.configuration.InputAutomationConfigurationModuleChangeEvent')
InputAutomationConfigurationUtil = java_lazy('org.allbinary.input.automation.configuration.InputAutomationConfigurationUtil')
InputAutomationModuleFactoryInterface = java_lazy('org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
OSGIActivatorUtil = java_lazy('org.allbinary.osgi.OSGIActivatorUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
InputAutomationModuleBundleActivator.__index = InputAutomationModuleBundleActivator
InputAutomationModuleBundleActivator.className = 'InputAutomationModuleBundleActivator'
InputAutomationModuleBundleActivator.javaClassName = 'org.allbinary.input.automation.module.osgi.InputAutomationModuleBundleActivator'
InputAutomationModuleBundleActivator.java_implements = ' BundleActivator '
InputAutomationModuleBundleActivator.java_interfaces = ->
  return {BundleActivator}
InputAutomationModuleBundleActivator._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.inputAutomationModuleInterface == nil
    self.inputAutomationModuleInterface = nil
  if self.serviceFactory == nil
    self.serviceFactory = nil
  return
InputAutomationModuleBundleActivator._jinit = (self) ->
  InputAutomationModuleBundleActivator._init_fields(self)
  self\init()
  return self
InputAutomationModuleBundleActivator.new = (...) ->
  self = setmetatable({}, InputAutomationModuleBundleActivator)
  InputAutomationModuleBundleActivator._jinit(self, ...)
  return self
InputAutomationModuleBundleActivator.init = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
InputAutomationModuleBundleActivator.getInputAutomationConfigurationModuleChangeListener = (context) =>
  serviceReference = context\getServiceReference(InputAutomationConfigurationModuleChangeListener.javaClassName)
  if not rawequal(serviceReference, nil)
    inputAutomationConfigurationModuleChangeListener = context\getService(serviceReference)
    if rawequal(inputAutomationConfigurationModuleChangeListener, nil)
      error(require('java.lang.Exception').new('No Service For ServiceReference'), 0)
    return inputAutomationConfigurationModuleChangeListener
  else
    self.logUtil\putF(require('allbinary_java').to_string('No ServiceReference: ') .. require('allbinary_java').to_string(InputAutomationConfigurationModuleChangeListener.javaClassName), self, 'addModules')
    return nil
  return
InputAutomationModuleBundleActivator.addModules = (context) =>
  jm_fn_4 = ->
    self.logUtil\putF(self.commonStrings.START, self, 'addModules')
    inputAutomationConfigurationModuleChangeListener = self\getInputAutomationConfigurationModuleChangeListener(context)
    if not rawequal(inputAutomationConfigurationModuleChangeListener, nil)
      for index = 0, (self\getInputAutomationModuleInterface().n or (#self\getInputAutomationModuleInterface())) - 1
        inputAutomationConfigurationModuleChangeEvent = InputAutomationConfigurationUtil.getChangeEvent(self\getInputAutomationModuleInterface()[index + 1])
        inputAutomationConfigurationModuleChangeListener\onAdd(inputAutomationConfigurationModuleChangeEvent)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\putF(self.commonStrings.EXCEPTION, self, 'addModules')
  return
InputAutomationModuleBundleActivator.registerAsService = (bundleContext) =>
  OSGIActivatorUtil.registerAsService(bundleContext, self\getServiceFactory(), InputAutomationModuleServiceInterface.javaClassName)
  return
InputAutomationModuleBundleActivator.removeModules = (context) =>
  jm_fn_5 = ->
    self.logUtil\putF(self.commonStrings.START, self, 'removeModules')
    inputAutomationConfigurationModuleChangeListener = self\getInputAutomationConfigurationModuleChangeListener(context)
    if not rawequal(inputAutomationConfigurationModuleChangeListener, nil)
      for index = 0, (self\getInputAutomationModuleInterface().n or (#self\getInputAutomationModuleInterface())) - 1
        inputAutomationConfigurationModuleChangeEvent = InputAutomationConfigurationUtil.getChangeEvent(self\getInputAutomationModuleInterface()[index + 1])
        inputAutomationConfigurationModuleChangeListener\onRemove(inputAutomationConfigurationModuleChangeEvent)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\putF(self.commonStrings.EXCEPTION, self, 'removeModules')
  return
InputAutomationModuleBundleActivator.start = (context) =>
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.START)
  self\addModules(context)
  self\registerAsService(context)
  return
InputAutomationModuleBundleActivator.stop = (context) =>
  self.logUtil\putF(self.commonStrings.START, self, 'stop')
  self\removeModules(context)
  return
InputAutomationModuleBundleActivator.getInputAutomationModuleInterface = =>
  return self.inputAutomationModuleInterface
InputAutomationModuleBundleActivator.setInputAutomationModuleInterface = (inputAutomationModuleInterface) =>
  self.inputAutomationModuleInterface = inputAutomationModuleInterface
  return
InputAutomationModuleBundleActivator.getServiceFactory = =>
  return self.serviceFactory
InputAutomationModuleBundleActivator.setServiceFactory = (serviceObject) =>
  self.serviceFactory = serviceObject
  return
return InputAutomationModuleBundleActivator

