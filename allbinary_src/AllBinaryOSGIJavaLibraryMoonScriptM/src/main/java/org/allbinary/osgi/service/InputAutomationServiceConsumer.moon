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
-- package org.allbinary.osgi.service
InputAutomationServiceConsumer = {}
package.loaded['org.allbinary.osgi.service.InputAutomationServiceConsumer'] = InputAutomationServiceConsumer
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
BundleContext = java_lazy('org.osgi.framework.BundleContext')
ServiceReference = java_lazy('org.osgi.framework.ServiceReference')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
OSGIServiceInterface = java_lazy('org.allbinary.osgi.OSGIServiceInterface')
OSGIServiceVisitorInterface = java_lazy('org.allbinary.osgi.OSGIServiceVisitorInterface')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
OSGIServiceUtil = java_lazy('org.allbinary.osgi.service.OSGIServiceUtil')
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
InputAutomationServiceConsumer.__index = InputAutomationServiceConsumer
InputAutomationServiceConsumer.className = 'InputAutomationServiceConsumer'
InputAutomationServiceConsumer.javaClassName = 'org.allbinary.osgi.service.InputAutomationServiceConsumer'
InputAutomationServiceConsumer._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.osgiServiceUtil = OSGIServiceUtil.getInstance()
  if self.registryName == nil
    self.registryName = nil
  if self.bundleContext == nil
    self.bundleContext = nil
  if self.osgiServiceVisitorInterface == nil
    self.osgiServiceVisitorInterface = nil
  return
InputAutomationServiceConsumer._jinit = (self, registryName, bundleContext, osgiServiceVisitorInterface) ->
  InputAutomationServiceConsumer._init_fields(self)
  self\setRegistryName(registryName)
  self\setBundleContext(bundleContext)
  self\setOsgiServiceVisitorInterface(osgiServiceVisitorInterface)
  return self
InputAutomationServiceConsumer.new = (...) ->
  self = setmetatable({}, InputAutomationServiceConsumer)
  InputAutomationServiceConsumer._jinit(self, ...)
  return self
InputAutomationServiceConsumer.process = =>
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.PROCESS)
  vector = self.osgiServiceUtil\getServicesObjectVector(self\getBundleContext(), self\getServiceReferences())
  self.logUtil\putF(require('allbinary_java').to_string(require('allbinary_java').to_string('Processing ') .. require('allbinary_java').to_string(vector\size())) .. require('allbinary_java').to_string(' Services'), self, self.commonStrings.PROCESS)
  size = vector\size()
  osgiServiceInterface = nil
  for index = 0, size - 1
    osgiServiceInterface = vector\get(index)
    if not (self\getOsgiServiceVisitorInterface()\visit(osgiServiceInterface))
      error(require('java.lang.Exception').new(require('allbinary_java').to_string('Unable to process service: ') .. require('allbinary_java').to_string(osgiServiceInterface)), 0)
  return
InputAutomationServiceConsumer.getServiceReferences = =>
  return self\getBundleContext()\getServiceReferences(self\getRegistryName(), nil)
InputAutomationServiceConsumer.getBundleContext = =>
  return self.bundleContext
InputAutomationServiceConsumer.setBundleContext = (aBundleContext) =>
  self.bundleContext = aBundleContext
  return
InputAutomationServiceConsumer.getRegistryName = =>
  return self.registryName
InputAutomationServiceConsumer.setRegistryName = (registryName) =>
  self.registryName = registryName
  return
InputAutomationServiceConsumer.getOsgiServiceVisitorInterface = =>
  return self.osgiServiceVisitorInterface
InputAutomationServiceConsumer.setOsgiServiceVisitorInterface = (osgiServiceVisitorInterface) =>
  self.osgiServiceVisitorInterface = osgiServiceVisitorInterface
  return
return InputAutomationServiceConsumer

