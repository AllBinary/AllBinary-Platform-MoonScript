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
-- package org.allbinary.business.init.db
DbConnectionInfo = {}
package.loaded['org.allbinary.business.init.db.DbConnectionInfo'] = DbConnectionInfo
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
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
DatabaseConnectionInfoInterface = require('org.allbinary.business.init.db.DatabaseConnectionInfoInterface')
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
DbConnectionInfo.__index = DbConnectionInfo
DbConnectionInfo.className = 'DbConnectionInfo'
DbConnectionInfo.javaClassName = 'org.allbinary.business.init.db.DbConnectionInfo'
DbConnectionInfo.java_implements = ' DatabaseConnectionInfoInterface '
DbConnectionInfo.java_interfaces = ->
  return {DatabaseConnectionInfoInterface}
DbConnectionInfo._init_fields = =>
  if self.jdbcDriver == nil
    self.jdbcDriver = nil
  if self.name_f == nil
    self.name_f = nil
  if self.userName == nil
    self.userName = nil
  if self.password == nil
    self.password = nil
  if self.schema == nil
    self.schema = nil
  if self.server == nil
    self.server = nil
  if self.port == nil
    self.port = nil
  if self.url == nil
    self.url = nil
  if self.host == nil
    self.host = nil
  self.SCHEMA_SEP = '://'
  self.USER_NAME_KEY = '?user='
  self.PASSWORD_KEY = '&password='
  return
DbConnectionInfo._jinit = (self) ->
  DbConnectionInfo._init_fields(self)
  return self
DbConnectionInfo.new = (...) ->
  self = setmetatable({}, DbConnectionInfo)
  DbConnectionInfo._jinit(self, ...)
  return self
DbConnectionInfo.updateUrl = =>
  self\updateHost()
  stringBuffer = StringMaker.new()
  stringBuffer\append(self\getHost())
  stringBuffer\append(self\getName())
  stringBuffer\append(self\getUserNameKey())
  stringBuffer\append(self\getUserName())
  stringBuffer\append(self\getPasswordKey())
  stringBuffer\append(self\getPassword())
  self.url = tostring(stringBuffer)
  return
DbConnectionInfo.getUrl = =>
  return self.url
DbConnectionInfo.getJdbcDriver = =>
  return self.jdbcDriver
DbConnectionInfo.getName = =>
  return self.name_f
DbConnectionInfo.getUserName = =>
  return self.userName
DbConnectionInfo.getPassword = =>
  return self.password
DbConnectionInfo.updateHost = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(self\getSchema())
  stringBuffer\append(self.SCHEMA_SEP)
  stringBuffer\append(self\getServer())
  if (not rawequal(self\getPort(), nil)) and self\getPort()\length() > 1
    stringBuffer\append(CommonSeps.getInstance().COLON)
    stringBuffer\append(self\getPort())
  stringBuffer\append(AbPathData.getInstance().SEPARATOR)
  self.host = tostring(stringBuffer)
  return
DbConnectionInfo.getHost = =>
  return self.host
DbConnectionInfo.getSchema = =>
  return self.schema
DbConnectionInfo.getServer = =>
  return self.server
DbConnectionInfo.getPort = =>
  return self.port
DbConnectionInfo.setJdbcDriver = (value) =>
  self.jdbcDriver = value
  return
DbConnectionInfo.setName = (value) =>
  self.name_f = value
  self\updateUrl()
  return
DbConnectionInfo.setUserName = (value) =>
  self.userName = value
  self\updateUrl()
  return
DbConnectionInfo.setPassword = (value) =>
  self.password = value
  self\updateUrl()
  return
DbConnectionInfo.setSchema = (value) =>
  self.schema = value
  self\updateUrl()
  return
DbConnectionInfo.setServer = (value) =>
  self.server = value
  self\updateUrl()
  return
DbConnectionInfo.setPort = (value) =>
  self.port = value
  self\updateUrl()
  return
DbConnectionInfo.getUserNameKey = =>
  return self.USER_NAME_KEY
DbConnectionInfo.getPasswordKey = =>
  return self.PASSWORD_KEY
return DbConnectionInfo

