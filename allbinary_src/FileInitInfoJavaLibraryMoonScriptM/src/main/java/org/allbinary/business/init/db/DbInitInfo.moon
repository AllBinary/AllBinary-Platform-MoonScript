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
-- package org.allbinary.business.init.db
DbInitInfo = {}
package.loaded['org.allbinary.business.init.db.DbInitInfo'] = DbInitInfo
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
FREEBLISKET_PATH_GLOBALS = java_lazy('org.allbinary.globals.FREEBLISKET_PATH_GLOBALS')
URLGLOBALS = java_lazy('org.allbinary.globals.URLGLOBALS')
HttpData = java_lazy('org.allbinary.logic.communication.http.HttpData')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
AbDataInputStream = java_lazy('org.allbinary.logic.io.AbDataInputStream')
AbDataOutputStream = java_lazy('org.allbinary.logic.io.AbDataOutputStream')
AbFileInputStream = java_lazy('org.allbinary.logic.io.AbFileInputStream')
DataOutputStreamFactory = java_lazy('org.allbinary.logic.io.DataOutputStreamFactory')
StreamUtil = java_lazy('org.allbinary.logic.io.StreamUtil')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
Directory = java_lazy('org.allbinary.logic.io.file.directory.Directory')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
DatabaseEncoder = java_lazy('org.allbinary.logic.system.security.crypt.DatabaseEncoder')
WeakCrypt = java_lazy('org.allbinary.logic.system.security.crypt.WeakCrypt')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
DbConnectionInfo = require('org.allbinary.business.init.db.DbConnectionInfo')
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
local java_super_init
java_super_init = (base, self, ...) ->
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
java_super_found = setmetatable({}, {__mode: 'k'})
local java_super
java_super = (class_jm, name, count) ->
  byName = java_super_found[class_jm]
  byCount = byName and byName[name]
  found = byCount and byCount[count]
  if found != nil
    return found
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method == nil
      method = rawget(current, name)
      if method != nil and method == rawget(current, name .. '__jdispatcher')
        method = nil
    if method != nil
      found = method
      break
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  if found == nil
    return class_jm[name]
  if byName == nil
    byName = {}
    java_super_found[class_jm] = byName
  if byCount == nil
    byCount = {}
    byName[name] = byCount
  byCount[count] = found
  return found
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
DbInitInfo.__index = DbInitInfo
DbInitInfo.className = 'DbInitInfo'
DbInitInfo.javaClassName = 'org.allbinary.business.init.db.DbInitInfo'
setmetatable(DbInitInfo, {__index: DbConnectionInfo})
DbInitInfo._init_fields = =>
  self.commonStrings_pDbInitInfo = CommonStrings.getInstance()
  self.directory_pDbInitInfo = Directory.getInstance()
  self.httpData_pDbInitInfo = HttpData.getInstance()
  self.GET_URL_pDbInitInfo = 'getUrl'
  self.PACKAGE_pDbInitInfo = FREEBLISKET_PATH_GLOBALS.getInstance().DBINITPATH
  if self.initFileName_pDbInitInfo == nil
    self.initFileName_pDbInitInfo = nil
  self.hasRead_pDbInitInfo = false
  return
DbInitInfo._jinit = (self, initFileName, read) ->
  java_super_init(DbConnectionInfo, self)
  DbInitInfo._init_fields(self)
  self.initFileName_pDbInitInfo = initFileName
  if read
    self\updateIfNeeded()
  else
    self\setHasRead(true)
  return self
DbInitInfo.new = (...) ->
  self = setmetatable({}, DbInitInfo)
  DbInitInfo._jinit(self, ...)
  return self
DbInitInfo.getUrl = =>
  url = java_super(DbConnectionInfo, 'getUrl', 0)(self)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRELOADER)
    PreLogUtil.put(require('allbinary_java').to_string(self.httpData_pDbInitInfo.URL_LABEL) .. require('allbinary_java').to_string(url), self, self.GET_URL_pDbInitInfo)
  return url
