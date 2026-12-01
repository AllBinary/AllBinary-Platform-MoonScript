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
-- package org.allbinary.bundle.logic.preloader
AllBinaryPreloaderActivator = {}
package.loaded['org.allbinary.bundle.logic.preloader.AllBinaryPreloaderActivator'] = AllBinaryPreloaderActivator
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
ServiceReference = java_lazy('org.osgi.framework.ServiceReference')
ServiceRegistration = java_lazy('org.osgi.framework.ServiceRegistration')
CryptServiceFactory = java_lazy('org.allbinary.bundle.logic.system.loader.CryptServiceFactory')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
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
AllBinaryPreloaderActivator.__index = AllBinaryPreloaderActivator
AllBinaryPreloaderActivator.className = 'AllBinaryPreloaderActivator'
AllBinaryPreloaderActivator.javaClassName = 'org.allbinary.bundle.logic.preloader.AllBinaryPreloaderActivator'
AllBinaryPreloaderActivator.java_implements = ' BundleActivator '
AllBinaryPreloaderActivator.java_interfaces = ->
  return {BundleActivator}
AllBinaryPreloaderActivator._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  return
AllBinaryPreloaderActivator._jinit = (self) ->
  AllBinaryPreloaderActivator._init_fields(self)
  return self
AllBinaryPreloaderActivator.new = (...) ->
  self = setmetatable({}, AllBinaryPreloaderActivator)
  AllBinaryPreloaderActivator._jinit(self, ...)
  return self
AllBinaryPreloaderActivator.getBundleContext = ->
  return AllBinaryPreloaderActivator.context
AllBinaryPreloaderActivator.start = (context) =>
  jm_fn_4 = ->
    self.logUtil\putF(self.commonStrings.START, self, 'start')
    AllBinaryPreloaderActivator.context = context
    self\registerAsService()
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'start', e)
    error(e, 0)
  return
AllBinaryPreloaderActivator.registerAsService = =>
  properties = StdUtil.getInstance()\createHashtable()
  serviceRegistration = AllBinaryPreloaderActivator.context\registerService(AllBinaryPreloaderActivator.CRYPT_REGISTRY_NAME, CryptServiceFactory.new(), properties)
  serviceReference = serviceRegistration\getReference()
  serviceReference = AllBinaryPreloaderActivator.context\getServiceReference(AllBinaryPreloaderActivator.CRYPT_REGISTRY_NAME)
  if rawequal(serviceReference, nil)
    error(require('java.lang.Exception').new('No Such Service Reference'), 0)
  return
AllBinaryPreloaderActivator.stop = (context) =>
  self.logUtil\putF(self.commonStrings.START, self, 'stop')
  return
AllBinaryPreloaderActivator.context = nil
AllBinaryPreloaderActivator.CRYPT_REGISTRY_NAME = 'bundle.abcs.logic.system.loader.CryptService'
return AllBinaryPreloaderActivator

