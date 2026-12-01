-- Generated Code Do Not Modify
-- package org.osgi.framework
BundleContext = {}
package.loaded['org.osgi.framework.BundleContext'] = BundleContext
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
Dictionary = java_lazy('java.util.Dictionary')
Bundle = java_lazy('org.osgi.framework.Bundle')
BundleException = java_lazy('org.osgi.framework.BundleException')
InvalidSyntaxException = java_lazy('org.osgi.framework.InvalidSyntaxException')
ServiceReference = java_lazy('org.osgi.framework.ServiceReference')
ServiceRegistration = java_lazy('org.osgi.framework.ServiceRegistration')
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
BundleContext.__index = BundleContext
BundleContext.className = 'BundleContext'
BundleContext.javaClassName = 'org.osgi.framework.BundleContext'
BundleContext.getBundles = =>
  error('abstract method getBundles')
  return
BundleContext.installBundle = (location) =>
  error('abstract method installBundle')
  return
BundleContext.registerService = (clazz, service, properties) =>
  error('abstract method registerService')
  return
BundleContext.getService = (reference) =>
  error('abstract method getService')
  return
BundleContext.getServiceReferences = (clazz, filter) =>
  error('abstract method getServiceReferences')
  return
BundleContext.getServiceReference = (clazz) =>
  error('abstract method getServiceReference')
  return
return BundleContext

