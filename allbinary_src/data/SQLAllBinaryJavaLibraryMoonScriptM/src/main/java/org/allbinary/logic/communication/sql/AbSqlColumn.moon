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
AbSqlColumn = {}
package.loaded['org.allbinary.logic.communication.sql.AbSqlColumn'] = AbSqlColumn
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
DbConnectionInfo = java_lazy('org.allbinary.business.init.db.DbConnectionInfo')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
AbSqlTable = require('org.allbinary.logic.communication.sql.AbSqlTable')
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
AbSqlColumn.__index = AbSqlColumn
AbSqlColumn.className = 'AbSqlColumn'
AbSqlColumn.javaClassName = 'org.allbinary.logic.communication.sql.AbSqlColumn'
setmetatable(AbSqlColumn, {__index: AbSqlTable})
AbSqlColumn._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.LARGEST_INT_VALUE_IN_COLUMN = '\nLargest Int Value in column: '
  self.METHOD_GET_LARGETS_INTEGER_IN_COLUMN = 'getLargestIntegerInColumn'
  self.METHOD_GET_COLUMN = 'getColumn'
  self.METHOD_GET_COLUMN_WHERE = 'getColumnWhere'
  self.INVALID_RESULT = '-1'
  return
AbSqlColumn._jinit = (self, databaseConnectionInfoInterface) ->
  java_super_init(AbSqlTable, self, databaseConnectionInfoInterface)
  AbSqlColumn._init_fields(self)
  return self
AbSqlColumn.new = (...) ->
  self = setmetatable({}, AbSqlColumn)
  AbSqlColumn._jinit(self, ...)
  return self
AbSqlColumn.getLargestIntegerInColumnWhere = (columnName, key, value) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.sqlStrings.SELECT)
  stringBuffer\append(columnName)
  stringBuffer\append(self.sqlStrings.FROM)
  stringBuffer\append(self\getTableName())
  stringBuffer\append(self.sqlStrings.WHERE)
  stringBuffer\append(key)
  stringBuffer\append(self.sqlStrings.EQUAL_QUOTE)
  stringBuffer\append(value)
  stringBuffer\append(self.sqlStrings.CLOSE_QUOTE)
  sqlStatement = tostring(stringBuffer)
  jm_fn_3 = ->
    largest = 0
    rset = self\executeSQLStatement(sqlStatement)
    while rset\next()
      intValue = rset\getInt(columnName)
      if intValue > largest
        largest = intValue
    largestAsString = tostring(largest)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      stringBuffer\delete(0, stringBuffer\length())
      stringBuffer\append(self.sqlStrings.SQL_STATEMENT_LABEL)
      stringBuffer\append(sqlStatement)
      stringBuffer\append(self.LARGEST_INT_VALUE_IN_COLUMN)
      stringBuffer\append(largestAsString)
      self.logUtil\putF(tostring(stringBuffer), self, self.METHOD_GET_LARGETS_INTEGER_IN_COLUMN)
    do
      return '__jreturn', largestAsString
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
      self.logUtil\put(require('allbinary_java').to_string(self.FAILED_SQL_STATEMENT) .. require('allbinary_java').to_string(sqlStatement), self, self.METHOD_GET_LARGETS_INTEGER_IN_COLUMN, e)
    return self.INVALID_RESULT
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_4 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or type(java_a2) == 'string') and (java_a3 == nil or type(java_a3) == 'string')
  java_overload(AbSqlColumn, 'getLargestIntegerInColumnWhere', 3, jm_fn_4)
AbSqlColumn.getColumn = (columnName) =>
  column = BasicArrayListD.new()
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.sqlStrings.SELECT)
  stringBuffer\append(columnName)
  stringBuffer\append(self.sqlStrings.FROM)
  stringBuffer\append(self\getTableName())
  sqlStatement = tostring(stringBuffer)
  jm_fn_5 = ->
    rset = self\executeSQLStatement(sqlStatement)
    while rset\next()
      field = tostring(rset\getObject(columnName))
      column\add(field)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      stringBuffer\delete(0, stringBuffer\length())
      stringBuffer\append(self.sqlStrings.SQL_STATEMENT_LABEL)
      stringBuffer\append(sqlStatement)
      stringBuffer\append(self.sqlStrings.COLUMN_VALUE)
      stringBuffer\append(tostring(column))
      self.logUtil\putF(tostring(stringBuffer), self, self.METHOD_GET_COLUMN)
    do
      return '__jreturn', column
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
      self.logUtil\put(require('allbinary_java').to_string(self.FAILED_SQL_STATEMENT) .. require('allbinary_java').to_string(sqlStatement), self, self.METHOD_GET_COLUMN, e)
    return column
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(AbSqlColumn, 'getColumn', 1, jm_fn_6)
AbSqlColumn.getColumnWhere = (columnName, key, value) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.sqlStrings.SELECT)
  stringBuffer\append(columnName)
  stringBuffer\append(self.sqlStrings.FROM)
  stringBuffer\append(self\getTableName())
  stringBuffer\append(self.sqlStrings.WHERE)
  stringBuffer\append(key)
  stringBuffer\append(self.sqlStrings.EQUAL_QUOTE)
  stringBuffer\append(value)
  stringBuffer\append(self.sqlStrings.CLOSE_QUOTE)
  sqlStatement = tostring(stringBuffer)
  column = BasicArrayListD.new()
  rset = nil
  field = nil
  jm_fn_7 = ->
    rset = self\executeSQLStatement(sqlStatement)
    while rset\next()
      field = tostring(rset\getObject(columnName))
      column\add(field)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      stringBuffer\delete(0, stringBuffer\length())
      stringBuffer\append(self.sqlStrings.SQL_STATEMENT_LABEL)
      stringBuffer\append(sqlStatement)
      stringBuffer\append(self.sqlStrings.COLUMN_VALUE)
      stringBuffer\append(tostring(column))
      self.logUtil\putF(tostring(stringBuffer), self, self.METHOD_GET_COLUMN_WHERE)
    do
      return '__jreturn', column
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
      self.logUtil\put(require('allbinary_java').to_string(self.FAILED_SQL_STATEMENT) .. require('allbinary_java').to_string(sqlStatement), self, self.METHOD_GET_COLUMN_WHERE, e)
    return column
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_8 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or type(java_a2) == 'string') and (java_a3 == nil or type(java_a3) == 'string')
  java_overload(AbSqlColumn, 'getColumnWhere', 3, jm_fn_8)
return AbSqlColumn

