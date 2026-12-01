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
InitSql = {}
package.loaded['org.allbinary.business.init.InitSql'] = InitSql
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
DriverManager = java_lazy('java.sql.DriverManager')
ResultSet = java_lazy('java.sql.ResultSet')
ResultSetMetaData = java_lazy('java.sql.ResultSetMetaData')
SQLException = java_lazy('java.sql.SQLException')
Statement = java_lazy('java.sql.Statement')
HashMap = java_lazy('java.util.HashMap')
Set = java_lazy('java.util.Set')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
DatabaseConnectionInfoInterface = java_lazy('org.allbinary.business.init.db.DatabaseConnectionInfoInterface')
DbConnectionInfo = java_lazy('org.allbinary.business.init.db.DbConnectionInfo')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
SqlStrings = java_lazy('org.allbinary.logic.communication.sql.SqlStrings')
SqlTypeStrings = java_lazy('org.allbinary.logic.communication.sql.SqlTypeStrings')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
InitSql.__index = InitSql
InitSql.className = 'InitSql'
InitSql.javaClassName = 'org.allbinary.business.init.InitSql'
InitSql._init_fields = =>
  self.stringUtil = StringUtil.getInstance()
  self.commonSeps = CommonSeps.getInstance()
  self.sqlTypeStrings = SqlTypeStrings.getInstance()
  self.sqlStrings = SqlStrings.getInstance()
  self.stdUtil = StdUtil.getInstance()
  self.INSERT = 'insert'
  self.UPDATE = 'update'
  if self.databaseConnectionInfoInterface == nil
    self.databaseConnectionInfoInterface = nil
  if self.userid == nil
    self.userid = nil
  if self.password == nil
    self.password = nil
  if self.tableName == nil
    self.tableName = nil
  if self.conn == nil
    self.conn = nil
  if self.useridAndPassword == nil
    self.useridAndPassword = false
  self.SUCCESS_SQL_STATEMENT = 'Success\nSQL Statement: '
  self.FAILED_SQL_STATEMENT = 'Failed\nSQL Statement: '
  self.INIT_SQL = 'InitSql'
  self.commonStrings = CommonStrings.getInstance()
  self.EQUAL_QUOTE = '=\"'
  self.METHOD_GET_ROW = 'getRow()'
  self.METHOD_UPDATE_WHERE = 'updateWhere()'
  self.ROW_VALUE_LABEL = 'Row Value: '
  self.NO_RESULTS_IN_RESULT_SET = 'No Results in ResultSet'
  self.INSERT_END = '\')'
  return
InitSql._jinit = (self, databaseConnectionInfoInterface) ->
  InitSql._init_fields(self)
  self\setDatabaseConnectionInfoInterface(databaseConnectionInfoInterface)
  return self
InitSql.new = (...) ->
  self = setmetatable({}, InitSql)
  InitSql._jinit(self, ...)
  return self
InitSql.setTable = (tableName) =>
  self.tableName = tableName
  return
InitSql.setDatabaseConnectionInfoInterface = (databaseConnectionInfoInterface) =>
  self.databaseConnectionInfoInterface = databaseConnectionInfoInterface
  return
