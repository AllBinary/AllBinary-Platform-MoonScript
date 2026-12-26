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
LicenseClientAndServerTest = {}
package.loaded['org.allbinary.logic.system.security.licensing.LicenseClientAndServerTest'] = LicenseClientAndServerTest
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
File = java_lazy('java.io.File')
FileReader = java_lazy('java.io.FileReader')
LineNumberReader = java_lazy('java.io.LineNumberReader')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
LicenseInitInfo = java_lazy('org.allbinary.business.init.LicenseInitInfo')
LicenseInitInfoUtil = java_lazy('org.allbinary.business.init.LicenseInitInfoUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
XmlRpcAbeLicenseRetrievalClient = java_lazy('org.allbinary.logic.system.security.licensing.client.XmlRpcAbeLicenseRetrievalClient')
PATH_GLOBALS = java_lazy('org.allbinary.globals.PATH_GLOBALS')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
AbeLicenseInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeLicenseInterface')
PrintLicenseInitInfo = java_lazy('org.allbinary.logic.system.security.licensing.PrintLicenseInitInfo')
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
LicenseClientAndServerTest.__index = LicenseClientAndServerTest
LicenseClientAndServerTest.className = 'LicenseClientAndServerTest'
LicenseClientAndServerTest.javaClassName = 'org.allbinary.logic.system.security.licensing.LicenseClientAndServerTest'
LicenseClientAndServerTest._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.vector_pLicenseClientAndServerTest = BasicArrayListD.new()
  return
LicenseClientAndServerTest._jinit = (self, options) ->
  LicenseClientAndServerTest._init_fields(self)
  LicenseInitInfoUtil.getInstance()\setFilePath(PrintLicenseInitInfo.PATH + PATH_GLOBALS.getInstance().INIT_PATH)
  for index = 1, (options.n or (#options)) - 1
    self.vector_pLicenseClientAndServerTest\add(options[index + 1])
  if (options.n or (#options)) < 2
    file = File.new(require('allbinary_java').to_string(PrintLicenseInitInfo.PATH) .. 'testlicenseservers.txt')
    reader = FileReader.new(file)
    lineNumberReader = LineNumberReader.new(reader)
    while lineNumberReader\ready()
      self.vector_pLicenseClientAndServerTest\add(lineNumberReader\readLine())
  return self
LicenseClientAndServerTest.new = (...) ->
  self = setmetatable({}, LicenseClientAndServerTest)
  LicenseClientAndServerTest._jinit(self, ...)
  return self
LicenseClientAndServerTest.test = =>
  stringBuffer = StringMaker.new()
  jm_fn_3 = ->
    list = BasicArrayListD.new()
    TESTING = 'Testing with new licence:<br/>'
    PROCESSING = 'Processing: <br/>'
    END = '<br/>End<br/>'
    RESULT = 'Test Result: '
    size = self.vector_pLicenseClientAndServerTest\size()
    for index = 0, size - 1
      stringBuffer\append(TESTING)
      serverName = self.vector_pLicenseClientAndServerTest\get(index)
      jm_fn_4 = ->
        licenseInitInfo = LicenseInitInfo.new()
        licenseInitInfo\addServer(serverName)
        LicenseInitInfoUtil.getInstance()\write(licenseInitInfo)
        abeClientInformation = AbeClientInformationInterfaceFactory.getInstance()
        xmlRpcAbeLicenseClient = XmlRpcAbeLicenseRetrievalClient.new(abeClientInformation)
        abeLicenseInterface = xmlRpcAbeLicenseClient\get(nil)
        if not rawequal(abeLicenseInterface, nil)
          stringBuffer\append(PROCESSING)
          stringBuffer\append(require('allbinary_java').to_string(abeLicenseInterface))
        stringBuffer\append(END)
        self.logUtil\putF(require('allbinary_java').to_string(RESULT) .. require('allbinary_java').to_string(require('allbinary_java').to_string(stringBuffer)), self, 'test')
        stringBuffer\delete(0, stringBuffer\length())
        return
      try_ok, try_error, try_value = pcall(jm_fn_4)
      if not try_ok
        try_error = require('allbinary_java').throwable(try_error)
        if require('allbinary_java').catches(try_error, 'Exception')
          try_ok = true
          e = try_error
          list\add(serverName)
          self.logUtil\put('Test Error: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(stringBuffer)), self, 'test', e)
      if not try_ok
        error(try_error, 0)
    self.logUtil\putF('Total Servers Failed: ' .. require('allbinary_java').to_string(list\size()) .. ' Failed Servers: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(list)), self, 'test')
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put('Test Error: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(stringBuffer)), self, 'test', e)
  if not try_ok
    error(try_error, 0)
  return
LicenseClientAndServerTest.main = (args) ->
  jm_fn_5 = ->
    licensingTest = LicenseClientAndServerTest.new(args)
    licensingTest\test()
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      logUtil = LogUtil.getInstance()
      logUtil\put(CommonStrings.getInstance().EXCEPTION, 'main()', 'main()', e)
  if not try_ok
    error(try_error, 0)
  return
return LicenseClientAndServerTest

