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
  if self.databaseConnectionInfoInterface_pInitSql == nil
    self.databaseConnectionInfoInterface_pInitSql = nil
  if self.userid_pInitSql == nil
    self.userid_pInitSql = nil
  if self.password_pInitSql == nil
    self.password_pInitSql = nil
  if self.tableName_pInitSql == nil
    self.tableName_pInitSql = nil
  if self.conn_pInitSql == nil
    self.conn_pInitSql = nil
  if self.useridAndPassword_pInitSql == nil
    self.useridAndPassword_pInitSql = false
  self.SUCCESS_SQL_STATEMENT = 'Success\nSQL Statement: '
  self.FAILED_SQL_STATEMENT = 'Failed\nSQL Statement: '
  self.INIT_SQL_pInitSql = 'InitSql'
  self.commonStrings = CommonStrings.getInstance()
  self.EQUAL_QUOTE_pInitSql = '=\"'
  self.METHOD_GET_ROW_pInitSql = 'getRow()'
  self.METHOD_UPDATE_WHERE_pInitSql = 'updateWhere()'
  self.ROW_VALUE_LABEL_pInitSql = 'Row Value: '
  self.NO_RESULTS_IN_RESULT_SET_pInitSql = 'No Results in ResultSet'
  self.INSERT_END_pInitSql = '\')'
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
  self.tableName_pInitSql = tableName
  return
InitSql.setDatabaseConnectionInfoInterface = (databaseConnectionInfoInterface) =>
  self.databaseConnectionInfoInterface_pInitSql = databaseConnectionInfoInterface
  return
InitSql.createTable = (tableData) =>
  jm_fn_3 = ->
    stringBuffer = StringMaker.new()
    stringBuffer\append('Creating Table: ')
    stringBuffer\append(tableData)
    PreLogUtil.put(require('allbinary_java').to_string(stringBuffer), self.INIT_SQL_pInitSql, 'createTable()')
    self\executeSQLStatement(tableData)
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
        PreLogUtil.putOE(self.commonStrings.EXCEPTION, self.INIT_SQL_pInitSql, 'createTable()', e)
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
InitSql.dropTable = =>
  sqlStatement = require('allbinary_java').to_string(self.sqlStrings.DROP_TABLE) .. require('allbinary_java').to_string(self.tableName_pInitSql)
  jm_fn_4 = ->
    self\executeSQLStatement(sqlStatement)
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
        PreLogUtil.putOE(self.commonStrings.EXCEPTION, self.INIT_SQL_pInitSql, 'dropTables()', e)
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
InitSql.getRow = (keysAndValues) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.sqlStrings.SELECT_ALL_FROM)
  stringBuffer\append(self.tableName_pInitSql)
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
    sqlStatement = require('allbinary_java').to_string(stringBuffer)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      PreLogUtil.put(require('allbinary_java').to_string(self.sqlStrings.SQL_STATEMENT_LABEL) .. require('allbinary_java').to_string(sqlStatement), self.INIT_SQL_pInitSql, self.METHOD_GET_ROW_pInitSql)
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
        PreLogUtil.put(require('allbinary_java').to_string(self.ROW_VALUE_LABEL_pInitSql) .. require('allbinary_java').to_string(require('allbinary_java').to_string(result)), self.INIT_SQL_pInitSql, self.METHOD_GET_ROW_pInitSql)
      do
        return '__jreturn', result
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
      PreLogUtil.put(self.NO_RESULTS_IN_RESULT_SET_pInitSql, self.INIT_SQL_pInitSql, self.METHOD_GET_ROW_pInitSql)
    do
      return '__jreturn', nil
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
        PreLogUtil.putOE(require('allbinary_java').to_string(self.FAILED_SQL_STATEMENT) .. require('allbinary_java').to_string(stringBuffer), self.INIT_SQL_pInitSql, self.METHOD_GET_ROW_pInitSql, e)
      return nil
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
InitSql.updateWhere = (key, value, updatedKeyValuePairs) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.sqlStrings.UPDATE)
  stringBuffer\append(self.tableName_pInitSql)
  stringBuffer\append(self.sqlStrings.SET)
  jm_fn_6 = ->
    columnArray = updatedKeyValuePairs\keySet()\toArray()
    size = (columnArray.n or (#columnArray))
    for i = 0, size - 1
      columnName = require('allbinary_java').to_string(columnArray[i + 1])
      stringBuffer\append(self.commonSeps.SPACE)
      stringBuffer\append(columnName)
      stringBuffer\append(self.EQUAL_QUOTE_pInitSql)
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
    sqlStatement = require('allbinary_java').to_string(stringBuffer)
    self\executeSQLStatement(sqlStatement)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      PreLogUtil.put(require('allbinary_java').to_string(self.SUCCESS_SQL_STATEMENT) .. require('allbinary_java').to_string(sqlStatement), self.INIT_SQL_pInitSql, self.METHOD_UPDATE_WHERE_pInitSql)
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
        PreLogUtil.putOE(require('allbinary_java').to_string(self.FAILED_SQL_STATEMENT) .. require('allbinary_java').to_string(stringBuffer), self.INIT_SQL_pInitSql, self.METHOD_UPDATE_WHERE_pInitSql, e)
  if not try_ok
    error(try_error, 0)
  return
InitSql.insert = (values) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.sqlStrings.INSERT_INTO)
  stringBuffer\append(self.tableName_pInitSql)
  stringBuffer\append(self.sqlStrings.VALUES)
  jm_fn_7 = ->
    size = values\size()
    for i = 0, size - 1 - 1
      value = self\getValue(values\get(i))
      stringBuffer\append(value)
      stringBuffer\append(self.sqlStrings.SINGLE_QUOTE_COMMA_SEP)
    value = self\getValue(values\get(values\size() - 1))
    stringBuffer\append(value)
    stringBuffer\append(self.INSERT_END_pInitSql)
    sqlStatement = require('allbinary_java').to_string(stringBuffer)
    self\executeSQLStatement(sqlStatement)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      PreLogUtil.put(require('allbinary_java').to_string(self.SUCCESS_SQL_STATEMENT) .. require('allbinary_java').to_string(sqlStatement), self.INIT_SQL_pInitSql, self.INSERT)
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
        PreLogUtil.putOE(require('allbinary_java').to_string(self.FAILED_SQL_STATEMENT) .. require('allbinary_java').to_string(require('allbinary_java').to_string(stringBuffer)), self.INIT_SQL_pInitSql, self.INSERT, e)
  if not try_ok
    error(try_error, 0)
  return
InitSql.getValue = (value) =>
  if StringValidationUtil.getInstance()\isEmpty(value)
    return self.stringUtil.EMPTY_STRING
  else
    return value
  return
InitSql.executeSQLStatement = (statement) =>
  jm_fn_8 = ->
    if rawequal(self.conn_pInitSql, nil)
      self\initialize()
    stmt = self.conn_pInitSql\createStatement()
    stmt\execute(statement)
    rset = stmt\getResultSet()
    stmt\close()
    do
      return '__jreturn', rset
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'SQLException')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
        PreLogUtil.putOE(self.commonStrings.EXCEPTION, self.INIT_SQL_pInitSql, 'executeSQLStatement()', e)
      error(e, 0)
    elseif require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
        PreLogUtil.putOE(self.commonStrings.EXCEPTION, self.INIT_SQL_pInitSql, 'executeSQLStatement()', e)
      error(e, 0)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
