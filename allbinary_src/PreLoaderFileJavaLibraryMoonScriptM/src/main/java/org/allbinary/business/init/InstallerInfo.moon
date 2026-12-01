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
InstallerInfo = {}
package.loaded['org.allbinary.business.init.InstallerInfo'] = InstallerInfo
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
PATH_GLOBALS = java_lazy('org.allbinary.globals.PATH_GLOBALS')
URLGLOBALS = java_lazy('org.allbinary.globals.URLGLOBALS')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbDataInputStream = java_lazy('org.allbinary.logic.io.AbDataInputStream')
AbDataOutputStream = java_lazy('org.allbinary.logic.io.AbDataOutputStream')
AbFileLocalInputStream = java_lazy('org.allbinary.logic.io.AbFileLocalInputStream')
DataOutputStreamFactory = java_lazy('org.allbinary.logic.io.DataOutputStreamFactory')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
DatabaseEncoder = java_lazy('org.allbinary.logic.system.security.crypt.DatabaseEncoder')
WeakCrypt = java_lazy('org.allbinary.logic.system.security.crypt.WeakCrypt')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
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
InstallerInfo.__index = InstallerInfo
InstallerInfo.className = 'InstallerInfo'
InstallerInfo.javaClassName = 'org.allbinary.business.init.InstallerInfo'
InstallerInfo._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
InstallerInfo._jinit = (self) ->
  InstallerInfo._init_fields(self)
  return self
InstallerInfo.new = (...) ->
  self = setmetatable({}, InstallerInfo)
  InstallerInfo._jinit(self, ...)
  return self
InstallerInfo.write = =>
  FILEABPATH = AbPath.new(URLGLOBALS.getMainPath() + InstallerInfo.PACKAGE, InstallerInfo.INITFILENAME)
  jm_fn_3 = ->
    newFile = AbFile.createAbFileFromAbPath(FILEABPATH)
    newFile\createNewFile()
    dataOutputStream = DataOutputStreamFactory.getInstance()\getInstanceForAbFile(newFile)
    cryptedUserName = WeakCrypt.new(1)\encrypt(self\getUserName())\getBytes()
    cryptedPassword = WeakCrypt.new(2)\encrypt(self\getPassword())\getBytes()
    dataOutputStream\writeUTF(DatabaseEncoder.encode(cryptedUserName))
    dataOutputStream\writeUTF(DatabaseEncoder.encode(cryptedPassword))
    InstallerInfo.hasRead = false
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRELOADERERROR)
      self.logUtil\putF('Failed', self, 'write')
    error(e, 0)
  return
InstallerInfo.read = =>
  FILEABPATH = AbPath.new(URLGLOBALS.getMainPath() + InstallerInfo.PACKAGE, InstallerInfo.INITFILENAME)
  jm_fn_4 = ->
    file = AbFile.createAbFileFromAbPath(FILEABPATH)
    if file\isFile()
      iFile = AbFileLocalInputStream.new(file)
      iData = AbDataInputStream.new(iFile)
      decryptedUserName = tostring(DatabaseEncoder.decode(iData\readUTF()))
      decryptedPassword = tostring(DatabaseEncoder.decode(iData\readUTF()))
      self\setUserName(WeakCrypt.new(1)\decrypt(decryptedUserName))
      self\setPassword(WeakCrypt.new(2)\decrypt(decryptedPassword))
    else
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRELOADER)
        self.logUtil\putF(require('allbinary_java').to_string('Not a File - Failed Loading: ') .. require('allbinary_java').to_string(tostring(FILEABPATH)), self, 'read')
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRELOADERERROR)
      self.logUtil\putF('Failed', self, 'read')
  return
InstallerInfo.setHasRead = (value) ->
  InstallerInfo.hasRead = value
  return
InstallerInfo.setUserName = (userName) =>
  InstallerInfo.userName = userName
  return
InstallerInfo.setPassword = (password) =>
  InstallerInfo.password = password
  return
InstallerInfo.updateIfNeeded = =>
  if not (InstallerInfo.hasRead)
    InstallerInfo.hasRead = true
    self\read()
    if rawequal(InstallerInfo.userName, nil) or rawequal(InstallerInfo.password, nil)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRELOADER)
        self.logUtil\putF('Failed', self, 'updateIfNeeded')
  return
InstallerInfo.getUserName = =>
  self\updateIfNeeded()
  return InstallerInfo.userName
InstallerInfo.getPassword = =>
  self\updateIfNeeded()
  return InstallerInfo.password
InstallerInfo.isValid = (userName, password) =>
  self\updateIfNeeded()
  if (not rawequal(InstallerInfo.userName, nil)) and rawequal(((InstallerInfo.userName < userName and (-1)) or (InstallerInfo.userName > userName and 1) or 0), 0) and (not rawequal(InstallerInfo.password, nil)) and rawequal(((InstallerInfo.password < password and (-1)) or (InstallerInfo.password > password and 1) or 0), 0)
    return true
  return false
InstallerInfo.instance_f = InstallerInfo.new()
InstallerInfo.INITFILENAME = 'installerdata.dat'
InstallerInfo.PACKAGE = PATH_GLOBALS.getInstance().INIT_PATH
InstallerInfo.userName = StringUtil.getInstance().EMPTY_STRING
InstallerInfo.password = StringUtil.getInstance().EMPTY_STRING
InstallerInfo.hasRead = false
return InstallerInfo

