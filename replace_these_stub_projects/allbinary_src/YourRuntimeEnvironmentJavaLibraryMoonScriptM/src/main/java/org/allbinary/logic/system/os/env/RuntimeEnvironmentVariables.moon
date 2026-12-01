-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.os.env
RuntimeEnvironmentVariables = {}
package.loaded['org.allbinary.logic.system.os.env.RuntimeEnvironmentVariables'] = RuntimeEnvironmentVariables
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
BufferedReader = java_lazy('java.io.BufferedReader')
InputStreamReader = java_lazy('java.io.InputStreamReader')
Properties = java_lazy('java.util.Properties')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
GenericOperatingSystem = java_lazy('org.allbinary.logic.system.os.GenericOperatingSystem')
OperatingSystemFactory = java_lazy('org.allbinary.logic.system.os.OperatingSystemFactory')
OperatingSystems = java_lazy('org.allbinary.logic.system.os.OperatingSystems')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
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
RuntimeEnvironmentVariables.__index = RuntimeEnvironmentVariables
RuntimeEnvironmentVariables.className = 'RuntimeEnvironmentVariables'
RuntimeEnvironmentVariables.javaClassName = 'org.allbinary.logic.system.os.env.RuntimeEnvironmentVariables'
RuntimeEnvironmentVariables._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  return
RuntimeEnvironmentVariables._jinit = (self) ->
  RuntimeEnvironmentVariables._init_fields(self)
  return self
RuntimeEnvironmentVariables.new = (...) ->
  self = setmetatable({}, RuntimeEnvironmentVariables)
  RuntimeEnvironmentVariables._jinit(self, ...)
  return self
RuntimeEnvironmentVariables.getTest1 = =>
  return require('java.lang.System').getProperty('java.java.home')
RuntimeEnvironmentVariables.getVariable = (var) =>
  environmentVariables = self\get()
  return environmentVariables\getProperty(var)
RuntimeEnvironmentVariables.get = =>
  jm_fn_4 = ->
    process = nil
    environmentVariables = Properties.new()
    operatingSystemInterface = OperatingSystemFactory.getInstance()\getOperatingSystemInstance()
    osName = operatingSystemInterface\getName()
    linuxCommand = 'env'
    windowsCommand = 'cmd.exe /c set'
    solarisCommand = linuxCommand
    operatingSystems = OperatingSystems.getInstance()
    if rawequal(((osName < operatingSystems.LINUX and (-1)) or (osName > operatingSystems.LINUX and 1) or 0), 0)
      process = require('java.lang.Runtime').getRuntime()\exec(linuxCommand)
    elseif ((string.find(osName, operatingSystems.WINDOWS, 1, true) or 0) - 1) >= 0
      process = require('java.lang.Runtime').getRuntime()\exec(windowsCommand)
    elseif rawequal(((osName < operatingSystems.SOLARIS and (-1)) or (osName > operatingSystems.SOLARIS and 1) or 0), 0)
      process = require('java.lang.Runtime').getRuntime()\exec(solarisCommand)
    else
      error(require('java.lang.Exception').new(), 0)
    processInputStreamReader = InputStreamReader.new(process\getInputStream())
    bufferedReader = BufferedReader.new(processInputStreamReader)
    keyValuePair = nil
    jm_fn_5 = ->
      keyValuePair = bufferedReader\readLine()
      return keyValuePair
    while not rawequal(((jm_fn_5)()), nil)
      index = ((string.find(keyValuePair, '=', 1, true) or 0) - 1)
      key = string.sub(keyValuePair, (0) + 1, index)
      value = string.sub(keyValuePair, (index + 1) + 1)
      environmentVariables\put(key, value)
    do
      return '__jreturn', environmentVariables
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().OSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'get()', e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
RuntimeEnvironmentVariables.getTempDir = =>
  jm_fn_6 = ->
    do
      return '__jreturn', require('java.lang.System').getProperty('java.io.tmpdir')
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().OSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'getTempDir()', e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
RuntimeEnvironmentVariables.getLibraryPath = =>
  jm_fn_7 = ->
    do
      return '__jreturn', require('java.lang.System').getProperty('java.library.path')
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().OSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'getLibraryPath()', e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
RuntimeEnvironmentVariables.getClassPath = =>
  jm_fn_8 = ->
    do
      return '__jreturn', require('java.lang.System').getProperty('java.class.path')
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().OSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'getClassPath()', e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
RuntimeEnvironmentVariables.updateLibraryPath = (libPath) =>
  jm_fn_9 = ->
    existingPath = self\getLibraryPath()
    require('java.lang.System').setProperty('java.library.path', require('allbinary_java').to_string(require('allbinary_java').to_string(libPath) .. require('allbinary_java').to_string(':')) .. require('allbinary_java').to_string(existingPath))
    return
  try_ok, try_error, try_value = pcall(jm_fn_9)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().OSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'updateLibraryPath()', e)
  return
RuntimeEnvironmentVariables.getUserHome = =>
  jm_fn_10 = ->
    do
      return '__jreturn', require('java.lang.System').getProperty('user.home')
    return
  try_ok, try_error, try_value = pcall(jm_fn_10)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().OSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'getUserHome()', e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
RuntimeEnvironmentVariables.getUserDir = =>
  jm_fn_11 = ->
    do
      return '__jreturn', require('java.lang.System').getProperty('user.dir')
    return
  try_ok, try_error, try_value = pcall(jm_fn_11)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().OSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'getUserDir()', e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
RuntimeEnvironmentVariables.set = =>
  jm_fn_12 = ->
    return
  try_ok, try_error, try_value = pcall(jm_fn_12)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().OSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'get()', e)
  return
RuntimeEnvironmentVariables.setVariable = (var, val) =>
  jm_fn_13 = ->
    process = nil
    operatingSystemInterface = OperatingSystemFactory.getInstance()\getOperatingSystemInstance()
    operatingSystems = OperatingSystems.getInstance()
    osName = operatingSystemInterface\getName()
    windowsCommand = require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('cmd.exe /c set') .. require('allbinary_java').to_string(var)) .. require('allbinary_java').to_string('=')) .. require('allbinary_java').to_string(val)
    if rawequal(((osName < operatingSystems.LINUX and (-1)) or (osName > operatingSystems.LINUX and 1) or 0), 0)
      error(require('java.lang.Exception').new(), 0)
    elseif ((string.find(osName, operatingSystems.WINDOWS, 1, true) or 0) - 1) >= 0
      process = require('java.lang.Runtime').getRuntime()\exec(windowsCommand)
    elseif rawequal(((osName < operatingSystems.SOLARIS and (-1)) or (osName > operatingSystems.SOLARIS and 1) or 0), 0)
      error(require('java.lang.Exception').new(), 0)
    else
      error(require('java.lang.Exception').new(), 0)
    return
  try_ok, try_error, try_value = pcall(jm_fn_13)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().OSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'setVariable()', e)
  return
return RuntimeEnvironmentVariables

