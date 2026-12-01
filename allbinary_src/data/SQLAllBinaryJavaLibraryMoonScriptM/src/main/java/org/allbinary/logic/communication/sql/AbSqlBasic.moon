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
-- package org.allbinary.logic.communication.sql
AbSqlBasic = {}
package.loaded['org.allbinary.logic.communication.sql.AbSqlBasic'] = AbSqlBasic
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
Connection = java_lazy('java.sql.Connection')
ResultSet = java_lazy('java.sql.ResultSet')
SQLException = java_lazy('java.sql.SQLException')
Statement = java_lazy('java.sql.Statement')
DatabaseConnectionInfoInterface = java_lazy('org.allbinary.business.init.db.DatabaseConnectionInfoInterface')
DbConnectionInfo = java_lazy('org.allbinary.business.init.db.DbConnectionInfo')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
SqlConnectionPool = java_lazy('org.allbinary.logic.communication.sql.connection.pool.SqlConnectionPool')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
SqlStrings = java_lazy('org.allbinary.logic.communication.sql.SqlStrings')
SqlTypeStrings = java_lazy('org.allbinary.logic.communication.sql.SqlTypeStrings')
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
local java_sleep
java_sleep = (milliseconds) ->
  finish = os.clock() + milliseconds / 1000
  while os.clock() < finish
    nil
  return
AbSqlBasic.__index = AbSqlBasic
AbSqlBasic.className = 'AbSqlBasic'
AbSqlBasic.javaClassName = 'org.allbinary.logic.communication.sql.AbSqlBasic'
AbSqlBasic._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.sqlConnectionPool = SqlConnectionPool.getInstance()
  if self.databaseConnectionInfoInterface == nil
    self.databaseConnectionInfoInterface = nil
  if self.connectAttemptCounter == nil
    self.connectAttemptCounter = 0
  if self.conn == nil
    self.conn = nil
  self.stringUtil = StringUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.commonSeps = CommonSeps.getInstance()
  self.stdUtil = StdUtil.getInstance()
  self.sqlTypeStrings = SqlTypeStrings.getInstance()
  self.sqlStrings = SqlStrings.getInstance()
  self.INSERT = 'insert'
  self.UPDATE = 'update'
  self.FAILED_SQL_STATEMENT = 'Failed\nSQL Statement: '
  self.SUCCESS_SQL_STATEMENT = 'Success\nSQL Statement: '
  self.METHOD_EXECUTED_SQL_STATEMENT = 'executedSQLStatement'
  self.METHOD_CREATE = 'create'
  self.DATABASE_CREATED_LABEL = 'Database Created: '
  self.DATABASE_CREATION_FAILED_LABEL = 'Database Creation Failed: '
  self.SQL_CONNECTION_FAILED = 'SQL Connection Failed'
  self.SQL_CONNECTION_RETRYING = 'SQL Connection Retrying'
  self.SQL_CONNECTION_RETRY = 'SQL Connection Retry'
  self.METHOD_CREATE_CONNECTION = 'createConnection()'
  self.METHOD_INITIALIZE = 'initialize'
  self.LOAD_JDBC_DRIVER_FAILED_LABEL = 'Load JDBC Driver Failed: '
  return
AbSqlBasic._jinit = (self, databaseConnectionInfoInterface) ->
  AbSqlBasic._init_fields(self)
  self.databaseConnectionInfoInterface = databaseConnectionInfoInterface
  self.connectAttemptCounter = 0
  self.conn = nil
  return self
AbSqlBasic.new = (...) ->
  self = setmetatable({}, AbSqlBasic)
  AbSqlBasic._jinit(self, ...)
  return self
