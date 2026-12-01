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
SQLException = java_lazy('java.sql.SQLException')
HashMap = java_lazy('java.util.HashMap')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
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
SqlConnectionPool.__index = SqlConnectionPool
SqlConnectionPool.className = 'SqlConnectionPool'
SqlConnectionPool.javaClassName = 'org.allbinary.logic.communication.sql.connection.pool.SqlConnectionPool'
SqlConnectionPool._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.stdUtil = StdUtil.getInstance()
  self.connectionHashMap = nil
  self.FIRST_NEW_CONNECTION_CREATED = 'First New Connection Created: '
  self.FIRST = 'First '
  self.NEW_CONNECTION_FOR = 'New Connection For '
  self.CREATED = ' Created'
  self.NUMBER_OF_SQL_CONNECTIONS_FOR = 'Number Of Sql Connections for: '
  self.NUMBER_OF_SQL_CONNECTION_VECTORS = 'Number Of Sql Connection Vectors: '
  self.IS = ' is '
  self.CONNECTION_ALLREADY_CLOSED = 'Connection AllReady Closed'
  self.METHOD_GET = 'get()'
  self.METHOD_ADD = 'add()'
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
  if rawequal(self.connectionHashMap, nil)
    self.connectionHashMap = self.stdUtil\createHashMap()
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGPOOL)
      self.logUtil\putF(require('allbinary_java').to_string(self.FIRST_NEW_CONNECTION_CREATED) .. require('allbinary_java').to_string(url), self, self.METHOD_GET)
    return DriverManager.getConnection(url)
  else
    connectionVector = self.connectionHashMap\get(url)
    if rawequal(connectionVector, nil)
      connectionVector = BasicArrayListD.new()
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGPOOL)
        stringBuffer = StringMaker.new()
        stringBuffer\append(self.FIRST)
        stringBuffer\append(self.NEW_CONNECTION_FOR)
        stringBuffer\append(url)
        stringBuffer\append(self.CREATED)
        self.logUtil\putF(tostring(stringBuffer), self, self.METHOD_GET)
      return DriverManager.getConnection(url)
    elseif rawequal(connectionVector\size(), 0)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGPOOL)
        self.logUtil\putF(tostring(StringMaker.new()\append(self.NEW_CONNECTION_FOR)\append(url)\append(self.CREATED)), self, self.METHOD_GET)
      return DriverManager.getConnection(url)
    else
      stringBuffer = StringMaker.new()
      size = connectionVector\size()
      for i = 0, size - 1
        sqlConnection = connectionVector\get(i)
        if not (sqlConnection\isClosed())
          connectionVector\remove(sqlConnection)
          self.connectionHashMap\put(url, connectionVector)
          if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGPOOL)
            stringBuffer\delete(0, stringBuffer\length())
            stringBuffer\append(self.NUMBER_OF_SQL_CONNECTIONS_FOR)
            stringBuffer\append(url)
            stringBuffer\append(self.IS)
            stringBuffer\appendint(connectionVector\size())
            self.logUtil\putF(require('allbinary_java').to_string(self.NUMBER_OF_SQL_CONNECTION_VECTORS) .. require('allbinary_java').to_string(self.connectionHashMap\size()), self, self.METHOD_GET)
            self.logUtil\putF(tostring(stringBuffer), self, self.METHOD_GET)
          return sqlConnection
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGPOOL)
    stringBuffer = StringMaker.new()
    stringBuffer\append(self.NEW_CONNECTION_FOR)
    stringBuffer\append(url)
    stringBuffer\append(self.CREATED)
    self.logUtil\putF(tostring(stringBuffer), self, self.METHOD_GET)
  return DriverManager.getConnection(url)
SqlConnectionPool.add = (url, sqlConnection) =>
  if not (sqlConnection\isClosed())
    connectionVector = nil
    if rawequal(self.connectionHashMap, nil)
      self.connectionHashMap = self.stdUtil\createHashMap()
      connectionVector = BasicArrayListD.new()
      connectionVector\add(sqlConnection)
    else
      connectionVector = self.connectionHashMap\get(url)
      if rawequal(connectionVector, nil)
        connectionVector = BasicArrayListD.new()
      connectionVector\add(sqlConnection)
      self.connectionHashMap\put(url, connectionVector)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGPOOL)
      stringBuffer = StringMaker.new()
      stringBuffer\append(self.NUMBER_OF_SQL_CONNECTIONS_FOR)
      stringBuffer\append(url)
      stringBuffer\append(self.IS)
      stringBuffer\appendint(connectionVector\size())
      self.logUtil\putF(require('allbinary_java').to_string(self.NUMBER_OF_SQL_CONNECTION_VECTORS) .. require('allbinary_java').to_string(self.connectionHashMap\size()), self, self.METHOD_ADD)
      self.logUtil\putF(tostring(stringBuffer), self, self.METHOD_ADD)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGPOOL)
    self.logUtil\putF(self.CONNECTION_ALLREADY_CLOSED, self, self.METHOD_ADD)
  return
SqlConnectionPool.instance_f = SqlConnectionPool.new()
return SqlConnectionPool

