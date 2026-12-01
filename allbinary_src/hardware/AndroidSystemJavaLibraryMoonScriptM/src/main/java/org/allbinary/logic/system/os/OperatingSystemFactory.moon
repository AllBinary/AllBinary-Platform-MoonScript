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
-- package org.allbinary.logic.system.os
OperatingSystemFactory = {}
package.loaded['org.allbinary.logic.system.os.OperatingSystemFactory'] = OperatingSystemFactory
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
AndroidOperatingSystemFactory = java_lazy('org.allbinary.logic.system.os.android.AndroidOperatingSystemFactory')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
GenericOperatingSystem = java_lazy('org.allbinary.logic.system.os.GenericOperatingSystem')
NoOperatingSystem = java_lazy('org.allbinary.logic.system.os.NoOperatingSystem')
OperatingSystems = java_lazy('org.allbinary.logic.system.os.OperatingSystems')
SystemProperties = java_lazy('org.allbinary.logic.system.os.SystemProperties')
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
OperatingSystemFactory.__index = OperatingSystemFactory
OperatingSystemFactory.className = 'OperatingSystemFactory'
OperatingSystemFactory.javaClassName = 'org.allbinary.logic.system.os.OperatingSystemFactory'
OperatingSystemFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.genericOperatingSystem = NoOperatingSystem.NO_OPERATING_SYSTEM
  self.hasDetected = false
  return
OperatingSystemFactory.getInstance = ->
  return OperatingSystemFactory.instance_f
OperatingSystemFactory._jinit = (self) ->
  OperatingSystemFactory._init_fields(self)
  return self
OperatingSystemFactory.new = (...) ->
  self = setmetatable({}, OperatingSystemFactory)
  OperatingSystemFactory._jinit(self, ...)
  return self
OperatingSystemFactory.getOperatingSystemInstance = =>
  commonStrings = CommonStrings.getInstance()
  jm_fn_4 = ->
    systemProperties = SystemProperties.getInstance()
    osName = systemProperties\getName()
    if not (self.hasDetected)
      self.hasDetected = true
      if ((string.find(osName, OperatingSystems.getInstance().ANDROID, 1, true) or 0) - 1) >= 0
        self.logUtil\putF('Found a Android OS', self, commonStrings.GET_INSTANCE)
        self.genericOperatingSystem = AndroidOperatingSystemFactory.getInstance()\getOperatingSystemInstance()
        self.logUtil\putF(tostring(StringMaker.new()\append('Operating System Info: ')\append(tostring(self.genericOperatingSystem))), self, commonStrings.GET_INSTANCE)
      elseif ((string.find(osName, OperatingSystems.getInstance().HARMONY, 1, true) or 0) - 1) >= 0
        self.logUtil\putF('Found a Harmony OS', self, commonStrings.GET_INSTANCE)
        self.genericOperatingSystem = AndroidOperatingSystemFactory.getInstance()\getOperatingSystemInstance()
        self.logUtil\putF(tostring(StringMaker.new()\append('Operating System Info: ')\append(tostring(self.genericOperatingSystem))), self, commonStrings.GET_INSTANCE)
      else
        error(require('java.lang.Exception').new(tostring(StringMaker.new()\append('OS Not Supported: ')\append(osName))), 0)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.genericOperatingSystem = NoOperatingSystem.NO_OPERATING_SYSTEM
    self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.GET_INSTANCE, e)
  return self.genericOperatingSystem
OperatingSystemFactory.instance_f = OperatingSystemFactory.new()
return OperatingSystemFactory

