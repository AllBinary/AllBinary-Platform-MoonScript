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
AbSqlBean = {}
package.loaded['org.allbinary.logic.communication.sql.AbSqlBean'] = AbSqlBean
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
ResultSet = java_lazy('java.sql.ResultSet')
HashMap = java_lazy('java.util.HashMap')
Set = java_lazy('java.util.Set')
DbConnectionInfo = java_lazy('org.allbinary.business.init.db.DbConnectionInfo')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
GLOBALS2 = java_lazy('org.allbinary.globals.GLOBALS2')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
AbSqlRow = require('org.allbinary.logic.communication.sql.AbSqlRow')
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
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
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
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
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
AbSqlBean.__index = AbSqlBean
AbSqlBean.className = 'AbSqlBean'
AbSqlBean.javaClassName = 'org.allbinary.logic.communication.sql.AbSqlBean'
setmetatable(AbSqlBean, {__index: AbSqlRow})
AbSqlBean._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.METHOD_GET_FIELD_pAbSqlBean = 'getField'
  self.METHOD_IS_SUBSET_OF_ENTRY_pAbSqlBean = 'isSubsetOfEntry'
  return
AbSqlBean._jinit = (self, databaseConnectionInfoInterface) ->
  java_super_init(AbSqlRow, self, databaseConnectionInfoInterface)
  AbSqlBean._init_fields(self)
  return self
AbSqlBean.new = (...) ->
  self = setmetatable({}, AbSqlBean)
  AbSqlBean._jinit(self, ...)
  return self
AbSqlBean.getField_j3 = (key, value, requestedField) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.sqlStrings.SELECT)
  stringBuffer\append(requestedField)
  stringBuffer\append(self.sqlStrings.FROM)
  stringBuffer\append(self\getTableName())
  stringBuffer\append(self.sqlStrings.WHERE)
  stringBuffer\append(key)
  stringBuffer\append(self.sqlStrings.EQUAL_QUOTE)
  stringBuffer\append(value)
  stringBuffer\append(self.sqlStrings.CLOSE_QUOTE)
  sqlStatement = require('allbinary_java').to_string(stringBuffer)
  jm_fn_3 = ->
    field = self.stringUtil.EMPTY_STRING
    rset = self\executeSQLStatement(sqlStatement)
    while rset\next()
      field = rset\getString(requestedField)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
        stringBuffer\delete(0, stringBuffer\length())
        stringBuffer\append(self.sqlStrings.SQL_STATEMENT_LABEL)
        stringBuffer\append(sqlStatement)
        stringBuffer\append(self.sqlStrings.FIELD_VALUE)
        stringBuffer\append(field)
        self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, self.METHOD_GET_FIELD_pAbSqlBean)
      do
        return '__jreturn', field
    do
      return '__jreturn', nil
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
        self.logUtil\put(require('allbinary_java').to_string(self.FAILED_SQL_STATEMENT) .. require('allbinary_java').to_string(sqlStatement), self, self.METHOD_GET_FIELD_pAbSqlBean, e)
      return require('allbinary_java').to_string(self.FAILED_SQL_STATEMENT) .. require('allbinary_java').to_string(sqlStatement)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
