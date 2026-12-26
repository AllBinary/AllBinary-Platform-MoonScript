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
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
DatabaseConnectionInfoInterface = require('org.allbinary.business.init.db.DatabaseConnectionInfoInterface')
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
DbConnectionInfo.__index = DbConnectionInfo
DbConnectionInfo.className = 'DbConnectionInfo'
DbConnectionInfo.javaClassName = 'org.allbinary.business.init.db.DbConnectionInfo'
DbConnectionInfo.java_implements = ' DatabaseConnectionInfoInterface '
DbConnectionInfo.java_interfaces = ->
  return {DatabaseConnectionInfoInterface}
DbConnectionInfo._init_fields = =>
  if self.jdbcDriver_pDbConnectionInfo == nil
    self.jdbcDriver_pDbConnectionInfo = nil
  if self.name_f_pDbConnectionInfo == nil
    self.name_f_pDbConnectionInfo = nil
  if self.userName_pDbConnectionInfo == nil
    self.userName_pDbConnectionInfo = nil
  if self.password_pDbConnectionInfo == nil
    self.password_pDbConnectionInfo = nil
  if self.schema_pDbConnectionInfo == nil
    self.schema_pDbConnectionInfo = nil
  if self.server_pDbConnectionInfo == nil
    self.server_pDbConnectionInfo = nil
  if self.port_pDbConnectionInfo == nil
    self.port_pDbConnectionInfo = nil
  if self.url_pDbConnectionInfo == nil
    self.url_pDbConnectionInfo = nil
  if self.host_pDbConnectionInfo == nil
    self.host_pDbConnectionInfo = nil
  self.SCHEMA_SEP_pDbConnectionInfo = '://'
  self.USER_NAME_KEY_pDbConnectionInfo = '?user='
  self.PASSWORD_KEY_pDbConnectionInfo = '&password='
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
  self.url_pDbConnectionInfo = require('allbinary_java').to_string(stringBuffer)
  return
DbConnectionInfo.getUrl = =>
  return self.url_pDbConnectionInfo
DbConnectionInfo.getJdbcDriver = =>
  return self.jdbcDriver_pDbConnectionInfo
DbConnectionInfo.getName = =>
  return self.name_f_pDbConnectionInfo
DbConnectionInfo.getUserName = =>
  return self.userName_pDbConnectionInfo
DbConnectionInfo.getPassword = =>
  return self.password_pDbConnectionInfo
DbConnectionInfo.updateHost = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(self\getSchema())
  stringBuffer\append(self.SCHEMA_SEP_pDbConnectionInfo)
  stringBuffer\append(self\getServer())
  if (not rawequal(self\getPort(), nil)) and (#self\getPort()) > 1
    stringBuffer\append(CommonSeps.getInstance().COLON)
    stringBuffer\append(self\getPort())
  stringBuffer\append(AbPathData.getInstance().SEPARATOR)
  self.host_pDbConnectionInfo = require('allbinary_java').to_string(stringBuffer)
  return
DbConnectionInfo.getHost = =>
  return self.host_pDbConnectionInfo
DbConnectionInfo.getSchema = =>
  return self.schema_pDbConnectionInfo
DbConnectionInfo.getServer = =>
  return self.server_pDbConnectionInfo
DbConnectionInfo.getPort = =>
  return self.port_pDbConnectionInfo
DbConnectionInfo.setJdbcDriver = (value) =>
  self.jdbcDriver_pDbConnectionInfo = value
  return
DbConnectionInfo.setName = (value) =>
  self.name_f_pDbConnectionInfo = value
  self\updateUrl()
  return
DbConnectionInfo.setUserName = (value) =>
  self.userName_pDbConnectionInfo = value
  self\updateUrl()
  return
DbConnectionInfo.setPassword = (value) =>
  self.password_pDbConnectionInfo = value
  self\updateUrl()
  return
DbConnectionInfo.setSchema = (value) =>
  self.schema_pDbConnectionInfo = value
  self\updateUrl()
  return
DbConnectionInfo.setServer = (value) =>
  self.server_pDbConnectionInfo = value
  self\updateUrl()
  return
DbConnectionInfo.setPort = (value) =>
  self.port_pDbConnectionInfo = value
  self\updateUrl()
  return
DbConnectionInfo.getUserNameKey = =>
  return self.USER_NAME_KEY_pDbConnectionInfo
DbConnectionInfo.getPasswordKey = =>
  return self.PASSWORD_KEY_pDbConnectionInfo
return DbConnectionInfo