java_overload(DbInitInfo, 'getUrl', 0, nil, '')
DbInitInfo.write = =>
  PATH = AbPath.new(require('allbinary_java').to_string(URLGLOBALS.getWebappPath()) .. require('allbinary_java').to_string(self.PACKAGE_pDbInitInfo), StringUtil.getInstance().EMPTY_STRING)
  self.directory_pDbInitInfo\create(PATH)
  FILEABPATH = AbPath.new(require('allbinary_java').to_string(URLGLOBALS.getWebappPath()) .. require('allbinary_java').to_string(self.PACKAGE_pDbInitInfo), self.initFileName_pDbInitInfo)
  jm_fn_3 = ->
    newFile = AbFile.createAbFileFromAbPath(FILEABPATH)
    newFile\createNewFile()
    dataOutputStream = DataOutputStreamFactory.getInstance()\getInstanceForAbFile(newFile)
    jm_fn_4 = ->
      cryptedJdbcDriver = {string.byte(WeakCrypt.new(1)\encrypt(self\getJdbcDriver()), 1, -1)}
      cryptedName = {string.byte(WeakCrypt.new(2)\encrypt(self\getName()), 1, -1)}
      cryptedUserName = {string.byte(WeakCrypt.new(3)\encrypt(self\getUserName()), 1, -1)}
      cryptedPassword = {string.byte(WeakCrypt.new(4)\encrypt(self\getPassword()), 1, -1)}
      cryptedSchema = {string.byte(WeakCrypt.new(5)\encrypt(self\getSchema()), 1, -1)}
      cryptedServer = {string.byte(WeakCrypt.new(6)\encrypt(self\getServer()), 1, -1)}
      cryptedPort = {string.byte(WeakCrypt.new(7)\encrypt(self\getPort()), 1, -1)}
      dataOutputStream\writeUTF(DatabaseEncoder.encode(cryptedJdbcDriver))
      dataOutputStream\writeUTF(DatabaseEncoder.encode(cryptedName))
      dataOutputStream\writeUTF(DatabaseEncoder.encode(cryptedUserName))
      dataOutputStream\writeUTF(DatabaseEncoder.encode(cryptedPassword))
      dataOutputStream\writeUTF(DatabaseEncoder.encode(cryptedSchema))
      dataOutputStream\writeUTF(DatabaseEncoder.encode(cryptedServer))
      dataOutputStream\writeUTF(DatabaseEncoder.encode(cryptedPort))
      self.hasRead_pDbInitInfo = false
      return
    try_ok, try_error, try_value = pcall(jm_fn_4)
    do
      StreamUtil.getInstance()\close(dataOutputStream)
    if not try_ok
      error(try_error, 0)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRELOADERERROR)
        PreLogUtil.putOE('Failed Write: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(FILEABPATH)), self, 'write', e)
  if not try_ok
    error(try_error, 0)
  return
java_overload(DbInitInfo, 'write', 0, nil, '')
DbInitInfo.load = =>
  FILEABPATH = AbPath.new(require('allbinary_java').to_string(URLGLOBALS.getWebappPath()) .. require('allbinary_java').to_string(self.PACKAGE_pDbInitInfo), self.initFileName_pDbInitInfo)
  jm_fn_5 = ->
    file = AbFile.createAbFileFromAbPath(FILEABPATH)
    if file\isFile()
      iFile = AbFileInputStream.createFromAbFile(file)
      iData = AbDataInputStream.new(iFile)
      jm_fn_6 = ->
        decryptedJdbcDriver = tostring(DatabaseEncoder.decode(iData\readUTF()))
        decryptedName = tostring(DatabaseEncoder.decode(iData\readUTF()))
        decryptedUserName = tostring(DatabaseEncoder.decode(iData\readUTF()))
        decryptedPassword = tostring(DatabaseEncoder.decode(iData\readUTF()))
        decryptedSchema = tostring(DatabaseEncoder.decode(iData\readUTF()))
        decryptedServer = tostring(DatabaseEncoder.decode(iData\readUTF()))
        decryptedPort = tostring(DatabaseEncoder.decode(iData\readUTF()))
        self\setJdbcDriver(WeakCrypt.new(1)\decrypt(decryptedJdbcDriver))
        self\setName(WeakCrypt.new(2)\decrypt(decryptedName))
        self\setUserName(WeakCrypt.new(3)\decrypt(decryptedUserName))
        self\setPassword(WeakCrypt.new(4)\decrypt(decryptedPassword))
        self\setSchema(WeakCrypt.new(5)\decrypt(decryptedSchema))
        self\setServer(WeakCrypt.new(6)\decrypt(decryptedServer))
        self\setPort(WeakCrypt.new(7)\decrypt(decryptedPort))
        stringUtil = StringUtil.getInstance()
        return
      try_ok, try_error, try_value = pcall(jm_fn_6)
      do
        StreamUtil.getInstance()\close(iData)
      if not try_ok
        error(try_error, 0)
    else
      self.hasRead_pDbInitInfo = false
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRELOADER)
        PreLogUtil.put('Not a File - Failed Loading: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(FILEABPATH)), self, self.commonStrings_pDbInitInfo.LOAD)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRELOADERERROR)
        PreLogUtil.putOE('Failed Loading: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(FILEABPATH)), self, self.commonStrings_pDbInitInfo.LOAD, e)
  if not try_ok
    error(try_error, 0)
  return
java_overload(DbInitInfo, 'load', 0, nil, '')
DbInitInfo.setHasRead = (value) =>
  self.hasRead_pDbInitInfo = value
  return
do
  jm_fn_7 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(DbInitInfo, 'setHasRead', 1, jm_fn_7, 'BOOLEAN:')
DbInitInfo.updateIfNeeded = =>
  jm_fn_8 = ->
    if not (self.hasRead_pDbInitInfo)
      self.hasRead_pDbInitInfo = true
      self\load()
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRELOADERERROR)
        PreLogUtil.putOE(self.commonStrings_pDbInitInfo.EXCEPTION, self, 'updateIfNeeded', e)
  if not try_ok
    error(try_error, 0)
  return
java_overload(DbInitInfo, 'updateIfNeeded', 0, nil, '')
DbInitInfo.getName = =>
  self\updateIfNeeded()
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRELOADER)
    PreLogUtil.put('Name: ' .. require('allbinary_java').to_string(java_super(DbConnectionInfo, 'getName', 0)(self)), self, 'getName')
  return java_super(DbConnectionInfo, 'getName', 0)(self)
