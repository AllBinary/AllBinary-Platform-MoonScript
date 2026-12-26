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
    cryptedUserName = {string.byte(WeakCrypt.new(1)\encrypt(self\getUserName()), 1, -1)}
    cryptedPassword = {string.byte(WeakCrypt.new(2)\encrypt(self\getPassword()), 1, -1)}
    dataOutputStream\writeUTF(DatabaseEncoder.encode(cryptedUserName))
    dataOutputStream\writeUTF(DatabaseEncoder.encode(cryptedPassword))
    InstallerInfo.hasRead = false
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRELOADERERROR)
        self.logUtil\putF('Failed', self, 'write')
      error(e, 0)
  if not try_ok
    error(try_error, 0)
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
        self.logUtil\putF('Not a File - Failed Loading: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(FILEABPATH)), self, 'read')
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRELOADERERROR)
        self.logUtil\putF('Failed', self, 'read')
  if not try_ok
    error(try_error, 0)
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

