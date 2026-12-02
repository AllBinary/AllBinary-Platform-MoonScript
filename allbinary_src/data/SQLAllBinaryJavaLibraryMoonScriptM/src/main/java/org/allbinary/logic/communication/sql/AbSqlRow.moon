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
AbSqlRow = {}
package.loaded['org.allbinary.logic.communication.sql.AbSqlRow'] = AbSqlRow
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
ResultSet = java_lazy('java.sql.ResultSet')
ResultSetMetaData = java_lazy('java.sql.ResultSetMetaData')
HashMap = java_lazy('java.util.HashMap')
Set = java_lazy('java.util.Set')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
DbConnectionInfo = java_lazy('org.allbinary.business.init.db.DbConnectionInfo')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
Replace = java_lazy('org.allbinary.logic.string.regex.replace.Replace')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
AbSqlColumn = require('org.allbinary.logic.communication.sql.AbSqlColumn')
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
AbSqlRow.__index = AbSqlRow
AbSqlRow.className = 'AbSqlRow'
AbSqlRow.javaClassName = 'org.allbinary.logic.communication.sql.AbSqlRow'
setmetatable(AbSqlRow, {__index: AbSqlColumn})
AbSqlRow._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.EQUAL_QUOTE = '=\"'
  self.ESCAPE_QUOTES = '\\\"'
  self.GET_ROW = 'Row Value: '
  self.METHOD_GET_ROW = 'getRow()'
  self.METHOD_GET_ROWS = 'getRows()'
  self.METHOD_GET_ALL_ROWS = 'getAllRows()'
  self.METHOD_UPDATE_WHERE = 'updateWhere()'
  self.METHOD_GET_ROWS_WHERE_BETWEEN = 'getRowsWhereBetween()'
  self.METHOD_DELETE_WHERE = 'deleteWhere()'
  self.ROW_VALUE_LABEL = 'Row Value: '
  self.ROW_VALUES_LABEL = 'Row Values: '
  self.NO_RESULTS_IN_RESULT_SET = 'No Results in ResultSet'
  self.COLUMN_NAME_LABEL = 'columnName: '
  self.INSERT_END = '\')'
  return
AbSqlRow._jinit = (self, databaseConnectionInfoInterface) ->
  java_super_init(AbSqlColumn, self, databaseConnectionInfoInterface)
  AbSqlRow._init_fields(self)
  return self
AbSqlRow.new = (...) ->
  self = setmetatable({}, AbSqlRow)
  AbSqlRow._jinit(self, ...)
  return self