AbSqlBean.getField_j2 = (keysAndValues, requestedField) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.sqlStrings.SELECT)
  stringBuffer\append(requestedField)
  stringBuffer\append(self.sqlStrings.FROM)
  stringBuffer\append(self\getTableName())
  stringBuffer\append(self.sqlStrings.WHERE)
  jm_fn_4 = ->
    field = self.stringUtil.EMPTY_STRING
    set = keysAndValues\keySet()
    keyArray = set\toArray()
    size = (keyArray.n or (#keyArray))
    key = nil
    value = nil
    for i = 0, size - 1
      key = keyArray[i + 1]
      value = tostring(keysAndValues\get(key))
      stringBuffer\append(key)
      stringBuffer\append(self.sqlStrings.EQUAL_QUOTE)
      stringBuffer\append(value)
      stringBuffer\append(self.sqlStrings.CLOSE_QUOTE)
      if i < size - 1
        stringBuffer\append(self.sqlStrings.AND)
    sqlStatement = require('allbinary_java').to_string(stringBuffer)
    rset = self\executeSQLStatement(sqlStatement)
    while rset\next()
      field = rset\getString(requestedField)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
        stringBuffer\delete(0, stringBuffer\length())
        stringBuffer\append(self.sqlStrings.SQL_STATEMENT_LABEL)
        stringBuffer\append(sqlStatement)
        stringBuffer\append(self.sqlStrings.FIELD_VALUE)
        stringBuffer\append(field)
        self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, self.METHOD_GET_FIELD_pAbSqlBean)
      do
        return '__jreturn', field
    do
      return '__jreturn', nil
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      sqlStatement = require('allbinary_java').to_string(stringBuffer)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
        self.logUtil\put(require('allbinary_java').to_string(self.FAILED_SQL_STATEMENT) .. require('allbinary_java').to_string(sqlStatement), self, self.METHOD_GET_FIELD_pAbSqlBean, e)
      return require('allbinary_java').to_string(self.FAILED_SQL_STATEMENT) .. require('allbinary_java').to_string(sqlStatement)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
AbSqlBean.getField = (...) =>
  count = select('#', ...)
  if count == 3
    return self\getField_j3(...)
  if count == 2
    return self\getField_j2(...)
  parent = getmetatable(AbSqlBean).__index
  if parent.getField
    return parent.getField(self, ...)
  error('No method getField takes ' .. count .. ' arguments')
  return
AbSqlBean.getField__jdispatcher = AbSqlBean.getField
AbSqlBean.isSubsetOfEntry = (key, value, columnsAndValues) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.sqlStrings.SELECT)
  jm_fn_5 = ->
    keyArray = columnsAndValues\keySet()\toArray()
    size = (keyArray.n or (#keyArray))
    stringBuffer\append(self.commonSeps.SPACE)
    stringBuffer\append(key)
    for i = 0, size - 1
      stringBuffer\append(self.commonSeps.SPACE)
      stringBuffer\append(require('allbinary_java').to_string(keyArray[i + 1]))
    stringBuffer\append(self.sqlStrings.FROM)
    stringBuffer\append(self\getTableName())
    stringBuffer\append(self.sqlStrings.WHERE)
    stringBuffer\append(key)
    stringBuffer\append(self.sqlStrings.EQUAL_QUOTE)
    stringBuffer\append(value)
    stringBuffer\append(self.sqlStrings.CLOSE_QUOTE)
    sqlStatement = require('allbinary_java').to_string(stringBuffer)
    rset = self\executeSQLStatement(sqlStatement)
    columnName = nil
    field = nil
    while rset\next()
      keyArray2 = columnsAndValues\keySet()\toArray()
      size2 = (keyArray2.n or (#keyArray2))
      for i = 0, size2 - 1
        columnName = require('allbinary_java').to_string(keyArray2[i + 1])
        field = require('allbinary_java').to_string(rset\getObject(columnName))
        if not rawequal(((field < columnsAndValues\get(columnName) and (-1)) or (field > columnsAndValues\get(columnName) and 1) or 0), 0)
          do
            return '__jreturn', GLOBALS2.NOTASUBSET
    if not rawequal(rset\getRow(), 1)
      do
        return '__jreturn', GLOBALS2.NOTASUBSET
    else
      do
        return '__jreturn', GLOBALS2.ISASUBSET
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      sqlStatement = require('allbinary_java').to_string(stringBuffer)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
        self.logUtil\put(require('allbinary_java').to_string(self.FAILED_SQL_STATEMENT) .. require('allbinary_java').to_string(sqlStatement), self, self.METHOD_IS_SUBSET_OF_ENTRY_pAbSqlBean, e)
      return require('allbinary_java').to_string(self.FAILED_SQL_STATEMENT) .. require('allbinary_java').to_string(sqlStatement)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_6 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or type(java_a2) == 'string') and (java_a3 == nil or java_is(java_a3, 'HashMap'))
  java_overload(AbSqlBean, 'isSubsetOfEntry', 3, jm_fn_6, 'ClassOrInterfaceType:String,ClassOrInterfaceType:String,ClassOrInterfaceType:HashMap')
return AbSqlBean

