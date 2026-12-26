-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.sql
SqlStrings = {}
package.loaded['org.allbinary.logic.communication.sql.SqlStrings'] = SqlStrings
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
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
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

