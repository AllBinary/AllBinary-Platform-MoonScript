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
AbSqlTableUtil = {}
package.loaded['org.allbinary.logic.communication.sql.AbSqlTableUtil'] = AbSqlTableUtil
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
Portion = java_lazy('org.allbinary.business.installer.Portion')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
AbSqlTable = java_lazy('org.allbinary.logic.communication.sql.AbSqlTable')
SqlStrings = java_lazy('org.allbinary.logic.communication.sql.SqlStrings')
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
AbSqlTableUtil.__index = AbSqlTableUtil
AbSqlTableUtil.className = 'AbSqlTableUtil'
AbSqlTableUtil.javaClassName = 'org.allbinary.logic.communication.sql.AbSqlTableUtil'
AbSqlTableUtil._init_fields = =>
  self.TABLE_LABEL = 'Table: '
  self.stringUtil = StringUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.commonSeps = CommonSeps.getInstance()
  self.sqlStrings = SqlStrings.getInstance()
  return
AbSqlTableUtil._jinit = (self) ->
  AbSqlTableUtil._init_fields(self)
  return self
AbSqlTableUtil.new = ->
  return AbSqlTableUtil._jinit(setmetatable({}, AbSqlTableUtil))
AbSqlTableUtil.getInstance = ->
  return AbSqlTableUtil.instance_f
AbSqlTableUtil.backupTable = (abSqlTable) =>
  tableName = abSqlTable\getTableName()
  return require('allbinary_java').to_string(require('allbinary_java').to_string(self.TABLE_LABEL) .. require('allbinary_java').to_string(tableName)) .. require('allbinary_java').to_string(' Backup Failed')
AbSqlTableUtil.restoreTable = (abSqlTable, portion) =>
  tableName = abSqlTable\getTableName()
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.TABLE_LABEL)
  stringBuffer\append(tableName)
  stringBuffer\append(' Restoration Failed')
  return tostring(stringBuffer)
AbSqlTableUtil.instance_f = AbSqlTableUtil.new()
return AbSqlTableUtil

