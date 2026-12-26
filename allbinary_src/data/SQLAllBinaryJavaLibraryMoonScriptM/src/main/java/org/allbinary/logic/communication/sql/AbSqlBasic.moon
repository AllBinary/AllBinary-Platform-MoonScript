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
  self.sqlConnectionPool_pAbSqlBasic = SqlConnectionPool.getInstance()
  if self.databaseConnectionInfoInterface_pAbSqlBasic == nil
    self.databaseConnectionInfoInterface_pAbSqlBasic = nil
  if self.connectAttemptCounter_pAbSqlBasic == nil
    self.connectAttemptCounter_pAbSqlBasic = 0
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
  self.METHOD_EXECUTED_SQL_STATEMENT_pAbSqlBasic = 'executedSQLStatement'
  self.METHOD_CREATE_pAbSqlBasic = 'create'
  self.DATABASE_CREATED_LABEL_pAbSqlBasic = 'Database Created: '
  self.DATABASE_CREATION_FAILED_LABEL_pAbSqlBasic = 'Database Creation Failed: '
  self.SQL_CONNECTION_FAILED_pAbSqlBasic = 'SQL Connection Failed'
  self.SQL_CONNECTION_RETRYING_pAbSqlBasic = 'SQL Connection Retrying'
  self.SQL_CONNECTION_RETRY_pAbSqlBasic = 'SQL Connection Retry'
  self.METHOD_CREATE_CONNECTION_pAbSqlBasic = 'createConnection()'
  self.METHOD_INITIALIZE_pAbSqlBasic = 'initialize'
  self.LOAD_JDBC_DRIVER_FAILED_LABEL_pAbSqlBasic = 'Load JDBC Driver Failed: '
  return
AbSqlBasic._jinit = (self, databaseConnectionInfoInterface) ->
  AbSqlBasic._init_fields(self)
  self.databaseConnectionInfoInterface_pAbSqlBasic = databaseConnectionInfoInterface
  self.connectAttemptCounter_pAbSqlBasic = 0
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
    self.sqlConnectionPool_pAbSqlBasic\add(self\getDatabaseConnectionInfoInterface()\getUrl(), tempConnection)
    do
      return '__jreturn', rset
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'SQLException')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
        self.logUtil\put(require('allbinary_java').to_string(self.FAILED_SQL_STATEMENT) .. require('allbinary_java').to_string(statement), self, self.METHOD_EXECUTED_SQL_STATEMENT_pAbSqlBasic, e)
      self.conn\close()
      self.conn = nil
      error(e, 0)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
AbSqlBasic.create = (databaseName) =>
  jm_fn_4 = ->
    self\executeSQLStatement(require('allbinary_java').to_string(self.sqlStrings.CREATE_DATABASE) .. require('allbinary_java').to_string(databaseName))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(require('allbinary_java').to_string(self.DATABASE_CREATED_LABEL_pAbSqlBasic) .. require('allbinary_java').to_string(databaseName), self, self.METHOD_CREATE_pAbSqlBasic)
    do
      return '__jreturn', require('allbinary_java').to_string(databaseName) .. require('allbinary_java').to_string(self.sqlStrings.CREATE_RETURN)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
        self.logUtil\put(require('allbinary_java').to_string(self.DATABASE_CREATION_FAILED_LABEL_pAbSqlBasic) .. require('allbinary_java').to_string(databaseName), self, self.METHOD_CREATE_pAbSqlBasic, e)
      return require('allbinary_java').to_string(self.DATABASE_CREATION_FAILED_LABEL_pAbSqlBasic) .. require('allbinary_java').to_string(databaseName)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
AbSqlBasic.createConnection = =>
  jm_fn_5 = ->
    self.conn = self.sqlConnectionPool_pAbSqlBasic\get(self\getDatabaseConnectionInfoInterface()\getUrl())
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'SQLException')
      try_ok = true
      se = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
        self.logUtil\put(self.SQL_CONNECTION_RETRYING_pAbSqlBasic, self, self.METHOD_CREATE_CONNECTION_pAbSqlBasic, se)
      jm_fn_6 = ->
        require('java.lang.Thread').currentThread()\sleep(2000)
        if self.connectAttemptCounter_pAbSqlBasic < 10
          self.connectAttemptCounter_pAbSqlBasic = (((self.connectAttemptCounter_pAbSqlBasic + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
          self\initialize()
        return
      try_ok_jm7, try_error_jm8, try_value_jm9 = pcall(jm_fn_6)
      if not try_ok_jm7
        try_error_jm8 = require('allbinary_java').throwable(try_error_jm8)
        if require('allbinary_java').catches(try_error_jm8, 'Exception')
          try_ok_jm7 = true
          e = try_error_jm8
          if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
            self.logUtil\put(require('allbinary_java').to_string(self.SQL_CONNECTION_RETRY_pAbSqlBasic) .. require('allbinary_java').to_string(se\getMessage()), self, self.METHOD_CREATE_CONNECTION_pAbSqlBasic, e)
      if not try_ok_jm7
        error(try_error_jm8, 0)
  if not try_ok
    error(try_error, 0)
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
        try_error = require('allbinary_java').throwable(try_error)
        if require('allbinary_java').catches(try_error, 'Exception')
          try_ok = true
          e = try_error
          if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
            self.logUtil\put(require('allbinary_java').to_string(self.LOAD_JDBC_DRIVER_FAILED_LABEL_pAbSqlBasic) .. require('allbinary_java').to_string(self\getDatabaseConnectionInfoInterface()\getJdbcDriver()), self, self.METHOD_INITIALIZE_pAbSqlBasic, e)
      if not try_ok
        error(try_error, 0)
    self\createConnection()
    return
  try_ok, try_error, try_value = pcall(jm_fn_10)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      se = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
        self.logUtil\put(self.SQL_CONNECTION_FAILED_pAbSqlBasic, self, self.METHOD_INITIALIZE_pAbSqlBasic, se)
  if not try_ok
    error(try_error, 0)
  return
AbSqlBasic.getDatabaseConnectionInfoInterface = =>
  return self.databaseConnectionInfoInterface_pAbSqlBasic
AbSqlBasic.setDatabaseConnectionInfoInterface = (databaseConnectionInfoInterface) =>
  self.databaseConnectionInfoInterface_pAbSqlBasic = databaseConnectionInfoInterface
  return
return AbSqlBasic

