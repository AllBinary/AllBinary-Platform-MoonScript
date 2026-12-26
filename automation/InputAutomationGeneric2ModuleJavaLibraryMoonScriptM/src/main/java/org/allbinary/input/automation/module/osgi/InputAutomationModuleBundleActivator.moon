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
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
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
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
InputAutomationModuleBundleActivator.__index = InputAutomationModuleBundleActivator
InputAutomationModuleBundleActivator.className = 'InputAutomationModuleBundleActivator'
InputAutomationModuleBundleActivator.javaClassName = 'org.allbinary.input.automation.module.osgi.InputAutomationModuleBundleActivator'
InputAutomationModuleBundleActivator.java_implements = ' BundleActivator '
InputAutomationModuleBundleActivator.java_interfaces = ->
  return {BundleActivator}
InputAutomationModuleBundleActivator._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.inputAutomationModuleInterface_pInputAutomationModuleBundleActivator == nil
    self.inputAutomationModuleInterface_pInputAutomationModuleBundleActivator = nil
  if self.serviceFactory_pInputAutomationModuleBundleActivator == nil
    self.serviceFactory_pInputAutomationModuleBundleActivator = nil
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
    self.logUtil\putF('No ServiceReference: ' .. require('allbinary_java').to_string(InputAutomationConfigurationModuleChangeListener.javaClassName), self, 'addModules')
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
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\putF(self.commonStrings.EXCEPTION, self, 'addModules')
  if not try_ok
    error(try_error, 0)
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
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\putF(self.commonStrings.EXCEPTION, self, 'removeModules')
  if not try_ok
    error(try_error, 0)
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
  return self.inputAutomationModuleInterface_pInputAutomationModuleBundleActivator
InputAutomationModuleBundleActivator.setInputAutomationModuleInterface = (inputAutomationModuleInterface) =>
  self.inputAutomationModuleInterface_pInputAutomationModuleBundleActivator = inputAutomationModuleInterface
  return
InputAutomationModuleBundleActivator.getServiceFactory = =>
  return self.serviceFactory_pInputAutomationModuleBundleActivator
InputAutomationModuleBundleActivator.setServiceFactory = (serviceObject) =>
  self.serviceFactory_pInputAutomationModuleBundleActivator = serviceObject
  return
return InputAutomationModuleBundleActivator

