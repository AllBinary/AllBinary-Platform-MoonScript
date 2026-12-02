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
AbSqlTable = {}
package.loaded['org.allbinary.logic.communication.sql.AbSqlTable'] = AbSqlTable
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
DbConnectionInfo = java_lazy('org.allbinary.business.init.db.DbConnectionInfo')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
AbSqlBasic = require('org.allbinary.logic.communication.sql.AbSqlBasic')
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
AbSqlTable.__index = AbSqlTable
AbSqlTable.className = 'AbSqlTable'
AbSqlTable.javaClassName = 'org.allbinary.logic.communication.sql.AbSqlTable'
setmetatable(AbSqlTable, {__index: AbSqlBasic})
AbSqlTable._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.tableName == nil
    self.tableName = nil
  self.METHOD_CREATED_TABLE = 'createTable()'
  self.METHOD_DROP_TABLE = 'dropTable()'
  self.TABLE_CREATION_SUCCESS = 'Table Creation Successful: '
  self.DROPPED_SUCCESS = ' Dropped Successfully'
  return
AbSqlTable._jinit = (self, databaseConnectionInfoInterface) ->
  java_super_init(AbSqlBasic, self, databaseConnectionInfoInterface)
  AbSqlTable._init_fields(self)
  return self
AbSqlTable.new = (...) ->
  self = setmetatable({}, AbSqlTable)
  AbSqlTable._jinit(self, ...)
  return self
AbSqlTable.setTableName = (tableName) =>
  self.tableName = tableName
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(AbSqlTable, 'setTableName', 1, jm_fn_3)
AbSqlTable.getTableName = =>
  return self.tableName
java_overload(AbSqlTable, 'getTableName', 0)
AbSqlTable.createTable = (data) =>
  jm_fn_4 = ->
    self\executeSQLStatement(data)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(self.TABLE_CREATION_SUCCESS) .. require('allbinary_java').to_string(self.tableName)) .. require('allbinary_java').to_string(' with statement: ')) .. require('allbinary_java').to_string(data), self, self.METHOD_CREATED_TABLE)
    do
      return '__jreturn', require('allbinary_java').to_string(self.tableName) .. require('allbinary_java').to_string(self.sqlStrings.CREATE_RETURN)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
      self.logUtil\put(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('Table Creation Failed: ') .. require('allbinary_java').to_string(self.tableName)) .. require('allbinary_java').to_string(' with statement: ')) .. require('allbinary_java').to_string(data), self, self.METHOD_CREATED_TABLE, e)
    return require('allbinary_java').to_string(require('allbinary_java').to_string('Failed to Create ') .. require('allbinary_java').to_string(self.tableName)) .. require('allbinary_java').to_string(' table.')
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(AbSqlTable, 'createTable', 1, jm_fn_5)
AbSqlTable.dropTable = =>
  sqlStatement = require('allbinary_java').to_string(self.sqlStrings.DROP_TABLE) .. require('allbinary_java').to_string(self.tableName)
  jm_fn_6 = ->
    self\executeSQLStatement(sqlStatement)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(require('allbinary_java').to_string(self.SUCCESS_SQL_STATEMENT) .. require('allbinary_java').to_string(sqlStatement), self, self.METHOD_DROP_TABLE)
    do
      return '__jreturn', require('allbinary_java').to_string(self.tableName) .. require('allbinary_java').to_string(self.DROPPED_SUCCESS)
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
      self.logUtil\put(require('allbinary_java').to_string(self.FAILED_SQL_STATEMENT) .. require('allbinary_java').to_string(sqlStatement), self, self.METHOD_DROP_TABLE, e)
    return require('allbinary_java').to_string(require('allbinary_java').to_string('Failed to Drop ') .. require('allbinary_java').to_string(self.tableName)) .. require('allbinary_java').to_string(' table.')
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(AbSqlTable, 'dropTable', 0)
return AbSqlTable