InitSql.createTable = (tableData) =>
  jm_fn_3 = ->
    stringBuffer = StringMaker.new()
    stringBuffer\append('Creating Table: ')
    stringBuffer\append(tableData)
    PreLogUtil.put(tostring(stringBuffer), self.INIT_SQL, 'createTable()')
    self\executeSQLStatement(tableData)
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
      PreLogUtil.putOE(self.commonStrings.EXCEPTION, self.INIT_SQL, 'createTable()', e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
InitSql.dropTable = =>
  sqlStatement = require('allbinary_java').to_string(self.sqlStrings.DROP_TABLE) .. require('allbinary_java').to_string(self.tableName)
  jm_fn_4 = ->
    self\executeSQLStatement(sqlStatement)
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
      PreLogUtil.putOE(self.commonStrings.EXCEPTION, self.INIT_SQL, 'dropTables()', e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
InitSql.getRow = (keysAndValues) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.sqlStrings.SELECT_ALL_FROM)
  stringBuffer\append(self.tableName)
  stringBuffer\append(self.sqlStrings.WHERE)
  jm_fn_5 = ->
    result = nil
    set = keysAndValues\keySet()
    keyArray = set\toArray()
    size = (keyArray.n or (#keyArray))
    for i = 0, size - 1
      key = keyArray[i + 1]
      value = tostring(keysAndValues\get(key))
      stringBuffer\append(key)
      stringBuffer\append(self.sqlStrings.EQUAL_QUOTE)
      stringBuffer\append(self\getValue(value))
      stringBuffer\append(self.sqlStrings.CLOSE_QUOTE)
      if i < size - 1
        stringBuffer\append(self.sqlStrings.AND)
    sqlStatement = tostring(stringBuffer)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      PreLogUtil.put(require('allbinary_java').to_string(self.sqlStrings.SQL_STATEMENT_LABEL) .. require('allbinary_java').to_string(sqlStatement), self.INIT_SQL, self.METHOD_GET_ROW)
    rset = self\executeSQLStatement(sqlStatement)
    resultSetMetaData = rset\getMetaData()
    while rset\next()
      result = self.stdUtil\createHashMap()
      columnCount = resultSetMetaData\getColumnCount()
      for index = 1, columnCount
        columnName = resultSetMetaData\getColumnName(index)
        field = rset\getString(columnName)
        result\put(columnName, field)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
        PreLogUtil.put(require('allbinary_java').to_string(self.ROW_VALUE_LABEL) .. require('allbinary_java').to_string(tostring(result)), self.INIT_SQL, self.METHOD_GET_ROW)
      do
        return '__jreturn', result
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
      PreLogUtil.put(self.NO_RESULTS_IN_RESULT_SET, self.INIT_SQL, self.METHOD_GET_ROW)
    do
      return '__jreturn', nil
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
      PreLogUtil.putOE(require('allbinary_java').to_string(self.FAILED_SQL_STATEMENT) .. require('allbinary_java').to_string(stringBuffer), self.INIT_SQL, self.METHOD_GET_ROW, e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
InitSql.updateWhere = (key, value, updatedKeyValuePairs) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.sqlStrings.UPDATE)
  stringBuffer\append(self.tableName)
  stringBuffer\append(self.sqlStrings.SET)
  jm_fn_6 = ->
    columnArray = updatedKeyValuePairs\keySet()\toArray()
    size = (columnArray.n or (#columnArray))
    for i = 0, size - 1
      columnName = tostring(columnArray[i + 1])
      stringBuffer\append(self.commonSeps.SPACE)
      stringBuffer\append(columnName)
      stringBuffer\append(self.EQUAL_QUOTE)
      columnValue = updatedKeyValuePairs\get(columnName)
      if rawequal(columnValue, nil)
        columnValue = self.stringUtil.EMPTY_STRING
      else
        nil
      stringBuffer\append(self\getValue(columnValue))
      stringBuffer\append(self.sqlStrings.CLOSE_QUOTE)
      if i < size - 1
        stringBuffer\append(self.commonSeps.COMMA)
    stringBuffer\append(self.sqlStrings.WHERE)
    stringBuffer\append(key)
    stringBuffer\append(self.sqlStrings.EQUAL_QUOTE)
    stringBuffer\append(self\getValue(value))
    stringBuffer\append(self.sqlStrings.CLOSE_QUOTE)
    sqlStatement = tostring(stringBuffer)
    self\executeSQLStatement(sqlStatement)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      PreLogUtil.put(require('allbinary_java').to_string(self.SUCCESS_SQL_STATEMENT) .. require('allbinary_java').to_string(sqlStatement), self.INIT_SQL, self.METHOD_UPDATE_WHERE)
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
      PreLogUtil.putOE(require('allbinary_java').to_string(self.FAILED_SQL_STATEMENT) .. require('allbinary_java').to_string(stringBuffer), self.INIT_SQL, self.METHOD_UPDATE_WHERE, e)
  return
InitSql.insert = (values) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.sqlStrings.INSERT_INTO)
  stringBuffer\append(self.tableName)
  stringBuffer\append(self.sqlStrings.VALUES)
  jm_fn_7 = ->
    size = values\size()
    for i = 0, size - 1 - 1
      value = self\getValue(values\get(i))
      stringBuffer\append(value)
      stringBuffer\append(self.sqlStrings.SINGLE_QUOTE_COMMA_SEP)
    value = self\getValue(values\get(values\size() - 1))
    stringBuffer\append(value)
    stringBuffer\append(self.INSERT_END)
    sqlStatement = tostring(stringBuffer)
    self\executeSQLStatement(sqlStatement)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      PreLogUtil.put(require('allbinary_java').to_string(self.SUCCESS_SQL_STATEMENT) .. require('allbinary_java').to_string(sqlStatement), self.INIT_SQL, self.INSERT)
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
      PreLogUtil.putOE(require('allbinary_java').to_string(self.FAILED_SQL_STATEMENT) .. require('allbinary_java').to_string(tostring(stringBuffer)), self.INIT_SQL, self.INSERT, e)
  return
InitSql.getValue = (value) =>
  if StringValidationUtil.getInstance()\isEmpty(value)
    return self.stringUtil.EMPTY_STRING
  else
    return value
  return
InitSql.executeSQLStatement = (statement) =>
  jm_fn_8 = ->
    if rawequal(self.conn, nil)
      self\initialize()
    stmt = self.conn\createStatement()
    stmt\execute(statement)
    rset = stmt\getResultSet()
    stmt\close()
    do
      return '__jreturn', rset
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
      PreLogUtil.putOE(self.commonStrings.EXCEPTION, self.INIT_SQL, 'executeSQLStatement()', e)
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
InitSql.createConnection = =>
  jm_fn_9 = ->
    if rawequal(self.useridAndPassword, true)
      self.conn = DriverManager.getConnection(self.databaseConnectionInfoInterface\getUrl(), self.userid, self.password)
    else
      self.conn = DriverManager.getConnection(self.databaseConnectionInfoInterface\getUrl())
    return
  try_ok, try_error, try_value = pcall(jm_fn_9)
  if not try_ok
    se = try_error
    if type(se) != 'table'
      se = require('java.lang.RuntimeException').new(tostring(se))
    PreLogUtil.putOE(self.commonStrings.EXCEPTION, self.INIT_SQL, 'createConnection()', se)
    error(se, 0)
  return
InitSql.initialize = =>
  jm_fn_10 = ->
    jm_fn_11 = ->
      jdbcDriver = self.databaseConnectionInfoInterface\getJdbcDriver()
      PreLogUtil.put(tostring(StringMaker.new()\append('Loading DbConnnectionInfo: ')\append((getmetatable(self.databaseConnectionInfoInterface).javaClassName or getmetatable(self.databaseConnectionInfoInterface).className))\append(' Driver: ')\append(jdbcDriver)), self.INIT_SQL, 'initialize()')
      require((jdbcDriver))\newInstance()
      return
    try_ok, try_error, try_value = pcall(jm_fn_11)
    if not try_ok
      e = try_error
      if type(e) != 'table'
        e = require('java.lang.RuntimeException').new(tostring(e))
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
        PreLogUtil.putOE(require('allbinary_java').to_string('LoadDriver Failed: ') .. require('allbinary_java').to_string(self.databaseConnectionInfoInterface\getJdbcDriver()), self.INIT_SQL, 'initialize()', e)
      error(e, 0)
    if rawequal(self.userid, nil) and rawequal(self.password, nil)
      self.useridAndPassword = true
    self\createConnection()
    return
  try_ok, try_error, try_value = pcall(jm_fn_10)
  if not try_ok
    se = try_error
    if type(se) != 'table'
      se = require('java.lang.RuntimeException').new(tostring(se))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
      PreLogUtil.putOE(self.commonStrings.EXCEPTION, self.INIT_SQL, 'initialize()', se)
    error(se, 0)
  return
InitSql.getDatabaseConnectionInfoInterface = =>
  return self.databaseConnectionInfoInterface
return InitSql