java_overload(DbInitInfo, 'getName', 0, nil, '')
DbInitInfo.getUserName = =>
  self\updateIfNeeded()
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRELOADER)
    PreLogUtil.put('Name: ' .. require('allbinary_java').to_string(java_super(DbConnectionInfo, 'getUserName', 0)(self)), self, 'getUserName')
  return java_super(DbConnectionInfo, 'getUserName', 0)(self)
java_overload(DbInitInfo, 'getUserName', 0, nil, '')
DbInitInfo.getPassword = =>
  self\updateIfNeeded()
  return java_super(DbConnectionInfo, 'getPassword', 0)(self)
java_overload(DbInitInfo, 'getPassword', 0, nil, '')
DbInitInfo.getSchema = =>
  self\updateIfNeeded()
  return java_super(DbConnectionInfo, 'getSchema', 0)(self)
java_overload(DbInitInfo, 'getSchema', 0, nil, '')
DbInitInfo.getServer = =>
  self\updateIfNeeded()
  return java_super(DbConnectionInfo, 'getServer', 0)(self)
java_overload(DbInitInfo, 'getServer', 0, nil, '')
DbInitInfo.getPort = =>
  self\updateIfNeeded()
  return java_super(DbConnectionInfo, 'getPort', 0)(self)
java_overload(DbInitInfo, 'getPort', 0, nil, '')
return DbInitInfo

