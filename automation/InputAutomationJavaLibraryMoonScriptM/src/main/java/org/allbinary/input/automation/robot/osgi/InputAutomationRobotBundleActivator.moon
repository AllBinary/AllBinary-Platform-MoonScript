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
-- package org.allbinary.input.automation.robot.osgi
InputAutomationRobotBundleActivator = {}
package.loaded['org.allbinary.input.automation.robot.osgi.InputAutomationRobotBundleActivator'] = InputAutomationRobotBundleActivator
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
InputAutomationRobotChangeListener = java_lazy('bundle.input.automation.robot.InputAutomationRobotChangeListener')
InputAutomationRobotServiceInterface = java_lazy('bundle.input.automation.robot.InputAutomationRobotServiceInterface')
InputRobotInterface = java_lazy('org.allbinary.input.automation.robot.InputRobotInterface')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
OSGIActivatorUtil = java_lazy('org.allbinary.osgi.OSGIActivatorUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
InputAutomationRobotChangeEvent = java_lazy('org.allbinary.input.automation.robot.osgi.InputAutomationRobotChangeEvent')
InputAutomationRobotUtil = java_lazy('org.allbinary.input.automation.robot.osgi.InputAutomationRobotUtil')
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
InputAutomationRobotBundleActivator.__index = InputAutomationRobotBundleActivator
InputAutomationRobotBundleActivator.className = 'InputAutomationRobotBundleActivator'
InputAutomationRobotBundleActivator.javaClassName = 'org.allbinary.input.automation.robot.osgi.InputAutomationRobotBundleActivator'
InputAutomationRobotBundleActivator.java_implements = ' BundleActivator '
InputAutomationRobotBundleActivator.java_interfaces = ->
  return {BundleActivator}
InputAutomationRobotBundleActivator._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.inputRobotInterface == nil
    self.inputRobotInterface = nil
  if self.serviceFactory == nil
    self.serviceFactory = nil
  return
InputAutomationRobotBundleActivator._jinit = (self) ->
  InputAutomationRobotBundleActivator._init_fields(self)
  self\init()
  return self
InputAutomationRobotBundleActivator.new = (...) ->
  self = setmetatable({}, InputAutomationRobotBundleActivator)
  InputAutomationRobotBundleActivator._jinit(self, ...)
  return self
InputAutomationRobotBundleActivator.init = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
InputAutomationRobotBundleActivator.registerAsService = (bundleContext) =>
  OSGIActivatorUtil.registerAsService(bundleContext, self\getServiceFactory(), InputAutomationRobotServiceInterface.javaClassName)
  return
InputAutomationRobotBundleActivator.getInputAutomationRobotChangeListener = (context) =>
  serviceReference = context\getServiceReference(InputAutomationRobotChangeListener.javaClassName)
  if not rawequal(serviceReference, nil)
    inputAutomationRobotChangeListener = context\getService(serviceReference)
    if rawequal(inputAutomationRobotChangeListener, nil)
      error(require('java.lang.Exception').new('No Service For ServiceReference'), 0)
    return inputAutomationRobotChangeListener
  else
    self.logUtil\putF(require('allbinary_java').to_string('No ServiceReference: ') .. require('allbinary_java').to_string(InputAutomationRobotChangeListener.javaClassName), self, 'getInputAutomationRobotChangeListener')
    return nil
  return
InputAutomationRobotBundleActivator.addRobots = (context) =>
  jm_fn_4 = ->
    self.logUtil\putF(self.commonStrings.START, self, 'addRobots')
    inputAutomationRobotChangeListener = self\getInputAutomationRobotChangeListener(context)
    if not rawequal(inputAutomationRobotChangeListener, nil)
      for index = 0, (self\getInputRobotInterface().n or (#self\getInputRobotInterface())) - 1
        inputAutomationRobotChangeEvent = InputAutomationRobotUtil.getChangeEvent(self\getInputRobotInterface()[index + 1])
        inputAutomationRobotChangeListener\onAdd(inputAutomationRobotChangeEvent)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\putF(self.commonStrings.EXCEPTION, self, 'addModules')
  return
InputAutomationRobotBundleActivator.removeRobots = (context) =>
  jm_fn_5 = ->
    self.logUtil\putF(self.commonStrings.START, self, 'removeRobots')
    inputAutomationRobotChangeListener = self\getInputAutomationRobotChangeListener(context)
    if not rawequal(inputAutomationRobotChangeListener, nil)
      for index = 0, (self\getInputRobotInterface().n or (#self\getInputRobotInterface())) - 1
        inputAutomationRobotChangeEvent = InputAutomationRobotUtil.getChangeEvent(self\getInputRobotInterface()[index + 1])
        inputAutomationRobotChangeListener\onRemove(inputAutomationRobotChangeEvent)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\putF(self.commonStrings.EXCEPTION, self, 'removeRobots')
  return
InputAutomationRobotBundleActivator.start = (context) =>
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.START)
  self\addRobots(context)
  self\registerAsService(context)
  return
InputAutomationRobotBundleActivator.stop = (context) =>
  self.logUtil\putF('Stop', self, self.commonStrings.START)
  self\removeRobots(context)
  return
InputAutomationRobotBundleActivator.getServiceFactory = =>
  return self.serviceFactory
InputAutomationRobotBundleActivator.setServiceFactory = (serviceObject) =>
  self.serviceFactory = serviceObject
  return
InputAutomationRobotBundleActivator.getInputRobotInterface = =>
  return self.inputRobotInterface
InputAutomationRobotBundleActivator.setInputRobotInterface = (inputRobotInterface) =>
  self.inputRobotInterface = inputRobotInterface
  return
return InputAutomationRobotBundleActivator