AbSqlRow.getValue = (value) =>
  if StringValidationUtil.getInstance()\isEmpty(value)
    return self.stringUtil.EMPTY_STRING
  else
    return value
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(AbSqlRow, 'getValue', 1, jm_fn_3)
AbSqlRow.updateWhere_j3 = (key, value, updatedKeyValuePairs) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.sqlStrings.UPDATE)
  stringBuffer\append(self\getTableName())
  stringBuffer\append(self.sqlStrings.SET)
  jm_fn_4 = ->
    keyArray = updatedKeyValuePairs\keySet()\toArray()
    size = (keyArray.n or (#keyArray))
    for i = 0, size - 1
      columnName = tostring(keyArray[i + 1])
      stringBuffer\append(self.commonSeps.SPACE)
      stringBuffer\append(columnName)
      stringBuffer\append(self.EQUAL_QUOTE)
      columnValue = updatedKeyValuePairs\get(columnName)
      if rawequal(columnValue, nil)
        columnValue = self.stringUtil.EMPTY_STRING
      else
        columnValue = Replace.new(self.sqlStrings.CLOSE_QUOTE, self.ESCAPE_QUOTES)\all(columnValue)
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
      self.logUtil\putF(require('allbinary_java').to_string(self.SUCCESS_SQL_STATEMENT) .. require('allbinary_java').to_string(sqlStatement), self, self.METHOD_UPDATE_WHERE)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
      self.logUtil\put(self.FAILED_SQL_STATEMENT + stringBuffer, self, self.METHOD_UPDATE_WHERE, e)
  return
AbSqlRow.updateWhere_j2 = (whereKeyValuePairs, updatedKeyValuePairs) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.sqlStrings.UPDATE)
  stringBuffer\append(self\getTableName())
  stringBuffer\append(self.sqlStrings.SET)
  jm_fn_5 = ->
    keyArray = updatedKeyValuePairs\keySet()\toArray()
    size = (keyArray.n or (#keyArray))
    for i = 0, size - 1
      columnName = tostring(keyArray[i + 1])
      stringBuffer\append(self.commonSeps.SPACE)
      stringBuffer\append(columnName)
      stringBuffer\append(self.EQUAL_QUOTE)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
        self.logUtil\putF(require('allbinary_java').to_string(self.COLUMN_NAME_LABEL) .. require('allbinary_java').to_string(columnName), self, self.METHOD_UPDATE_WHERE)
      columnValue = updatedKeyValuePairs\get(columnName)
      if rawequal(columnValue, nil)
        columnValue = self.stringUtil.EMPTY_STRING
      else
        columnValue = Replace.new(self.sqlStrings.CLOSE_QUOTE, self.ESCAPE_QUOTES)\all(columnValue)
      stringBuffer\append(self\getValue(columnValue))
      stringBuffer\append(self.sqlStrings.CLOSE_QUOTE)
      if i < size - 1
        stringBuffer\append(self.commonSeps.COMMA)
    stringBuffer\append(self.sqlStrings.WHERE)
    set = whereKeyValuePairs\keySet()
    keyArray2 = set\toArray()
    size2 = (keyArray2.n or (#keyArray2))
    for i = 0, size2 - 1
      key = keyArray2[i + 1]
      value = whereKeyValuePairs\get(key)
      do
        stringBuffer\append(key)
        stringBuffer\append(self.sqlStrings.EQUAL_QUOTE)
        stringBuffer\append(self\getValue(value))
        stringBuffer\append(self.sqlStrings.CLOSE_QUOTE)
        if i < size2 - 1
          stringBuffer\append(self.sqlStrings.AND)
    sqlStatement = tostring(stringBuffer)
    self\executeSQLStatement(sqlStatement)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(require('allbinary_java').to_string(self.SUCCESS_SQL_STATEMENT) .. require('allbinary_java').to_string(sqlStatement), self, self.METHOD_UPDATE_WHERE)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
      self.logUtil\put(self.FAILED_SQL_STATEMENT + stringBuffer, self, self.METHOD_UPDATE_WHERE, e)
    error(e, 0)
  return
AbSqlRow.updateWhere = (...) =>
  count = select('#', ...)
  if count == 3
    return self\updateWhere_j3(...)
  if count == 2
    return self\updateWhere_j2(...)
  parent = getmetatable(AbSqlRow).__index
  if parent.updateWhere
    return parent.updateWhere(self, ...)
  error('No method updateWhere takes ' .. count .. ' arguments')
  return
AbSqlRow.updateWhere__jdispatcher = AbSqlRow.updateWhere
AbSqlRow.deleteWhere_j2 = (key, value) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.sqlStrings.DELETE)
  stringBuffer\append(self.sqlStrings.FROM)
  stringBuffer\append(self\getTableName())
  stringBuffer\append(self.sqlStrings.WHERE)
  stringBuffer\append(key)
  stringBuffer\append(self.sqlStrings.EQUAL_QUOTE)
  stringBuffer\append(value)
  stringBuffer\append(self.sqlStrings.CLOSE_QUOTE)
  jm_fn_6 = ->
    sqlStatement = tostring(stringBuffer)
    self\executeSQLStatement(sqlStatement)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(require('allbinary_java').to_string(self.SUCCESS_SQL_STATEMENT) .. require('allbinary_java').to_string(sqlStatement), self, self.METHOD_DELETE_WHERE)
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
      self.logUtil\put(require('allbinary_java').to_string(self.FAILED_SQL_STATEMENT) .. require('allbinary_java').to_string(tostring(stringBuffer)), self, self.METHOD_DELETE_WHERE, e)
  return
AbSqlRow.deleteWhere_j1 = (keysAndValues) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.sqlStrings.DELETE)
  stringBuffer\append(self.sqlStrings.FROM)
  stringBuffer\append(self\getTableName())
  stringBuffer\append(self.sqlStrings.WHERE)
  jm_fn_7 = ->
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
    self\executeSQLStatement(sqlStatement)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(require('allbinary_java').to_string(self.SUCCESS_SQL_STATEMENT) .. require('allbinary_java').to_string(sqlStatement), self, self.METHOD_DELETE_WHERE)
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
      self.logUtil\put(require('allbinary_java').to_string(self.FAILED_SQL_STATEMENT) .. require('allbinary_java').to_string(tostring(stringBuffer)), self, self.METHOD_DELETE_WHERE, e)
  return
AbSqlRow.deleteWhere = (...) =>
  count = select('#', ...)
  if count == 2
    return self\deleteWhere_j2(...)
  if count == 1
    return self\deleteWhere_j1(...)
  parent = getmetatable(AbSqlRow).__index
  if parent.deleteWhere
    return parent.deleteWhere(self, ...)
  error('No method deleteWhere takes ' .. count .. ' arguments')
  return
AbSqlRow.deleteWhere__jdispatcher = AbSqlRow.deleteWhere
AbSqlRow.insert = (values) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.sqlStrings.INSERT_INTO)
  stringBuffer\append(self\getTableName())
  stringBuffer\append(self.sqlStrings.VALUES)
  jm_fn_8 = ->
    for i = 0, values\size() - 1 - 1
      value = self\getValue(values\get(i))
      value = Replace.new(self.sqlStrings.ESCAPE, self.sqlStrings.DOUBLE_ESCAPE)\all(value)
      stringBuffer\append(value)
      stringBuffer\append(self.sqlStrings.SINGLE_QUOTE_COMMA_SEP)
    value = self\getValue(values\get(values\size() - 1))
    value = Replace.new(self.sqlStrings.ESCAPE, self.sqlStrings.DOUBLE_ESCAPE)\all(value)
    stringBuffer\append(value)
    stringBuffer\append(self.INSERT_END)
    sqlStatement = tostring(stringBuffer)
    self\executeSQLStatement(sqlStatement)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(require('allbinary_java').to_string(self.SUCCESS_SQL_STATEMENT) .. require('allbinary_java').to_string(sqlStatement), self, self.INSERT)
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
      self.logUtil\put(require('allbinary_java').to_string(self.FAILED_SQL_STATEMENT) .. require('allbinary_java').to_string(tostring(stringBuffer)), self, self.INSERT, e)
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList'))
  java_overload(AbSqlRow, 'insert', 1, jm_fn_9)
AbSqlRow.getRow = (keysAndValues) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.sqlStrings.SELECT_ALL_FROM)
  stringBuffer\append(self\getTableName())
  stringBuffer\append(self.sqlStrings.WHERE)
  jm_fn_10 = ->
    result = nil
    set = keysAndValues\keySet()
    keyArray = set\toArray()
    size = (keyArray.n or (#keyArray))
    for index = 0, size - 1
      key = keyArray[index + 1]
      value = tostring(keysAndValues\get(key))
      stringBuffer\append(key)
      stringBuffer\append(self.sqlStrings.EQUAL_QUOTE)
      stringBuffer\append(self\getValue(value))
      stringBuffer\append(self.sqlStrings.CLOSE_QUOTE)
      if index < size - 1
        stringBuffer\append(self.sqlStrings.AND)
    sqlStatement = tostring(stringBuffer)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(require('allbinary_java').to_string(self.sqlStrings.SQL_STATEMENT_LABEL) .. require('allbinary_java').to_string(sqlStatement), self, self.METHOD_GET_ROW)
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
        self.logUtil\putF(require('allbinary_java').to_string(self.ROW_VALUE_LABEL) .. require('allbinary_java').to_string(tostring(result)), self, self.METHOD_GET_ROW)
      do
        return '__jreturn', result
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
      self.logUtil\putF(self.NO_RESULTS_IN_RESULT_SET, self, self.METHOD_GET_ROW)
    do
      return '__jreturn', nil
    return
  try_ok, try_error, try_value = pcall(jm_fn_10)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
      self.logUtil\put(self.FAILED_SQL_STATEMENT + stringBuffer, self, self.METHOD_GET_ROW, e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HashMap'))
  java_overload(AbSqlRow, 'getRow', 1, jm_fn_11)
AbSqlRow.getRows_j1 = (keysAndValues) =>
  return self\getRows(keysAndValues, StringUtil.getInstance().EMPTY_STRING)
AbSqlRow.getRows_j2 = (keysAndValues, more) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.sqlStrings.SELECT_ALL_FROM)
  stringBuffer\append(self\getTableName())
  stringBuffer\append(self.sqlStrings.WHERE)
  jm_fn_12 = ->
    rows = BasicArrayListD.new()
    set = keysAndValues\keySet()
    keyArray = set\toArray()
    size = (keyArray.n or (#keyArray))
    for index = 0, size - 1
      key = keyArray[index + 1]
      value = tostring(keysAndValues\get(key))
      stringBuffer\append(key)
      stringBuffer\append(self.sqlStrings.EQUAL_QUOTE)
      stringBuffer\append(self\getValue(value))
      stringBuffer\append(self.sqlStrings.CLOSE_QUOTE)
      if index < size - 1
        stringBuffer\append(self.sqlStrings.AND)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(self.sqlStrings.SQL_STATEMENT_LABEL + stringBuffer, self, self.METHOD_GET_ROWS)
    stringBuffer\append(more)
    sqlStatement = tostring(stringBuffer)
    rset = self\executeSQLStatement(sqlStatement)
    resultSetMetaData = rset\getMetaData()
    while rset\next()
      result = self.stdUtil\createHashMap()
      columnCount = resultSetMetaData\getColumnCount()
      for index = 1, columnCount
        columnName = resultSetMetaData\getColumnName(index)
        field = rset\getString(columnName)
        result\put(columnName, field)
      resultAsString = tostring(result)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
        self.logUtil\putF(require('allbinary_java').to_string(self.GET_ROW) .. require('allbinary_java').to_string(resultAsString), self, self.METHOD_GET_ROWS)
      rows\add(result)
    do
      return '__jreturn', rows
    return
  try_ok, try_error, try_value = pcall(jm_fn_12)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
      self.logUtil\put(self.FAILED_SQL_STATEMENT + stringBuffer, self, self.METHOD_GET_ROWS, e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
AbSqlRow.getRows = (...) =>
  count = select('#', ...)
  if count == 1
    return self\getRows_j1(...)
  if count == 2
    return self\getRows_j2(...)
  parent = getmetatable(AbSqlRow).__index
  if parent.getRows
    return parent.getRows(self, ...)
  error('No method getRows takes ' .. count .. ' arguments')
  return
AbSqlRow.getRows__jdispatcher = AbSqlRow.getRows
AbSqlRow.getAllRows = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.sqlStrings.SELECT_ALL_FROM)
  stringBuffer\append(self\getTableName())
  jm_fn_13 = ->
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(self.sqlStrings.SQL_STATEMENT_LABEL + stringBuffer, self, self.METHOD_GET_ALL_ROWS)
    rows = BasicArrayListD.new()
    sqlStatement = tostring(stringBuffer)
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
        self.logUtil\putF(require('allbinary_java').to_string(self.ROW_VALUES_LABEL) .. require('allbinary_java').to_string(tostring(result)), self, self.METHOD_GET_ALL_ROWS)
      rows\add(result)
    do
      return '__jreturn', rows
    return
  try_ok, try_error, try_value = pcall(jm_fn_13)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
      self.logUtil\put(self.FAILED_SQL_STATEMENT + stringBuffer, self, self.METHOD_GET_ALL_ROWS, e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(AbSqlRow, 'getAllRows', 0)
AbSqlRow.getRowsWhereBetween_j4 = (whereKeyValuePairs, betweenColumn, smallest, largest) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.sqlStrings.SELECT_ALL_FROM)
  stringBuffer\append(self\getTableName())
  jm_fn_14 = ->
    rows = BasicArrayListD.new()
    stringBuffer\append(self.sqlStrings.WHERE)
    set = whereKeyValuePairs\keySet()
    key = nil
    value = nil
    keyArray = set\toArray()
    size = (keyArray.n or (#keyArray))
    for index = 0, size - 1
      key = keyArray[index + 1]
      value = whereKeyValuePairs\get(key)
      stringBuffer\append(key)
      stringBuffer\append(self.sqlStrings.EQUAL_QUOTE)
      stringBuffer\append(self\getValue(value))
      stringBuffer\append(self.sqlStrings.CLOSE_QUOTE)
      stringBuffer\append(self.sqlStrings.AND)
    stringBuffer\append(betweenColumn)
    stringBuffer\append(self.sqlStrings.MORE_THAN_QUOTE)
    stringBuffer\append(smallest)
    stringBuffer\append(self.sqlStrings.CLOSE_QUOTE)
    stringBuffer\append(self.sqlStrings.AND)
    stringBuffer\append(betweenColumn)
    stringBuffer\append(self.sqlStrings.LESS_THAN_QUOTE)
    stringBuffer\append(largest)
    stringBuffer\append(self.sqlStrings.CLOSE_QUOTE)
    sqlStatement = tostring(stringBuffer)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(require('allbinary_java').to_string(self.sqlStrings.SQL_STATEMENT_LABEL) .. require('allbinary_java').to_string(sqlStatement), self, self.METHOD_GET_ROWS_WHERE_BETWEEN)
    rset = self\executeSQLStatement(sqlStatement)
    resultSetMetaData = rset\getMetaData()
    result = nil
    columnNames = nil
    columnCount = 0
    columnName = nil
    field = nil
    while rset\next()
      result = self.stdUtil\createHashMap()
      columnNames = BasicArrayListD.new()
      columnCount = resultSetMetaData\getColumnCount()
      for index = 1, columnCount
        columnName = resultSetMetaData\getColumnName(index)
        field = rset\getString(columnName)
        result\put(columnName, field)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
        self.logUtil\putF(require('allbinary_java').to_string(self.ROW_VALUE_LABEL) .. require('allbinary_java').to_string(tostring(result)), self, self.METHOD_GET_ROWS_WHERE_BETWEEN)
      rows\add(result)
    do
      return '__jreturn', rows
    return
  try_ok, try_error, try_value = pcall(jm_fn_14)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
      self.logUtil\put(self.FAILED_SQL_STATEMENT + stringBuffer, self, self.METHOD_GET_ROWS_WHERE_BETWEEN, e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
AbSqlRow.getRowsWhereBetween_j3 = (betweenColumn, smallest, largest) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.sqlStrings.SELECT_ALL_FROM)
  stringBuffer\append(self\getTableName())
  jm_fn_15 = ->
    rows = BasicArrayListD.new()
    stringBuffer\append(self.sqlStrings.WHERE)
    stringBuffer\append(betweenColumn)
    stringBuffer\append(self.sqlStrings.MORE_THAN_QUOTE)
    stringBuffer\append(smallest)
    stringBuffer\append(self.sqlStrings.CLOSE_QUOTE)
    stringBuffer\append(self.sqlStrings.AND)
    stringBuffer\append(betweenColumn)
    stringBuffer\append(self.sqlStrings.LESS_THAN_QUOTE)
    stringBuffer\append(largest)
    stringBuffer\append(self.sqlStrings.CLOSE_QUOTE)
    sqlStatement = tostring(stringBuffer)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(require('allbinary_java').to_string(self.sqlStrings.SQL_STATEMENT_LABEL) .. require('allbinary_java').to_string(sqlStatement), self, self.METHOD_GET_ROWS_WHERE_BETWEEN)
    rset = self\executeSQLStatement(sqlStatement)
    resultSetMetaData = rset\getMetaData()
    columnName = nil
    field = nil
    result = nil
    columnNames = nil
    columnCount = 0
    while rset\next()
      result = self.stdUtil\createHashMap()
      columnNames = BasicArrayListD.new()
      columnCount = resultSetMetaData\getColumnCount()
      for index = 1, columnCount
        columnName = resultSetMetaData\getColumnName(index)
        field = rset\getString(columnName)
        result\put(columnName, field)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
        self.logUtil\putF(require('allbinary_java').to_string(self.ROW_VALUE_LABEL) .. require('allbinary_java').to_string(tostring(result)), self, self.METHOD_GET_ROWS_WHERE_BETWEEN)
      rows\add(result)
    do
      return '__jreturn', rows
    return
  try_ok, try_error, try_value = pcall(jm_fn_15)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
      self.logUtil\put(self.FAILED_SQL_STATEMENT + stringBuffer, self, self.METHOD_GET_ROWS_WHERE_BETWEEN, e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
AbSqlRow.getRowsWhereBetween = (...) =>
  count = select('#', ...)
  if count == 4
    return self\getRowsWhereBetween_j4(...)
  if count == 3
    return self\getRowsWhereBetween_j3(...)
  parent = getmetatable(AbSqlRow).__index
  if parent.getRowsWhereBetween
    return parent.getRowsWhereBetween(self, ...)
  error('No method getRowsWhereBetween takes ' .. count .. ' arguments')
  return
AbSqlRow.getRowsWhereBetween__jdispatcher = AbSqlRow.getRowsWhereBetween
return AbSqlRow

