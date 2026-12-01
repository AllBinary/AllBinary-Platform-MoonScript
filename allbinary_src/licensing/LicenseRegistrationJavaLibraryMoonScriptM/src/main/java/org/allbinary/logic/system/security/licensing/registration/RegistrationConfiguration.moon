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
RegistrationConfiguration.__index = RegistrationConfiguration
RegistrationConfiguration.className = 'RegistrationConfiguration'
RegistrationConfiguration.javaClassName = 'org.allbinary.logic.system.security.licensing.registration.RegistrationConfiguration'
RegistrationConfiguration._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.registrationCode = 'No Registration Code'
  self.NAME = 'registrationid'
  self.FILE = 'Registration.dat'
  return
RegistrationConfiguration._jinit = (self) ->
  RegistrationConfiguration._init_fields(self)
  jm_fn_3 = ->
    if FileFactory.getInstance()\isFile(self.FILE)
      self\read()
    else
      self\write()
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.CONSTRUCTOR, e)
  return self
RegistrationConfiguration.new = (...) ->
  self = setmetatable({}, RegistrationConfiguration)
  RegistrationConfiguration._jinit(self, ...)
  return self
RegistrationConfiguration.getInstance = ->
  return RegistrationConfiguration.SINGLETON
RegistrationConfiguration.read = =>
  fileInputStreamFactory = FileStreamFactory.getInstance()
  fileInputStream = fileInputStreamFactory\getFileInputStreamInstance(StringUtil.getInstance().EMPTY_STRING, self.FILE)
  dataInputStream = DataInputStream.new(fileInputStream)
  self\setRegistrationCode(dataInputStream\readUTF())
  PreLogUtil.put(tostring(StringMaker.new()\append('Read Configuration: ')\append(tostring(self))), self, 'read')
  return
RegistrationConfiguration.write = =>
  dataOutputStream = nil
  jm_fn_4 = ->
    self.logUtil\putF(tostring(StringMaker.new()\append('Write Configuration: ')\append(tostring(self))), self, 'write')
    fileInputStreamFactory = FileStreamFactory.getInstance()
    fileOutputStream = fileInputStreamFactory\getFileOutputStreamInstance(StringUtil.getInstance().EMPTY_STRING, self.FILE)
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
  return tostring(StringMaker.new()\append('Registration Code: ')\append(self\getRegistrationCode()))
RegistrationConfiguration.__tostring = (self) ->
  return self\toString()
RegistrationConfiguration.setRegistrationCode = (registrationCode) =>
  self.registrationCode = registrationCode
  return
RegistrationConfiguration.getRegistrationCode = =>
  return self.registrationCode
RegistrationConfiguration.SINGLETON = RegistrationConfiguration.new()
return RegistrationConfiguration

