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
-- package org.allbinary.business.installer
InitializerDatabase = {}
package.loaded['org.allbinary.business.installer.InitializerDatabase'] = InitializerDatabase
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
HashMap = java_lazy('java.util.HashMap')
Map = java_lazy('java.util.Map')
Set = java_lazy('java.util.Set')
DatabaseConnectionInfoInterface = java_lazy('org.allbinary.business.init.db.DatabaseConnectionInfoInterface')
DbConnectionInfo = java_lazy('org.allbinary.business.init.db.DbConnectionInfo')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
DynamicInitDb = java_lazy('org.allbinary.business.installer.DynamicInitDb')
InitializerData = java_lazy('org.allbinary.business.installer.InitializerData')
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
InitializerDatabase.__index = InitializerDatabase
InitializerDatabase.className = 'InitializerDatabase'
InitializerDatabase.javaClassName = 'org.allbinary.business.installer.InitializerDatabase'
InitializerDatabase._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.adminDbUserName_pInitializerDatabase == nil
    self.adminDbUserName_pInitializerDatabase = nil
  if self.adminDbPassword_pInitializerDatabase == nil
    self.adminDbPassword_pInitializerDatabase = nil
  if self.adminJdbcDriver_pInitializerDatabase == nil
    self.adminJdbcDriver_pInitializerDatabase = nil
  if self.adminSchema_pInitializerDatabase == nil
    self.adminSchema_pInitializerDatabase = nil
  if self.adminServer_pInitializerDatabase == nil
    self.adminServer_pInitializerDatabase = nil
  if self.adminPort_pInitializerDatabase == nil
    self.adminPort_pInitializerDatabase = nil
  if self.initDb_pInitializerDatabase == nil
    self.initDb_pInitializerDatabase = nil
  return
InitializerDatabase._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 2
    return InitializerDatabase._new2(self, ...)
  error('No constructor of InitializerDatabase takes ' .. count .. ' arguments')
  return
InitializerDatabase.new = (...) ->
  self = setmetatable({}, InitializerDatabase)
  InitializerDatabase._jinit(self, ...)
  return self
InitializerDatabase._new2 = (self, ...) ->
  java_a1, java_a2 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'AbeClientInformationInterface')) and (java_a2 == nil or java_is(java_a2, 'Map'))
    return InitializerDatabase._new2_1(self, ...)
  return InitializerDatabase._new2_2(self, ...)
InitializerDatabase._new2_1 = (self, abeClientInformation, map) ->
  InitializerDatabase._init_fields(self)
  stringBuffer = StringMaker.new()
  hashMap = StdUtil.getInstance()\createHashMap()
  keys = map\keySet()
  keyArray = keys\toArray()
  size = (keyArray.n or (#keyArray))
  for index = 0, size - 1
    key = keyArray[index + 1]
    values = map\get(key)
    hashMap\put(tostring(key), tostring(values[1]))
    stringBuffer\delete(0, stringBuffer\length())
    stringBuffer\append('key: ')
    stringBuffer\append(key)
    stringBuffer\append(' Value: ')
    stringBuffer\append(values[1])
    self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'getFormData()')
  self\getFormData(abeClientInformation, hashMap)
  return self
InitializerDatabase._new2_2 = (self, abeClientInformation, initHashMap) ->
  InitializerDatabase._init_fields(self)
  self\getFormData(abeClientInformation, initHashMap)
  return self
InitializerDatabase.getFormData = (abeClientInformation, hashMap) =>
  jm_fn_3 = ->
    initializerData = InitializerData.getInstance()
    self\setAdminDbUserName(hashMap\get(initializerData.DBUSER))
    self\setAdminDbPassword(hashMap\get(initializerData.DBPASSWORD))
    self\setAdminJdbcDriver(hashMap\get(initializerData.ADMINJDBCDRIVER))
    self\setAdminSchema(hashMap\get(initializerData.ADMINSCHEMA))
    self\setAdminServer(hashMap\get(initializerData.ADMINSERVER))
    self\setAdminPort(hashMap\get(initializerData.ADMINPORT))
    dbConnectionInfo = DbConnectionInfo.new()
    adminDbName = StringUtil.getInstance().EMPTY_STRING
    dbConnectionInfo\setJdbcDriver(self\getAdminJdbcDriver())
    dbConnectionInfo\setName(adminDbName)
    dbConnectionInfo\setUserName(self\getAdminDbUserName())
    dbConnectionInfo\setPassword(self\getAdminDbPassword())
    dbConnectionInfo\setSchema(self\getAdminSchema())
    dbConnectionInfo\setServer(self\getAdminServer())
    dbConnectionInfo\setPort(self\getAdminPort())
    self.initDb_pInitializerDatabase = DynamicInitDb.new(abeClientInformation, dbConnectionInfo)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put('Unable to get form data', self, 'getFormData()', e)
  if not try_ok
    error(try_error, 0)
  return
InitializerDatabase.isJdbcDriverValid = (jdbcDriverClassPathString) =>
  jm_fn_4 = ->
    require((jdbcDriverClassPathString))\newInstance()
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRELOADERERROR)
        commonStrings = CommonStrings.getInstance()
        self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.IS_VALID, e)
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
InitializerDatabase.isValid = =>
  isValid = true
  if not (self\isJdbcDriverValid(self.adminJdbcDriver_pInitializerDatabase))
    isValid = false
  stringValidationUtil = StringValidationUtil.getInstance()
  if not (stringValidationUtil\isValidRequired(self.adminDbUserName_pInitializerDatabase, InitializerDatabase.MIN, InitializerDatabase.MAX))
    isValid = false
  if not (stringValidationUtil\isValidNotRequired(self.adminDbPassword_pInitializerDatabase, InitializerDatabase.MINPASSWORD, InitializerDatabase.MAX))
    isValid = false
  return isValid
