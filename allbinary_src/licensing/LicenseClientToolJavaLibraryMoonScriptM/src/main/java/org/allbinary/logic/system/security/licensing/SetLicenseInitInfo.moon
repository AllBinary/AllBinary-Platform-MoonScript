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
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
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
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
SetLicenseInitInfo.__index = SetLicenseInitInfo
SetLicenseInitInfo.className = 'SetLicenseInitInfo'
SetLicenseInitInfo.javaClassName = 'org.allbinary.logic.system.security.licensing.SetLicenseInitInfo'
SetLicenseInitInfo._init_fields = =>
  self.vector_pSetLicenseInitInfo = BasicArrayListD.new()
  return
SetLicenseInitInfo._jinit = (self, options) ->
  SetLicenseInitInfo._init_fields(self)
  LicenseInitInfoUtil.getInstance()\setFilePath(PrintLicenseInitInfo.PATH + PATH_GLOBALS.getInstance().INIT_PATH)
  for index = 1, (options.n or (#options)) - 1
    self.vector_pSetLicenseInitInfo\add(options[index + 1])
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
    file = File.new(require('allbinary_java').to_string(PrintLicenseInitInfo.PATH) .. 'licenseservers.txt')
    reader = FileReader.new(file)
    lineNumberReader = LineNumberReader.new(reader)
    while lineNumberReader\ready()
      licenseInitInfo\addServer(lineNumberReader\readLine())
    LicenseInitInfoUtil.getInstance()\write(licenseInitInfo)
    LicenseInitInfoUtil.getInstance()\read()
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      io.write(tostring('Error: ' .. require('allbinary_java').to_string(e)))
      print(debug.traceback(tostring(e)))
  if not try_ok
    error(try_error, 0)
  return
SetLicenseInitInfo.main = (args) ->
  initInfo = SetLicenseInitInfo.new(args)
  initInfo\createNewLicenseInitInfo(BasicArrayListD.new())
  return
SetLicenseInitInfo.stdinput = BufferedReader.new(InputStreamReader.new(require('java.lang.System').in_))
return SetLicenseInitInfo

