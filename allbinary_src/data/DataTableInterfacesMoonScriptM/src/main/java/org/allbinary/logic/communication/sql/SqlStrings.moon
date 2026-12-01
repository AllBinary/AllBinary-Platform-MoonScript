-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.sql
SqlStrings = {}
package.loaded['org.allbinary.logic.communication.sql.SqlStrings'] = SqlStrings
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
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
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
SqlStrings.__index = SqlStrings
SqlStrings.className = 'SqlStrings'
SqlStrings.javaClassName = 'org.allbinary.logic.communication.sql.SqlStrings'
SqlStrings._init_fields = =>
  self.CREATE_DATABASE = 'CREATE DATABASE '
  self.DROP_TABLE = 'DROP TABLE '
  self.CREATE_TABLE = 'CREATE TABLE '
  self.START = ' ('
  self.SELECT = 'SELECT '
  self.FROM = ' FROM '
  self.SELECT_ALL = 'SELECT *'
  self.WHERE = ' WHERE '
  self.AND = ' AND '
  self.UPDATE = 'UPDATE '
  self.SET = ' SET '
  self.SELECT_ALL_FROM = require('allbinary_java').to_string(self.SELECT_ALL) .. require('allbinary_java').to_string(self.FROM)
  self.DELETE = 'DELETE'
  self.LIKE_QUOTE = ' LIKE \"'
  self.INSERT_INTO = 'INSERT INTO '
  self.VALUES = ' VALUES (\''
  self.ORDER_BY = 'ORDER BY'
  self.COUNT = 'COUNT('
  self.ASC = 'ASC'
  self.DESC = 'DESC'
  self.PRIMARY_KEY = 'PRIMARY KEY('
  self.END = ') )'
  self.EQUAL_QUOTE = ' = \"'
  self.CLOSE_QUOTE = CommonSeps.getInstance().QUOTE
  self.EQUAL_QUOTE_NO_SPACE = '=\"'
  self.ESCAPE = '\\'
  self.DOUBLE_ESCAPE = '\\\\'
  self.MORE_THAN_QUOTE = ' > \"'
  self.LESS_THAN_QUOTE = ' < \"'
  self.SINGLE_QUOTE_COMMA_SEP = '\',\''
  self.ID = 'ID'
  self.SQL_STATEMENT_LABEL = 'SQL Statement: '
  self.COLUMN_VALUE = '\nColumn Value: '
  self.CREATE_RETURN = ' Created Successfully'
  self.FIELD_VALUE = '\nField Value: '
  return
SqlStrings._jinit = (self) ->
  SqlStrings._init_fields(self)
  return self
SqlStrings.new = ->
  return SqlStrings._jinit(setmetatable({}, SqlStrings))
SqlStrings.getInstance = ->
  return SqlStrings.instance_f
SqlStrings.instance_f = SqlStrings.new()
return SqlStrings

