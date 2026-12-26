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
-- package org.allbinary.logic.communication.sql.connection.pool
SqlConnectionPool = {}
package.loaded['org.allbinary.logic.communication.sql.connection.pool.SqlConnectionPool'] = SqlConnectionPool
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
SQLException = java_lazy('java.sql.SQLException')
HashMap = java_lazy('java.util.HashMap')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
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
SqlConnectionPool.__index = SqlConnectionPool
SqlConnectionPool.className = 'SqlConnectionPool'
SqlConnectionPool.javaClassName = 'org.allbinary.logic.communication.sql.connection.pool.SqlConnectionPool'
SqlConnectionPool._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.stdUtil = StdUtil.getInstance()
  self.connectionHashMap_pSqlConnectionPool = nil
  self.FIRST_NEW_CONNECTION_CREATED_pSqlConnectionPool = 'First New Connection Created: '
  self.FIRST_pSqlConnectionPool = 'First '
  self.NEW_CONNECTION_FOR_pSqlConnectionPool = 'New Connection For '
  self.CREATED_pSqlConnectionPool = ' Created'
  self.NUMBER_OF_SQL_CONNECTIONS_FOR_pSqlConnectionPool = 'Number Of Sql Connections for: '
  self.NUMBER_OF_SQL_CONNECTION_VECTORS_pSqlConnectionPool = 'Number Of Sql Connection Vectors: '
  self.IS_pSqlConnectionPool = ' is '
  self.CONNECTION_ALLREADY_CLOSED_pSqlConnectionPool = 'Connection AllReady Closed'
  self.METHOD_GET_pSqlConnectionPool = 'get()'
  self.METHOD_ADD_pSqlConnectionPool = 'add()'
  return
SqlConnectionPool.getInstance = ->
  return SqlConnectionPool.instance_f
SqlConnectionPool._jinit = (self) ->
  SqlConnectionPool._init_fields(self)
  return self
SqlConnectionPool.new = (...) ->
  self = setmetatable({}, SqlConnectionPool)
  SqlConnectionPool._jinit(self, ...)
  return self
SqlConnectionPool.get = (url) =>
  if rawequal(self.connectionHashMap_pSqlConnectionPool, nil)
    self.connectionHashMap_pSqlConnectionPool = self.stdUtil\createHashMap()
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGPOOL)
      self.logUtil\putF(require('allbinary_java').to_string(self.FIRST_NEW_CONNECTION_CREATED_pSqlConnectionPool) .. require('allbinary_java').to_string(url), self, self.METHOD_GET_pSqlConnectionPool)
    return DriverManager.getConnection(url)
  else
    connectionVector = self.connectionHashMap_pSqlConnectionPool\get(url)
    if rawequal(connectionVector, nil)
      connectionVector = BasicArrayListD.new()
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGPOOL)
        stringBuffer = StringMaker.new()
        stringBuffer\append(self.FIRST_pSqlConnectionPool)
        stringBuffer\append(self.NEW_CONNECTION_FOR_pSqlConnectionPool)
        stringBuffer\append(url)
        stringBuffer\append(self.CREATED_pSqlConnectionPool)
        self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, self.METHOD_GET_pSqlConnectionPool)
      return DriverManager.getConnection(url)
    elseif rawequal(connectionVector\size(), 0)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGPOOL)
        self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(self.NEW_CONNECTION_FOR_pSqlConnectionPool)\append(url)\append(self.CREATED_pSqlConnectionPool)), self, self.METHOD_GET_pSqlConnectionPool)
      return DriverManager.getConnection(url)
    else
      stringBuffer = StringMaker.new()
      size = connectionVector\size()
      for i = 0, size - 1
        sqlConnection = connectionVector\get(i)
        if not (sqlConnection\isClosed())
          connectionVector\remove(sqlConnection)
          self.connectionHashMap_pSqlConnectionPool\put(url, connectionVector)
          if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGPOOL)
            stringBuffer\delete(0, stringBuffer\length())
            stringBuffer\append(self.NUMBER_OF_SQL_CONNECTIONS_FOR_pSqlConnectionPool)
            stringBuffer\append(url)
            stringBuffer\append(self.IS_pSqlConnectionPool)
            stringBuffer\appendint(connectionVector\size())
            self.logUtil\putF(require('allbinary_java').to_string(self.NUMBER_OF_SQL_CONNECTION_VECTORS_pSqlConnectionPool) .. require('allbinary_java').to_string(self.connectionHashMap_pSqlConnectionPool\size()), self, self.METHOD_GET_pSqlConnectionPool)
            self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, self.METHOD_GET_pSqlConnectionPool)
          return sqlConnection
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGPOOL)
    stringBuffer = StringMaker.new()
    stringBuffer\append(self.NEW_CONNECTION_FOR_pSqlConnectionPool)
    stringBuffer\append(url)
    stringBuffer\append(self.CREATED_pSqlConnectionPool)
    self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, self.METHOD_GET_pSqlConnectionPool)
  return DriverManager.getConnection(url)
SqlConnectionPool.add = (url, sqlConnection) =>
  if not (sqlConnection\isClosed())
    connectionVector = nil
    if rawequal(self.connectionHashMap_pSqlConnectionPool, nil)
      self.connectionHashMap_pSqlConnectionPool = self.stdUtil\createHashMap()
      connectionVector = BasicArrayListD.new()
      connectionVector\add(sqlConnection)
    else
      connectionVector = self.connectionHashMap_pSqlConnectionPool\get(url)
      if rawequal(connectionVector, nil)
        connectionVector = BasicArrayListD.new()
      connectionVector\add(sqlConnection)
      self.connectionHashMap_pSqlConnectionPool\put(url, connectionVector)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGPOOL)
      stringBuffer = StringMaker.new()
      stringBuffer\append(self.NUMBER_OF_SQL_CONNECTIONS_FOR_pSqlConnectionPool)
      stringBuffer\append(url)
      stringBuffer\append(self.IS_pSqlConnectionPool)
      stringBuffer\appendint(connectionVector\size())
      self.logUtil\putF(require('allbinary_java').to_string(self.NUMBER_OF_SQL_CONNECTION_VECTORS_pSqlConnectionPool) .. require('allbinary_java').to_string(self.connectionHashMap_pSqlConnectionPool\size()), self, self.METHOD_ADD_pSqlConnectionPool)
      self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, self.METHOD_ADD_pSqlConnectionPool)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGPOOL)
    self.logUtil\putF(self.CONNECTION_ALLREADY_CLOSED_pSqlConnectionPool, self, self.METHOD_ADD_pSqlConnectionPool)
  return
SqlConnectionPool.instance_f = SqlConnectionPool.new()
return SqlConnectionPool