InitializerDatabase.getJdbcDriverValidationInfo = (jdbcDriver) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append('The JDBC driver (')
  stringBuffer\append(jdbcDriver)
  stringBuffer\append(') you have provided is not valid.<br/>')
  return require('allbinary_java').to_string(stringBuffer)
InitializerDatabase.getInvalidInfo = =>
  isValid = true
  isJdbcDriversValid = true
  stringBuffer = StringMaker.new()
  if not (self\isJdbcDriverValid(self.adminJdbcDriver_pInitializerDatabase))
    isJdbcDriversValid = false
    stringBuffer\append(self\getJdbcDriverValidationInfo(self\getAdminJdbcDriver()))
  stringValidationUtil = StringValidationUtil.getInstance()
  if not (stringValidationUtil\isValidRequired(self.adminDbUserName_pInitializerDatabase, InitializerDatabase.MIN, InitializerDatabase.MAX))
    stringBuffer\append('Admin username should be < ' .. require('allbinary_java').to_string(InitializerDatabase.MAX) .. ' and > ' .. require('allbinary_java').to_string(InitializerDatabase.MIN) .. ' characters in length.<br />')
  if not (stringValidationUtil\isValidNotRequired(self.adminDbPassword_pInitializerDatabase, InitializerDatabase.MINPASSWORD, InitializerDatabase.MAX))
    stringBuffer\append('Admin password should be < ' .. require('allbinary_java').to_string(InitializerDatabase.MAX) .. ' and > ' .. require('allbinary_java').to_string(InitializerDatabase.MINPASSWORD) .. ' characters in length.<br />')
  if not (isJdbcDriversValid)
    stringBuffer\append(InitializerData.getInstance()\getJdbcDriverSolutionInfo())
  return require('allbinary_java').to_string(stringBuffer)
InitializerDatabase.createUsers = =>
  jm_fn_5 = ->
    self.initDb_pInitializerDatabase\addUsers()
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put('Unable to Create Users', self, 'createUsers()', e)
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
InitializerDatabase.createDatabases = =>
  jm_fn_6 = ->
    self.initDb_pInitializerDatabase\addDatabases()
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put('Unable to Create Databases', self, 'createDatabases()', e)
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
InitializerDatabase.createTables = =>
  jm_fn_7 = ->
    self.initDb_pInitializerDatabase\addTables()
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put('Unable to Create Tables', self, 'createTables()', e)
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
InitializerDatabase.getAdminDbUserName = =>
  return self.adminDbUserName_pInitializerDatabase
InitializerDatabase.setAdminDbUserName = (adminDbUserName) =>
  self.adminDbUserName_pInitializerDatabase = adminDbUserName
  return
InitializerDatabase.getAdminDbPassword = =>
  return self.adminDbPassword_pInitializerDatabase
InitializerDatabase.setAdminDbPassword = (adminDbPassword) =>
  self.adminDbPassword_pInitializerDatabase = adminDbPassword
  return
InitializerDatabase.getAdminJdbcDriver = =>
  return self.adminJdbcDriver_pInitializerDatabase
InitializerDatabase.setAdminJdbcDriver = (adminJdbcDriver) =>
  self.adminJdbcDriver_pInitializerDatabase = adminJdbcDriver
  return
InitializerDatabase.getAdminSchema = =>
  return self.adminSchema_pInitializerDatabase
InitializerDatabase.setAdminSchema = (adminSchema) =>
  self.adminSchema_pInitializerDatabase = adminSchema
  return
InitializerDatabase.getAdminServer = =>
  return self.adminServer_pInitializerDatabase
InitializerDatabase.setAdminServer = (adminServer) =>
  self.adminServer_pInitializerDatabase = adminServer
  return
InitializerDatabase.getAdminPort = =>
  return self.adminPort_pInitializerDatabase
InitializerDatabase.setAdminPort = (adminPort) =>
  self.adminPort_pInitializerDatabase = adminPort
  return
InitializerDatabase.MAXDB = 30
InitializerDatabase.MAX = 16
InitializerDatabase.MIN = 4
InitializerDatabase.MINPASSWORD = 0
return InitializerDatabase