InitSql.createConnection = =>
  jm_fn_9 = ->
    if rawequal(self.useridAndPassword_pInitSql, true)
      self.conn_pInitSql = DriverManager.getConnection(self.databaseConnectionInfoInterface_pInitSql\getUrl(), self.userid_pInitSql, self.password_pInitSql)
    else
      self.conn_pInitSql = DriverManager.getConnection(self.databaseConnectionInfoInterface_pInitSql\getUrl())
    return
  try_ok, try_error, try_value = pcall(jm_fn_9)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'SQLException')
      try_ok = true
      se = try_error
      PreLogUtil.putOE(self.commonStrings.EXCEPTION, self.INIT_SQL_pInitSql, 'createConnection()', se)
      error(se, 0)
  if not try_ok
    error(try_error, 0)
  return
InitSql.initialize = =>
  jm_fn_10 = ->
    jm_fn_11 = ->
      jdbcDriver = self.databaseConnectionInfoInterface_pInitSql\getJdbcDriver()
      PreLogUtil.put(require('allbinary_java').to_string(StringMaker.new()\append('Loading DbConnnectionInfo: ')\append((require('allbinary_java').get_class(self.databaseConnectionInfoInterface_pInitSql).javaClassName or require('allbinary_java').get_class(self.databaseConnectionInfoInterface_pInitSql).className))\append(' Driver: ')\append(jdbcDriver)), self.INIT_SQL_pInitSql, 'initialize()')
      require((jdbcDriver))\newInstance()
      return
    try_ok, try_error, try_value = pcall(jm_fn_11)
    if not try_ok
      try_error = require('allbinary_java').throwable(try_error)
      if require('allbinary_java').catches(try_error, 'Exception')
        try_ok = true
        e = try_error
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
          PreLogUtil.putOE('LoadDriver Failed: ' .. require('allbinary_java').to_string(self.databaseConnectionInfoInterface_pInitSql\getJdbcDriver()), self.INIT_SQL_pInitSql, 'initialize()', e)
        error(e, 0)
    if not try_ok
      error(try_error, 0)
    if rawequal(self.userid_pInitSql, nil) and rawequal(self.password_pInitSql, nil)
      self.useridAndPassword_pInitSql = true
    self\createConnection()
    return
  try_ok, try_error, try_value = pcall(jm_fn_10)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      se = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
        PreLogUtil.putOE(self.commonStrings.EXCEPTION, self.INIT_SQL_pInitSql, 'initialize()', se)
      error(se, 0)
  if not try_ok
    error(try_error, 0)
  return
InitSql.getDatabaseConnectionInfoInterface = =>
  return self.databaseConnectionInfoInterface_pInitSql
return InitSql

