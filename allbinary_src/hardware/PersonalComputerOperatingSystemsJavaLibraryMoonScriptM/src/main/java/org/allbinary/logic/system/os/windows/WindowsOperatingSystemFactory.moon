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
-- package org.allbinary.logic.system.os.windows
WindowsOperatingSystemFactory = {}
package.loaded['org.allbinary.logic.system.os.windows.WindowsOperatingSystemFactory'] = WindowsOperatingSystemFactory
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
GenericOperatingSystem = java_lazy('org.allbinary.logic.system.os.GenericOperatingSystem')
NoOperatingSystem = java_lazy('org.allbinary.logic.system.os.NoOperatingSystem')
OperatingSystems = java_lazy('org.allbinary.logic.system.os.OperatingSystems')
SystemProperties = java_lazy('org.allbinary.logic.system.os.SystemProperties')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
WindowsOS = java_lazy('org.allbinary.logic.system.os.windows.WindowsOS')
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
WindowsOperatingSystemFactory.__index = WindowsOperatingSystemFactory
WindowsOperatingSystemFactory.className = 'WindowsOperatingSystemFactory'
WindowsOperatingSystemFactory.javaClassName = 'org.allbinary.logic.system.os.windows.WindowsOperatingSystemFactory'
WindowsOperatingSystemFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
WindowsOperatingSystemFactory.getInstance = ->
  return WindowsOperatingSystemFactory.instance_f
WindowsOperatingSystemFactory._jinit = (self) ->
  WindowsOperatingSystemFactory._init_fields(self)
  return self
WindowsOperatingSystemFactory.new = (...) ->
  self = setmetatable({}, WindowsOperatingSystemFactory)
  WindowsOperatingSystemFactory._jinit(self, ...)
  return self
WindowsOperatingSystemFactory.getOperatingSystemInstance = =>
  jm_fn_4 = ->
    operatingSystems = OperatingSystems.getInstance()
    osName = SystemProperties.getInstance()\getName()
    operatingSystemInterface = nil
    if rawequal(((osName < operatingSystems.WINDOWS_NT and (-1)) or (osName > operatingSystems.WINDOWS_NT and 1) or 0), 0)
      operatingSystemInterface = WindowsOS.new()
    elseif rawequal(((osName < operatingSystems.WINDOWS_10 and (-1)) or (osName > operatingSystems.WINDOWS_10 and 1) or 0), 0)
      operatingSystemInterface = WindowsOS.new()
    elseif rawequal(((osName < operatingSystems.WINDOWS_11 and (-1)) or (osName > operatingSystems.WINDOWS_11 and 1) or 0), 0)
      operatingSystemInterface = WindowsOS.new()
    elseif rawequal(((osName < operatingSystems.WINDOWS2000 and (-1)) or (osName > operatingSystems.WINDOWS2000 and 1) or 0), 0)
      operatingSystemInterface = WindowsOS.new()
    elseif rawequal(((osName < operatingSystems.WINDOWS_XP and (-1)) or (osName > operatingSystems.WINDOWS_XP and 1) or 0), 0)
      operatingSystemInterface = WindowsOS.new()
    elseif rawequal(((osName < operatingSystems.WINDOWS_VISTA and (-1)) or (osName > operatingSystems.WINDOWS_VISTA and 1) or 0), 0)
      operatingSystemInterface = WindowsOS.new()
    else
      if operatingSystems\isUnknownSpecificOSAllowed()
        operatingSystemInterface = WindowsOS.new()
      else
        error(require('java.lang.Exception').new(require('allbinary_java').to_string('Specific Windows OS Not Supported: ') .. require('allbinary_java').to_string(osName)), 0)
    do
      return '__jreturn', operatingSystemInterface
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().FACTORYERROR)
      commonStrings = CommonStrings.getInstance()
      self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.GET_INSTANCE, e)
    return NoOperatingSystem.NO_OPERATING_SYSTEM
  if try_ok and try_error == '__jreturn'
    return try_value
  return
WindowsOperatingSystemFactory.instance_f = WindowsOperatingSystemFactory.new()
return WindowsOperatingSystemFactory

