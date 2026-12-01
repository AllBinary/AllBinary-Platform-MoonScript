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
LicenseClientAndServerTest.__index = LicenseClientAndServerTest
LicenseClientAndServerTest.className = 'LicenseClientAndServerTest'
LicenseClientAndServerTest.javaClassName = 'org.allbinary.logic.system.security.licensing.LicenseClientAndServerTest'
LicenseClientAndServerTest._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.vector = BasicArrayListD.new()
  return
LicenseClientAndServerTest._jinit = (self, options) ->
  LicenseClientAndServerTest._init_fields(self)
  LicenseInitInfoUtil.getInstance()\setFilePath(PrintLicenseInitInfo.PATH + PATH_GLOBALS.getInstance().INIT_PATH)
  for index = 1, (options.n or (#options)) - 1
    self.vector\add(options[index + 1])
  if (options.n or (#options)) < 2
    file = File.new(require('allbinary_java').to_string(PrintLicenseInitInfo.PATH) .. require('allbinary_java').to_string('testlicenseservers.txt'))
    reader = FileReader.new(file)
    lineNumberReader = LineNumberReader.new(reader)
    while lineNumberReader\ready()
      self.vector\add(lineNumberReader\readLine())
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
    size = self.vector\size()
    for index = 0, size - 1
      stringBuffer\append(TESTING)
      serverName = self.vector\get(index)
      jm_fn_4 = ->
        licenseInitInfo = LicenseInitInfo.new()
        licenseInitInfo\addServer(serverName)
        LicenseInitInfoUtil.getInstance()\write(licenseInitInfo)
        abeClientInformation = AbeClientInformationInterfaceFactory.getInstance()
        xmlRpcAbeLicenseClient = XmlRpcAbeLicenseRetrievalClient.new(abeClientInformation)
        abeLicenseInterface = xmlRpcAbeLicenseClient\get(nil)
        if not rawequal(abeLicenseInterface, nil)
          stringBuffer\append(PROCESSING)
          stringBuffer\append(tostring(abeLicenseInterface))
        stringBuffer\append(END)
        self.logUtil\putF(require('allbinary_java').to_string(RESULT) .. require('allbinary_java').to_string(tostring(stringBuffer)), self, 'test')
        stringBuffer\delete(0, stringBuffer\length())
        return
      try_ok, try_error, try_value = pcall(jm_fn_4)
      if not try_ok
        e = try_error
        if type(e) != 'table'
          e = require('java.lang.RuntimeException').new(tostring(e))
        list\add(serverName)
        self.logUtil\put(require('allbinary_java').to_string('Test Error: ') .. require('allbinary_java').to_string(tostring(stringBuffer)), self, 'test', e)
    self.logUtil\putF(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('Total Servers Failed: ') .. require('allbinary_java').to_string(list\size())) .. require('allbinary_java').to_string(' Failed Servers: ')) .. require('allbinary_java').to_string(tostring(list)), self, 'test')
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(require('allbinary_java').to_string('Test Error: ') .. require('allbinary_java').to_string(tostring(stringBuffer)), self, 'test', e)
  return
LicenseClientAndServerTest.main = (args) ->
  jm_fn_5 = ->
    licensingTest = LicenseClientAndServerTest.new(args)
    licensingTest\test()
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    logUtil = LogUtil.getInstance()
    logUtil\put(CommonStrings.getInstance().EXCEPTION, 'main()', 'main()', e)
  return
return LicenseClientAndServerTest

