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
-- package org.allbinary.bundle.logic.system.loader
CryptServiceFactory = {}
package.loaded['org.allbinary.bundle.logic.system.loader.CryptServiceFactory'] = CryptServiceFactory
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
CryptService = java_lazy('org.allbinary.bundle.logic.system.loader.CryptService')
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
CryptServiceFactory.__index = CryptServiceFactory
CryptServiceFactory.className = 'CryptServiceFactory'
CryptServiceFactory.javaClassName = 'org.allbinary.bundle.logic.system.loader.CryptServiceFactory'
CryptServiceFactory.java_implements = ' ServiceFactory '
CryptServiceFactory.java_interfaces = ->
  return {ServiceFactory}
CryptServiceFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.cryptService = CryptService.new()
  return
CryptServiceFactory._jinit = (self) ->
  CryptServiceFactory._init_fields(self)
  return self
CryptServiceFactory.new = (...) ->
  self = setmetatable({}, CryptServiceFactory)
  CryptServiceFactory._jinit(self, ...)
  return self
CryptServiceFactory.getService = (bundle, registration) =>
  self.logUtil\putF(self.commonStrings.START, self, 'getService')
  return self.cryptService
CryptServiceFactory.ungetService = (bundle, registration, service) =>
  return
return CryptServiceFactory

