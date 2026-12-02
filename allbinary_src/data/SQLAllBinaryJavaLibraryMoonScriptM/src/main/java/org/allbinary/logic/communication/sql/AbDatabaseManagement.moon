-- 
-- To change this license header, choose License Headers in Project Properties.
-- To change this template file, choose Tools | Templates
-- and open the template in the editor.
-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.sql
AbDatabaseManagement = {}
package.loaded['org.allbinary.logic.communication.sql.AbDatabaseManagement'] = AbDatabaseManagement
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
InetAddress = java_lazy('java.net.InetAddress')
DatabaseConnectionInfoInterface = java_lazy('org.allbinary.business.init.db.DatabaseConnectionInfoInterface')
DbConnectionInfo = java_lazy('org.allbinary.business.init.db.DbConnectionInfo')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
AbSqlBean = require('org.allbinary.logic.communication.sql.AbSqlBean')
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
java_overload = (class_jm, name, count, test) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  typed = (self, ...) ->
    if test == nil or test(...)
      return override(self, ...)
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return override(self, ...)
    return inherited(self, ...)
  class_jm[mangled] = typed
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
local java_super
java_super = (class_jm, name, count) ->
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method != nil
      return method
    method = rawget(current, name)
    if method != nil and method != rawget(current, name .. '__jdispatcher')
      return method
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  return class_jm[name]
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
AbDatabaseManagement.__index = AbDatabaseManagement
AbDatabaseManagement.className = 'AbDatabaseManagement'
AbDatabaseManagement.javaClassName = 'org.allbinary.logic.communication.sql.AbDatabaseManagement'
setmetatable(AbDatabaseManagement, {__index: AbSqlBean})
AbDatabaseManagement._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.sqlCommandLog = StringMaker.new()
  self.GRANT_ALL = 'GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, INDEX, ALTER ON '
  self.DOT_STAR = '.*'
  self.TO = ' TO '
  self.AT_LOCALHOST = '@localhost'
  self.IDENTIFIED_BY = ' IDENTIFIED BY \''
  self.WITH_GRANT_OPTION = '\' WITH GRANT OPTION'
  self.FAILED = 'Failed'
  self.GET_HOST_NAME = 'getHostName()'
  self.METHOD_ADD_USER = 'addUser()'
  self.METHOD_ADD_USERS = 'addUsers()'
  self.METHOD_ADD_DB = 'addDb()'
  self.METHOD_ADD_DATABASES = 'addDatabases()'
  self.METHOD_ADD_TABLES = 'addTables()'
  self.UNABLE_TO_CREATE_USER = 'Unable to Create User: '
  self.UNABLE_TO_CREATE_DATABASE = 'Unable to Create Database: '
  self.UNABLE_TO_CREATE_TABLES = 'Unable to Create Tables'
  self.ADD_TABLES_RESULTS_LABEL = 'Add Table Results: '
  return
AbDatabaseManagement._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 1
    return AbDatabaseManagement._new1(self, ...)
  error('No constructor of AbDatabaseManagement takes ' .. count .. ' arguments')
  return
AbDatabaseManagement.new = (...) ->
  self = setmetatable({}, AbDatabaseManagement)
  AbDatabaseManagement._jinit(self, ...)
  return self
AbDatabaseManagement._new1 = (self, ...) ->
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'DatabaseConnectionInfoInterface'))
    return AbDatabaseManagement._new1_1(self, ...)
  return AbDatabaseManagement._new1_2(self, ...)
AbDatabaseManagement._new1_1 = (self, databaseConnectionInfoInterface) ->
  java_super_init(AbSqlBean, self, databaseConnectionInfoInterface)
  AbDatabaseManagement._init_fields(self)
  return self
AbDatabaseManagement._new1_2 = (self, connectionInfo) ->
  java_super_init(AbSqlBean, self, connectionInfo)
  AbDatabaseManagement._init_fields(self)
  return self
AbDatabaseManagement.getHostName = =>
  jm_fn_3 = ->
    addr = InetAddress.getLocalHost()
    do
      return '__jreturn', addr\getHostName()
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.FAILED, self, self.GET_HOST_NAME, e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(AbDatabaseManagement, 'getHostName', 0)
AbDatabaseManagement.addDbUser_j4 = (hostName, db, userName, password) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.GRANT_ALL)
  stringBuffer\append(db)
  stringBuffer\append(self.DOT_STAR)
  stringBuffer\append(self.TO)
  stringBuffer\append(userName)
  stringBuffer\append(hostName)
  stringBuffer\append(self.IDENTIFIED_BY)
  stringBuffer\append(password)
  stringBuffer\append(self.WITH_GRANT_OPTION)
  sqlStatement = tostring(stringBuffer)
  self.sqlCommandLog\append(sqlStatement)
  self.sqlCommandLog\append(self.commonSeps.NEW_LINE)
  java_super(AbSqlBean, 'executeSQLStatement', 1)(self, sqlStatement)
  return true
AbDatabaseManagement.addDbUser_j3 = (db, userName, password) =>
  jm_fn_4 = ->
    self\addDbUser(self.AT_LOCALHOST, db, userName, password)
    hostName = self\getHostName()
    if not rawequal(hostName, nil)
      self\addDbUser(hostName, db, userName, password)
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(require('allbinary_java').to_string(self.UNABLE_TO_CREATE_USER) .. require('allbinary_java').to_string(userName), self, self.METHOD_ADD_USER, e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
AbDatabaseManagement.addDbUser = (...) =>
  count = select('#', ...)
  if count == 4
    return self\addDbUser_j4(...)
  if count == 3
    return self\addDbUser_j3(...)
  parent = getmetatable(AbDatabaseManagement).__index
  if parent.addDbUser
    return parent.addDbUser(self, ...)
  error('No method addDbUser takes ' .. count .. ' arguments')
  return
AbDatabaseManagement.addDbUser__jdispatcher = AbDatabaseManagement.addDbUser
AbDatabaseManagement.addDb = (db) =>
  jm_fn_5 = ->
    sqlStatement = require('allbinary_java').to_string(self.sqlStrings.CREATE_DATABASE) .. require('allbinary_java').to_string(db)
    self.sqlCommandLog\append(sqlStatement)
    self.sqlCommandLog\append(self.commonSeps.NEW_LINE)
    java_super(AbSqlBean, 'executeSQLStatement', 1)(self, sqlStatement)
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(require('allbinary_java').to_string(self.UNABLE_TO_CREATE_DATABASE) .. require('allbinary_java').to_string(db), self, self.METHOD_ADD_DB, e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(AbDatabaseManagement, 'addDb', 1, jm_fn_6)
return AbDatabaseManagement

