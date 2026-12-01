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
-- package bundle.input.automation
InputAutomationBundleActivator = {}
package.loaded['bundle.input.automation.InputAutomationBundleActivator'] = InputAutomationBundleActivator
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
InputAutomationConfigurationModuleChangeListener = java_lazy('bundle.input.automation.module.configuration.InputAutomationConfigurationModuleChangeListener')
InputAutomationRobotChangeListener = java_lazy('bundle.input.automation.robot.InputAutomationRobotChangeListener')
InputAutomationJFrame = java_lazy('org.allbinary.input.automation.InputAutomationJFrame')
InputAutomationModuleServiceConsumer = java_lazy('org.allbinary.input.automation.module.osgi.InputAutomationModuleServiceConsumer')
InputAutomationNewBundleRunnable = java_lazy('org.allbinary.input.automation.module.osgi.InputAutomationNewBundleRunnable')
InputAutomationServiceFactory = java_lazy('org.allbinary.input.automation.osgi.InputAutomationServiceFactory')
InputAutomationRobotServiceConsumer = java_lazy('org.allbinary.input.automation.robot.osgi.InputAutomationRobotServiceConsumer')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
OSGIActivatorUtil = java_lazy('org.allbinary.osgi.OSGIActivatorUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
InputAutomationBundleActivatorListenerInterface = require('bundle.input.automation.InputAutomationBundleActivatorListenerInterface')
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
InputAutomationBundleActivator.__index = InputAutomationBundleActivator
InputAutomationBundleActivator.className = 'InputAutomationBundleActivator'
InputAutomationBundleActivator.javaClassName = 'bundle.input.automation.InputAutomationBundleActivator'
InputAutomationBundleActivator.java_implements = ' BundleActivator InputAutomationBundleActivatorListenerInterface '
InputAutomationBundleActivator.java_interfaces = ->
  return {BundleActivator, InputAutomationBundleActivatorListenerInterface}
InputAutomationBundleActivator._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  return
InputAutomationBundleActivator._jinit = (self) ->
  InputAutomationBundleActivator._init_fields(self)
  return self
InputAutomationBundleActivator.new = ->
  return InputAutomationBundleActivator._jinit(setmetatable({}, InputAutomationBundleActivator))
InputAutomationBundleActivator.getBundleContext = ->
  return InputAutomationBundleActivator.bundleContext
InputAutomationBundleActivator.start = (bundleContext) =>
  jm_fn_3 = ->
    self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.START)
    InputAutomationBundleActivator.bundleContext = bundleContext
    InputAutomationBundleActivator.moduleManagementThread = require('java.lang.Thread').new(InputAutomationNewBundleRunnable.new(self))
    InputAutomationBundleActivator.moduleManagementThread\start()
    InputAutomationJFrame.create(self)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.START, e)
    error(e, 0)
  return
InputAutomationBundleActivator.registerAsService = =>
  OSGIActivatorUtil.registerAsService(self\getBundleContext(), InputAutomationServiceFactory.getInstance(), InputAutomationConfigurationModuleChangeListener.javaClassName)
  OSGIActivatorUtil.registerAsService(self\getBundleContext(), InputAutomationServiceFactory.getInstance(), InputAutomationRobotChangeListener.javaClassName)
  return
InputAutomationBundleActivator.useServices = =>
  InputAutomationRobotServiceConsumer.new(self\getBundleContext())\process()
  InputAutomationModuleServiceConsumer.new(self\getBundleContext())\process()
  return
InputAutomationBundleActivator.stop = (context) =>
  self.logUtil\putF(self.commonStrings.START, self, 'stop')
  if not rawequal(InputAutomationJFrame.getInstance(), nil)
    InputAutomationJFrame.destroy()
  else
    self.logUtil\putF('Nothing to stop', self, 'stop')
  return
InputAutomationBundleActivator.moduleManagementThread = nil
InputAutomationBundleActivator.bundleContext = nil
return InputAutomationBundleActivator

