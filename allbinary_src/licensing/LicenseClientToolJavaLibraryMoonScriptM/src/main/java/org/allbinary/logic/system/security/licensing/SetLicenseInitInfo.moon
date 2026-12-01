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
-- package org.allbinary.logic.system.security.licensing
SetLicenseInitInfo = {}
package.loaded['org.allbinary.logic.system.security.licensing.SetLicenseInitInfo'] = SetLicenseInitInfo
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
LicenseInitInfo = java_lazy('org.allbinary.business.init.LicenseInitInfo')
LicenseInitInfoUtil = java_lazy('org.allbinary.business.init.LicenseInitInfoUtil')
FileFactory = java_lazy('org.allbinary.logic.io.file.FileFactory')
PATH_GLOBALS = java_lazy('org.allbinary.globals.PATH_GLOBALS')
File = java_lazy('java.io.File')
FileReader = java_lazy('java.io.FileReader')
LineNumberReader = java_lazy('java.io.LineNumberReader')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
PrintLicenseInitInfo = java_lazy('org.allbinary.logic.system.security.licensing.PrintLicenseInitInfo')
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
SetLicenseInitInfo.__index = SetLicenseInitInfo
SetLicenseInitInfo.className = 'SetLicenseInitInfo'
SetLicenseInitInfo.javaClassName = 'org.allbinary.logic.system.security.licensing.SetLicenseInitInfo'
SetLicenseInitInfo._init_fields = =>
  self.vector = BasicArrayListD.new()
  return
SetLicenseInitInfo._jinit = (self, options) ->
  SetLicenseInitInfo._init_fields(self)
  LicenseInitInfoUtil.getInstance()\setFilePath(PrintLicenseInitInfo.PATH + PATH_GLOBALS.getInstance().INIT_PATH)
  for index = 1, (options.n or (#options)) - 1
    self.vector\add(options[index + 1])
  return self
SetLicenseInitInfo.new = (...) ->
  self = setmetatable({}, SetLicenseInitInfo)
  SetLicenseInitInfo._jinit(self, ...)
  return self
SetLicenseInitInfo.getLicenseInitInfo = =>
  licenseInitInfoUtil = LicenseInitInfoUtil.getInstance()
  if FileFactory.getInstance()\isFile(licenseInitInfoUtil.INITFILENAME)
    return licenseInitInfoUtil\read()
  else
    return LicenseInitInfo.new()
  return
SetLicenseInitInfo.createNewLicenseInitInfo = (licenceServerVector) =>
  jm_fn_4 = ->
    if rawequal(licenceServerVector, nil)
      error(require('java.lang.Exception').new('null BasicArrayList Passed - Just Make Empty if you want'), 0)
    licenseInitInfo = self\getLicenseInitInfo()
    print('License Serv Example: http://www.dartstatistics.com/LicServ/serverssl.php')
    licenseInitInfo\clearServers()
    file = File.new(require('allbinary_java').to_string(PrintLicenseInitInfo.PATH) .. require('allbinary_java').to_string('licenseservers.txt'))
    reader = FileReader.new(file)
    lineNumberReader = LineNumberReader.new(reader)
    while lineNumberReader\ready()
      licenseInitInfo\addServer(lineNumberReader\readLine())
    LicenseInitInfoUtil.getInstance()\write(licenseInitInfo)
    LicenseInitInfoUtil.getInstance()\read()
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    io.write(tostring(require('allbinary_java').to_string('Error: ') .. require('allbinary_java').to_string(e)))
    print(debug.traceback(tostring(e)))
  return
SetLicenseInitInfo.main = (args) ->
  initInfo = SetLicenseInitInfo.new(args)
  initInfo\createNewLicenseInitInfo(BasicArrayListD.new())
  return
SetLicenseInitInfo.stdinput = BufferedReader.new(InputStreamReader.new(require('java.lang.System').in_))
return SetLicenseInitInfo

