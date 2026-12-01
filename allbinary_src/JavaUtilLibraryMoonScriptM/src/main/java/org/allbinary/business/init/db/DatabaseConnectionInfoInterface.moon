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
DatabaseConnectionInfoInterface = {}
package.loaded['org.allbinary.business.init.db.DatabaseConnectionInfoInterface'] = DatabaseConnectionInfoInterface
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
DatabaseConnectionInfoInterface.__index = DatabaseConnectionInfoInterface
DatabaseConnectionInfoInterface.className = 'DatabaseConnectionInfoInterface'
DatabaseConnectionInfoInterface.javaClassName = 'org.allbinary.business.init.db.DatabaseConnectionInfoInterface'
DatabaseConnectionInfoInterface.getUrl = =>
  error('abstract method getUrl')
  return
DatabaseConnectionInfoInterface.getJdbcDriver = =>
  error('abstract method getJdbcDriver')
  return
DatabaseConnectionInfoInterface.getName = =>
  error('abstract method getName')
  return
DatabaseConnectionInfoInterface.getUserName = =>
  error('abstract method getUserName')
  return
DatabaseConnectionInfoInterface.getPassword = =>
  error('abstract method getPassword')
  return
DatabaseConnectionInfoInterface.getHost = =>
  error('abstract method getHost')
  return
DatabaseConnectionInfoInterface.getSchema = =>
  error('abstract method getSchema')
  return
DatabaseConnectionInfoInterface.getServer = =>
  error('abstract method getServer')
  return
DatabaseConnectionInfoInterface.getPort = =>
  error('abstract method getPort')
  return
DatabaseConnectionInfoInterface.setJdbcDriver = (value) =>
  error('abstract method setJdbcDriver')
  return
DatabaseConnectionInfoInterface.setName = (value) =>
  error('abstract method setName')
  return
DatabaseConnectionInfoInterface.setUserName = (value) =>
  error('abstract method setUserName')
  return
DatabaseConnectionInfoInterface.setPassword = (value) =>
  error('abstract method setPassword')
  return
DatabaseConnectionInfoInterface.setSchema = (value) =>
  error('abstract method setSchema')
  return
DatabaseConnectionInfoInterface.setServer = (value) =>
  error('abstract method setServer')
  return
DatabaseConnectionInfoInterface.setPort = (value) =>
  error('abstract method setPort')
  return
DatabaseConnectionInfoInterface.getUserNameKey = =>
  error('abstract method getUserNameKey')
  return
DatabaseConnectionInfoInterface.getPasswordKey = =>
  error('abstract method getPasswordKey')
  return
return DatabaseConnectionInfoInterface

