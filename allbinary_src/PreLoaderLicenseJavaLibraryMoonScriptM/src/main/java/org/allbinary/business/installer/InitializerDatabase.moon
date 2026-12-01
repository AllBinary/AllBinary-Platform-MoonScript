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
InitializerDatabase.__index = InitializerDatabase
InitializerDatabase.className = 'InitializerDatabase'
InitializerDatabase.javaClassName = 'org.allbinary.business.installer.InitializerDatabase'
InitializerDatabase._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.adminDbUserName == nil
    self.adminDbUserName = nil
  if self.adminDbPassword == nil
    self.adminDbPassword = nil
  if self.adminJdbcDriver == nil
    self.adminJdbcDriver = nil
  if self.adminSchema == nil
    self.adminSchema = nil
  if self.adminServer == nil
    self.adminServer = nil
  if self.adminPort == nil
    self.adminPort = nil
  if self.initDb == nil
    self.initDb = nil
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
    self.logUtil\putF(tostring(stringBuffer), self, 'getFormData()')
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
    self.initDb = DynamicInitDb.new(abeClientInformation, dbConnectionInfo)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put('Unable to get form data', self, 'getFormData()', e)
  return
InitializerDatabase.isJdbcDriverValid = (jdbcDriverClassPathString) =>
  jm_fn_4 = ->
    require((jdbcDriverClassPathString))\newInstance()
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRELOADERERROR)
      commonStrings = CommonStrings.getInstance()
      self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.IS_VALID, e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
InitializerDatabase.isValid = =>
  isValid = true
  if not (self\isJdbcDriverValid(self.adminJdbcDriver))
    isValid = false
  stringValidationUtil = StringValidationUtil.getInstance()
  if not (stringValidationUtil\isValidRequired(self.adminDbUserName, InitializerDatabase.MIN, InitializerDatabase.MAX))
    isValid = false
  if not (stringValidationUtil\isValidNotRequired(self.adminDbPassword, InitializerDatabase.MINPASSWORD, InitializerDatabase.MAX))
    isValid = false
  return isValid
InitializerDatabase.getJdbcDriverValidationInfo = (jdbcDriver) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append('The JDBC driver (')
  stringBuffer\append(jdbcDriver)
  stringBuffer\append(') you have provided is not valid.<br/>')
  return tostring(stringBuffer)
InitializerDatabase.getInvalidInfo = =>
  isValid = true
  isJdbcDriversValid = true
  stringBuffer = StringMaker.new()
  if not (self\isJdbcDriverValid(self.adminJdbcDriver))
    isJdbcDriversValid = false
    stringBuffer\append(self\getJdbcDriverValidationInfo(self\getAdminJdbcDriver()))
  stringValidationUtil = StringValidationUtil.getInstance()
  if not (stringValidationUtil\isValidRequired(self.adminDbUserName, InitializerDatabase.MIN, InitializerDatabase.MAX))
    stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('Admin username should be < ') .. require('allbinary_java').to_string(InitializerDatabase.MAX)) .. require('allbinary_java').to_string(' and > ')) .. require('allbinary_java').to_string(InitializerDatabase.MIN)) .. require('allbinary_java').to_string(' characters in length.<br />'))
  if not (stringValidationUtil\isValidNotRequired(self.adminDbPassword, InitializerDatabase.MINPASSWORD, InitializerDatabase.MAX))
    stringBuffer\append(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('Admin password should be < ') .. require('allbinary_java').to_string(InitializerDatabase.MAX)) .. require('allbinary_java').to_string(' and > ')) .. require('allbinary_java').to_string(InitializerDatabase.MINPASSWORD)) .. require('allbinary_java').to_string(' characters in length.<br />'))
  if not (isJdbcDriversValid)
    stringBuffer\append(InitializerData.getInstance()\getJdbcDriverSolutionInfo())
  return tostring(stringBuffer)
InitializerDatabase.createUsers = =>
  jm_fn_5 = ->
    self.initDb\addUsers()
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put('Unable to Create Users', self, 'createUsers()', e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
InitializerDatabase.createDatabases = =>
  jm_fn_6 = ->
    self.initDb\addDatabases()
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put('Unable to Create Databases', self, 'createDatabases()', e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
InitializerDatabase.createTables = =>
  jm_fn_7 = ->
    self.initDb\addTables()
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put('Unable to Create Tables', self, 'createTables()', e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
InitializerDatabase.getAdminDbUserName = =>
  return self.adminDbUserName
InitializerDatabase.setAdminDbUserName = (adminDbUserName) =>
  self.adminDbUserName = adminDbUserName
  return
InitializerDatabase.getAdminDbPassword = =>
  return self.adminDbPassword
InitializerDatabase.setAdminDbPassword = (adminDbPassword) =>
  self.adminDbPassword = adminDbPassword
  return
InitializerDatabase.getAdminJdbcDriver = =>
  return self.adminJdbcDriver
InitializerDatabase.setAdminJdbcDriver = (adminJdbcDriver) =>
  self.adminJdbcDriver = adminJdbcDriver
  return
InitializerDatabase.getAdminSchema = =>
  return self.adminSchema
InitializerDatabase.setAdminSchema = (adminSchema) =>
  self.adminSchema = adminSchema
  return
InitializerDatabase.getAdminServer = =>
  return self.adminServer
InitializerDatabase.setAdminServer = (adminServer) =>
  self.adminServer = adminServer
  return
InitializerDatabase.getAdminPort = =>
  return self.adminPort
InitializerDatabase.setAdminPort = (adminPort) =>
  self.adminPort = adminPort
  return
InitializerDatabase.MAXDB = 30
InitializerDatabase.MAX = 16
InitializerDatabase.MIN = 4
InitializerDatabase.MINPASSWORD = 0
return InitializerDatabase

