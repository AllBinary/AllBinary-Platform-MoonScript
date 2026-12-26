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
-- package org.allbinary.logic.system.security.licensing.registration
RegistrationConfiguration = {}
package.loaded['org.allbinary.logic.system.security.licensing.registration.RegistrationConfiguration'] = RegistrationConfiguration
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
DataInputStream = java_lazy('java.io.DataInputStream')
InputStream = java_lazy('java.io.InputStream')
OutputStream = java_lazy('java.io.OutputStream')
AbDataOutputStream = java_lazy('org.allbinary.logic.io.AbDataOutputStream')
FileStreamFactory = java_lazy('org.allbinary.logic.io.FileStreamFactory')
StreamUtil = java_lazy('org.allbinary.logic.io.StreamUtil')
FileFactory = java_lazy('org.allbinary.logic.io.file.FileFactory')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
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
RegistrationConfiguration.__index = RegistrationConfiguration
RegistrationConfiguration.className = 'RegistrationConfiguration'
RegistrationConfiguration.javaClassName = 'org.allbinary.logic.system.security.licensing.registration.RegistrationConfiguration'
RegistrationConfiguration._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.registrationCode_pRegistrationConfiguration = 'No Registration Code'
  self.NAME = 'registrationid'
  self.FILE_pRegistrationConfiguration = 'Registration.dat'
  return
RegistrationConfiguration._jinit = (self) ->
  RegistrationConfiguration._init_fields(self)
  jm_fn_3 = ->
    if FileFactory.getInstance()\isFile(self.FILE_pRegistrationConfiguration)
      self\read()
    else
      self\write()
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      commonStrings = CommonStrings.getInstance()
      self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.CONSTRUCTOR, e)
  if not try_ok
    error(try_error, 0)
  return self
RegistrationConfiguration.new = (...) ->
  self = setmetatable({}, RegistrationConfiguration)
  RegistrationConfiguration._jinit(self, ...)
  return self
RegistrationConfiguration.getInstance = ->
  return RegistrationConfiguration.SINGLETON
RegistrationConfiguration.read = =>
  fileInputStreamFactory = FileStreamFactory.getInstance()
  fileInputStream = fileInputStreamFactory\getFileInputStreamInstance(StringUtil.getInstance().EMPTY_STRING, self.FILE_pRegistrationConfiguration)
  dataInputStream = DataInputStream.new(fileInputStream)
  self\setRegistrationCode(dataInputStream\readUTF())
  PreLogUtil.put(require('allbinary_java').to_string(StringMaker.new()\append('Read Configuration: ')\append(require('allbinary_java').to_string(self))), self, 'read')
  return
RegistrationConfiguration.write = =>
  dataOutputStream = nil
  jm_fn_4 = ->
    self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('Write Configuration: ')\append(require('allbinary_java').to_string(self))), self, 'write')
    fileInputStreamFactory = FileStreamFactory.getInstance()
    fileOutputStream = fileInputStreamFactory\getFileOutputStreamInstance(StringUtil.getInstance().EMPTY_STRING, self.FILE_pRegistrationConfiguration)
    dataOutputStream = AbDataOutputStream.new(fileOutputStream)
    dataOutputStream\writeUTF(self\getRegistrationCode())
    dataOutputStream\flush()
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  do
    StreamUtil.getInstance()\close(dataOutputStream)
  if not try_ok
    error(try_error, 0)
  return
RegistrationConfiguration.toString = =>
  return require('allbinary_java').to_string(StringMaker.new()\append('Registration Code: ')\append(self\getRegistrationCode()))
RegistrationConfiguration.__tostring = (self) ->
  return self\toString()
RegistrationConfiguration.setRegistrationCode = (registrationCode) =>
  self.registrationCode_pRegistrationConfiguration = registrationCode
  return
RegistrationConfiguration.getRegistrationCode = =>
  return self.registrationCode_pRegistrationConfiguration
RegistrationConfiguration.SINGLETON = RegistrationConfiguration.new()
return RegistrationConfiguration

