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
OSGIServiceUtil = {}
package.loaded['org.allbinary.osgi.service.OSGIServiceUtil'] = OSGIServiceUtil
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
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
BundleContext = java_lazy('org.osgi.framework.BundleContext')
ServiceReference = java_lazy('org.osgi.framework.ServiceReference')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
OSGIServiceInterface = java_lazy('org.allbinary.osgi.OSGIServiceInterface')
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
OSGIServiceUtil.__index = OSGIServiceUtil
OSGIServiceUtil.className = 'OSGIServiceUtil'
OSGIServiceUtil.javaClassName = 'org.allbinary.osgi.service.OSGIServiceUtil'
OSGIServiceUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
OSGIServiceUtil.getInstance = ->
  return OSGIServiceUtil.instance_f
OSGIServiceUtil._jinit = (self) ->
  OSGIServiceUtil._init_fields(self)
  return self
OSGIServiceUtil.new = (...) ->
  self = setmetatable({}, OSGIServiceUtil)
  OSGIServiceUtil._jinit(self, ...)
  return self
OSGIServiceUtil.getServicesObjectVector = (bundleContext, serviceReferences) =>
  vector = BasicArrayListD.new()
  if not rawequal(serviceReferences, nil)
    size = (serviceReferences.n or (#serviceReferences))
    self.logUtil\putF(require('allbinary_java').to_string('Service References: ') .. require('allbinary_java').to_string(size), self, 'getServicesObjectVector')
    for index = 0, size - 1
      serviceReference = serviceReferences[index + 1]
      if not rawequal(serviceReference, nil)
        osgiServiceInterface = bundleContext\getService(serviceReference)
        if rawequal(osgiServiceInterface, nil)
          error(require('java.lang.Exception').new('No Service For Reference'), 0)
        vector\add(osgiServiceInterface)
  return vector
OSGIServiceUtil.instance_f = OSGIServiceUtil.new()
return OSGIServiceUtil