AbSqlBasic.executeSQLStatement = (statement) =>
  jm_fn_3 = ->
    self\initialize()
    stmt = self.conn\createStatement()
    stmt\execute(statement)
    rset = stmt\getResultSet()
    stmt\close()
    tempConnection = self.conn
    self.conn = nil
    self.sqlConnectionPool\add(self\getDatabaseConnectionInfoInterface()\getUrl(), tempConnection)
    do
      return '__jreturn', rset
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
      self.logUtil\put(require('allbinary_java').to_string(self.FAILED_SQL_STATEMENT) .. require('allbinary_java').to_string(statement), self, self.METHOD_EXECUTED_SQL_STATEMENT, e)
    self.conn\close()
    self.conn = nil
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
AbSqlBasic.create = (databaseName) =>
  jm_fn_4 = ->
    self\executeSQLStatement(require('allbinary_java').to_string(self.sqlStrings.CREATE_DATABASE) .. require('allbinary_java').to_string(databaseName))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(require('allbinary_java').to_string(self.DATABASE_CREATED_LABEL) .. require('allbinary_java').to_string(databaseName), self, self.METHOD_CREATE)
    do
      return '__jreturn', require('allbinary_java').to_string(databaseName) .. require('allbinary_java').to_string(self.sqlStrings.CREATE_RETURN)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
      self.logUtil\put(require('allbinary_java').to_string(self.DATABASE_CREATION_FAILED_LABEL) .. require('allbinary_java').to_string(databaseName), self, self.METHOD_CREATE, e)
    return require('allbinary_java').to_string(self.DATABASE_CREATION_FAILED_LABEL) .. require('allbinary_java').to_string(databaseName)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
AbSqlBasic.createConnection = =>
  jm_fn_5 = ->
    self.conn = self.sqlConnectionPool\get(self\getDatabaseConnectionInfoInterface()\getUrl())
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    se = try_error
    if type(se) != 'table'
      se = require('java.lang.RuntimeException').new(tostring(se))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
      self.logUtil\put(self.SQL_CONNECTION_RETRYING, self, self.METHOD_CREATE_CONNECTION, se)
    jm_fn_6 = ->
      require('java.lang.Thread').currentThread()\sleep(2000)
      if self.connectAttemptCounter < 10
        self.connectAttemptCounter = self.connectAttemptCounter + 1
        self\initialize()
      return
    try_ok_jm7, try_error_jm8, try_value_jm9 = pcall(jm_fn_6)
    if not try_ok_jm7
      e = try_error_jm8
      if type(e) != 'table'
        e = require('java.lang.RuntimeException').new(tostring(e))
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
        self.logUtil\put(require('allbinary_java').to_string(self.SQL_CONNECTION_RETRY) .. require('allbinary_java').to_string(tostring(se)), self, self.METHOD_CREATE_CONNECTION, e)
  return
AbSqlBasic.initialize = =>
  jm_fn_10 = ->
    do
      jm_fn_11 = ->
        loader = require('java.lang.Thread').currentThread()\getContextClassLoader()
        jdbcDriverClass = loader\loadClass(self\getDatabaseConnectionInfoInterface()\getJdbcDriver())
        jdbcDriverClass.new()
        return
      try_ok, try_error, try_value = pcall(jm_fn_11)
      if not try_ok
        e = try_error
        if type(e) != 'table'
          e = require('java.lang.RuntimeException').new(tostring(e))
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
          self.logUtil\put(require('allbinary_java').to_string(self.LOAD_JDBC_DRIVER_FAILED_LABEL) .. require('allbinary_java').to_string(self\getDatabaseConnectionInfoInterface()\getJdbcDriver()), self, self.METHOD_INITIALIZE, e)
    self\createConnection()
    return
  try_ok, try_error, try_value = pcall(jm_fn_10)
  if not try_ok
    se = try_error
    if type(se) != 'table'
      se = require('java.lang.RuntimeException').new(tostring(se))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
      self.logUtil\put(self.SQL_CONNECTION_FAILED, self, self.METHOD_INITIALIZE, se)
  return
AbSqlBasic.getDatabaseConnectionInfoInterface = =>
  return self.databaseConnectionInfoInterface
AbSqlBasic.setDatabaseConnectionInfoInterface = (databaseConnectionInfoInterface) =>
  self.databaseConnectionInfoInterface = databaseConnectionInfoInterface
  return
return AbSqlBasic

