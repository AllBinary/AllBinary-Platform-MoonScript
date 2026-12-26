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
LicenseInitInfoUtil.__index = LicenseInitInfoUtil
LicenseInitInfoUtil.className = 'LicenseInitInfoUtil'
LicenseInitInfoUtil.javaClassName = 'org.allbinary.business.init.LicenseInitInfoUtil'
LicenseInitInfoUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.stringUtil_pLicenseInitInfoUtil = StringUtil.getInstance()
  self.INITFILENAME = 'licenseinitdata.dat'
  self.ABOUT = 'about'
  self.PRIVACY_POLICY = 'privacy_policy'
  self.filePath_pLicenseInitInfoUtil = self.stringUtil_pLicenseInitInfoUtil.EMPTY_STRING
  return
LicenseInitInfoUtil._jinit = (self) ->
  LicenseInitInfoUtil._init_fields(self)
  return self
LicenseInitInfoUtil.new = ->
  return LicenseInitInfoUtil._jinit(setmetatable({}, LicenseInitInfoUtil))
LicenseInitInfoUtil.getInstance = ->
  return LicenseInitInfoUtil.instance_f
LicenseInitInfoUtil.setFilePath = (filePath) =>
  self.filePath_pLicenseInitInfoUtil = filePath
  return
LicenseInitInfoUtil.write = (initData) =>
  if rawequal(self.filePath_pLicenseInitInfoUtil, self.stringUtil_pLicenseInitInfoUtil.EMPTY_STRING)
    self.filePath_pLicenseInitInfoUtil = URLGLOBALS.getMainPath() + PATH_GLOBALS.getInstance().INIT_PATH
  jm_fn_4 = ->
    tsUtil = TsUtil.getInstance()
    dataOutputStream = DataOutputStreamFactory.getInstance()\getInstance(self.filePath_pLicenseInitInfoUtil, self.INITFILENAME)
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
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put('Command Failed: ' .. require('allbinary_java').to_string(self.INITFILENAME), self, 'write', e)
      FileStreamFactory.getInstance()\delete(self.filePath_pLicenseInitInfoUtil, self.INITFILENAME)
      error(e, 0)
  if not try_ok
    error(try_error, 0)
  return
LicenseInitInfoUtil.read = =>
  return self\readAgain(0)
LicenseInitInfoUtil.readAgain = (initializeCounter) =>
  METHOD_NAME = 'readAgain'
  if rawequal(self.filePath_pLicenseInitInfoUtil, self.stringUtil_pLicenseInitInfoUtil.EMPTY_STRING)
    self.filePath_pLicenseInitInfoUtil = URLGLOBALS.getMainPath() + PATH_GLOBALS.getInstance().INIT_PATH
  jm_fn_5 = ->
    self.logUtil\putF('LicenseInitInfo File: ' .. require('allbinary_java').to_string(self.INITFILENAME), self, METHOD_NAME)
    fileStreamFactory = FileStreamFactory.getInstance()
    iFile = fileStreamFactory\getFileInputStreamInstance(self.filePath_pLicenseInitInfoUtil, self.INITFILENAME)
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
      NEXT_FILE = require('allbinary_java').to_string(StringMaker.new()\append(CommonLabels.getInstance().NEXT)\append(' License Server From File: '))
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
      error(require('java.lang.Exception').new('Could Not Load License InitInfo: ' .. require('allbinary_java').to_string(self.INITFILENAME)), 0)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      jm_fn_8 = ->
        self.logUtil\put('Command Failed: ' .. require('allbinary_java').to_string(self.INITFILENAME), self, METHOD_NAME, e)
        return
      try_ok_jm9, try_error_jm10, try_value_jm11 = pcall(jm_fn_8)
      if not try_ok_jm9
        try_error_jm10 = require('allbinary_java').throwable(try_error_jm10)
        if require('allbinary_java').catches(try_error_jm10, 'Exception')
          try_ok_jm9 = true
          e2 = try_error_jm10
          self.logUtil\put('LicenseInitInfo Read Retry: ' .. require('allbinary_java').to_string(self.INITFILENAME), self, 'readAgain()', e2)
      if not try_ok_jm9
        error(try_error_jm10, 0)
      error(require('java.lang.Exception').new('LicenseInitInfo Read Error: ' .. require('allbinary_java').to_string(self.INITFILENAME)), 0)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
LicenseInitInfoUtil.getFilePath = =>
  return self.filePath_pLicenseInitInfoUtil
LicenseInitInfoUtil.instance_f = LicenseInitInfoUtil.new()
return LicenseInitInfoUtil

