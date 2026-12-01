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
PrintLicenseInitInfo = {}
package.loaded['org.allbinary.logic.system.security.licensing.PrintLicenseInitInfo'] = PrintLicenseInitInfo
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
LicenseInitInfo = java_lazy('org.allbinary.business.init.LicenseInitInfo')
LicenseInitInfoUtil = java_lazy('org.allbinary.business.init.LicenseInitInfoUtil')
FileFactory = java_lazy('org.allbinary.logic.io.file.FileFactory')
PATH_GLOBALS = java_lazy('org.allbinary.globals.PATH_GLOBALS')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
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
PrintLicenseInitInfo.__index = PrintLicenseInitInfo
PrintLicenseInitInfo.className = 'PrintLicenseInitInfo'
PrintLicenseInitInfo.javaClassName = 'org.allbinary.logic.system.security.licensing.PrintLicenseInitInfo'
PrintLicenseInitInfo._jinit = (self, options) ->
  LicenseInitInfoUtil.getInstance()\setFilePath(PrintLicenseInitInfo.PATH + PATH_GLOBALS.getInstance().INIT_PATH)
  return self
PrintLicenseInitInfo.new = (...) ->
  self = setmetatable({}, PrintLicenseInitInfo)
  PrintLicenseInitInfo._jinit(self, ...)
  return self
PrintLicenseInitInfo.getLicenseInitInfo = =>
  licenseInitInfoUtil = LicenseInitInfoUtil.getInstance()
  if FileFactory.getInstance()\isFile(licenseInitInfoUtil\getFilePath())
    return licenseInitInfoUtil\read()
  else
    print(require('allbinary_java').to_string('No Licence File at: ') .. require('allbinary_java').to_string(licenseInitInfoUtil\getFilePath()))
    return LicenseInitInfo.new()
  return
PrintLicenseInitInfo.printInitInfo = =>
  jm_fn_3 = ->
    licenseInitInfo = self\getLicenseInitInfo()
    print(require('allbinary_java').to_string('License ID: ') .. require('allbinary_java').to_string(licenseInitInfo\getLicenseId()))
    list = licenseInitInfo\getServerList()
    size = list\size()
    for index = 0, size - 1
      print(require('allbinary_java').to_string('Lic Serv: ') .. require('allbinary_java').to_string(list\get(index)))
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    io.write(tostring(require('allbinary_java').to_string('Error: ') .. require('allbinary_java').to_string(e)))
    print(debug.traceback(tostring(e)))
  return
PrintLicenseInitInfo.main = (args) ->
  initInfo = PrintLicenseInitInfo.new(args)
  initInfo\printInitInfo()
  return
PrintLicenseInitInfo.PATH = 'G:\\mnt\\bc\\mydev\\work\\allbinary_src\\licensing\\data\\'
return PrintLicenseInitInfo

