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
-- package org.allbinary.business.init
LicenseInitInfoUtil = {}
package.loaded['org.allbinary.business.init.LicenseInitInfoUtil'] = LicenseInitInfoUtil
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
TsUtil = java_lazy('org.allbinary.TsUtil')
PATH_GLOBALS = java_lazy('org.allbinary.globals.PATH_GLOBALS')
URLGLOBALS = java_lazy('org.allbinary.globals.URLGLOBALS')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbDataInputStream = java_lazy('org.allbinary.logic.io.AbDataInputStream')
AbDataOutputStream = java_lazy('org.allbinary.logic.io.AbDataOutputStream')
AbFileInputStream = java_lazy('org.allbinary.logic.io.AbFileInputStream')
DataOutputStreamFactory = java_lazy('org.allbinary.logic.io.DataOutputStreamFactory')
FileStreamFactory = java_lazy('org.allbinary.logic.io.FileStreamFactory')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
DatabaseEncoder = java_lazy('org.allbinary.logic.system.security.crypt.DatabaseEncoder')
WeakCrypt = java_lazy('org.allbinary.logic.system.security.crypt.WeakCrypt')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
LicenseInitInfo = java_lazy('org.allbinary.business.init.LicenseInitInfo')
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
LicenseInitInfoUtil.__index = LicenseInitInfoUtil
LicenseInitInfoUtil.className = 'LicenseInitInfoUtil'
LicenseInitInfoUtil.javaClassName = 'org.allbinary.business.init.LicenseInitInfoUtil'
LicenseInitInfoUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.stringUtil = StringUtil.getInstance()
  self.INITFILENAME = 'licenseinitdata.dat'
  self.ABOUT = 'about'
  self.PRIVACY_POLICY = 'privacy_policy'
  self.filePath = self.stringUtil.EMPTY_STRING
  return
LicenseInitInfoUtil._jinit = (self) ->
  LicenseInitInfoUtil._init_fields(self)
  return self
LicenseInitInfoUtil.new = ->
  return LicenseInitInfoUtil._jinit(setmetatable({}, LicenseInitInfoUtil))
LicenseInitInfoUtil.getInstance = ->
  return LicenseInitInfoUtil.instance_f
LicenseInitInfoUtil.setFilePath = (filePath) =>
  self.filePath = filePath
  return
LicenseInitInfoUtil.write = (initData) =>
  if rawequal(self.filePath, self.stringUtil.EMPTY_STRING)
    self.filePath = URLGLOBALS.getMainPath() + PATH_GLOBALS.getInstance().INIT_PATH
  jm_fn_4 = ->
    tsUtil = TsUtil.getInstance()
    dataOutputStream = DataOutputStreamFactory.getInstance()\getInstance(self.filePath, self.INITFILENAME)
    licenseIdCrypted = tsUtil\getByteArray(WeakCrypt.new(1)\encrypt(initData\getLicenseId()))
    dataOutputStream\writeUTF(DatabaseEncoder.encode(licenseIdCrypted))
    numberOfLicenseServers = initData\getNumberOfServers()
    dataOutputStream\writeInt(numberOfLicenseServers)
    licenseServerCrypted = nil
    for index = 0, numberOfLicenseServers - 1
      licenseServerCrypted = tsUtil\getByteArray(WeakCrypt.new(3)\encrypt(initData\getServer(index)))
      dataOutputStream\writeUTF(DatabaseEncoder.encode(licenseServerCrypted))
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(require('allbinary_java').to_string('Command Failed: ') .. require('allbinary_java').to_string(self.INITFILENAME), self, 'write', e)
    FileStreamFactory.getInstance()\delete(self.filePath, self.INITFILENAME)
    error(e, 0)
  return
LicenseInitInfoUtil.read = =>
  return self\readAgain(0)
LicenseInitInfoUtil.readAgain = (initializeCounter) =>
  METHOD_NAME = 'readAgain'
  if rawequal(self.filePath, self.stringUtil.EMPTY_STRING)
    self.filePath = URLGLOBALS.getMainPath() + PATH_GLOBALS.getInstance().INIT_PATH
  jm_fn_5 = ->
    self.logUtil\putF(require('allbinary_java').to_string('LicenseInitInfo File: ') .. require('allbinary_java').to_string(self.INITFILENAME), self, METHOD_NAME)
    fileStreamFactory = FileStreamFactory.getInstance()
    iFile = fileStreamFactory\getFileInputStreamInstance(self.filePath, self.INITFILENAME)
    if not rawequal(iFile, nil)
      iData = AbDataInputStream.new(iFile)
      initInfo = LicenseInitInfo.new()
      decodedByteArray = DatabaseEncoder.decode(iData\readUTF())
      jm_fn_6 = (value) ->
        parts = {}
        for index = 1, value.n or (#value)
          parts[index] = string.char(value[index] & 0xFF)
        return table.concat(parts)
      licenseIdDecoded = (jm_fn_6)(decodedByteArray)
      initInfo\setLicenseId(WeakCrypt.new(1)\decrypt(licenseIdDecoded))
      numberOfLicenseServers = iData\readInt()
      NEXT_FILE = tostring(StringMaker.new()\append(CommonLabels.getInstance().NEXT)\append(' License Server From File: '))
      licenseServerDecoded = nil
      for index = 0, numberOfLicenseServers - 1
        decodedByteArray = DatabaseEncoder.decode(iData\readUTF())
        jm_fn_7 = (value) ->
          parts = {}
          for index = 1, value.n or (#value)
            parts[index] = string.char(value[index] & 0xFF)
          return table.concat(parts)
        licenseServerDecoded = (jm_fn_7)(decodedByteArray)
        initInfo\setServer(WeakCrypt.new(3)\decrypt(licenseServerDecoded), index)
        self.logUtil\putF(require('allbinary_java').to_string(NEXT_FILE) .. require('allbinary_java').to_string(initInfo\getServer(index)), self, METHOD_NAME)
      do
        return '__jreturn', initInfo
    else
      error(require('java.lang.Exception').new(require('allbinary_java').to_string('Could Not Load License InitInfo: ') .. require('allbinary_java').to_string(self.INITFILENAME)), 0)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    jm_fn_8 = ->
      self.logUtil\put(require('allbinary_java').to_string('Command Failed: ') .. require('allbinary_java').to_string(self.INITFILENAME), self, METHOD_NAME, e)
      return
    try_ok_jm9, try_error_jm10, try_value_jm11 = pcall(jm_fn_8)
    if not try_ok_jm9
      e2 = try_error_jm10
      if type(e2) != 'table'
        e2 = require('java.lang.RuntimeException').new(tostring(e2))
      self.logUtil\put(require('allbinary_java').to_string('LicenseInitInfo Read Retry: ') .. require('allbinary_java').to_string(self.INITFILENAME), self, 'readAgain()', e2)
    error(require('java.lang.Exception').new(require('allbinary_java').to_string('LicenseInitInfo Read Error: ') .. require('allbinary_java').to_string(self.INITFILENAME)), 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
LicenseInitInfoUtil.getFilePath = =>
  return self.filePath
LicenseInitInfoUtil.instance_f = LicenseInitInfoUtil.new()
return LicenseInitInfoUtil

