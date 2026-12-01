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
-- package org.allbinary.logic.communication.ftp.configuration
FtpConfigurationMapping = {}
package.loaded['org.allbinary.logic.communication.ftp.configuration.FtpConfigurationMapping'] = FtpConfigurationMapping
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
HashMap = java_lazy('java.util.HashMap')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
TableMappingInterface = java_lazy('org.allbinary.data.tables.TableMappingInterface')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
FtpConfigurationData = java_lazy('org.allbinary.logic.communication.ftp.configuration.FtpConfigurationData')
FtpConfigurationInterface = java_lazy('org.allbinary.logic.communication.ftp.configuration.FtpConfigurationInterface')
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
FtpConfigurationMapping.__index = FtpConfigurationMapping
FtpConfigurationMapping.className = 'FtpConfigurationMapping'
FtpConfigurationMapping.javaClassName = 'org.allbinary.logic.communication.ftp.configuration.FtpConfigurationMapping'
FtpConfigurationMapping.java_implements = ' TableMappingInterface '
FtpConfigurationMapping.java_interfaces = ->
  return {TableMappingInterface}
FtpConfigurationMapping._init_fields = =>
  if self.ftpConfigurationInterface == nil
    self.ftpConfigurationInterface = nil
  return
FtpConfigurationMapping._jinit = (self, ftpConfigurationInterface) ->
  FtpConfigurationMapping._init_fields(self)
  self.ftpConfigurationInterface = ftpConfigurationInterface
  return self
FtpConfigurationMapping.new = (...) ->
  self = setmetatable({}, FtpConfigurationMapping)
  FtpConfigurationMapping._jinit(self, ...)
  return self
FtpConfigurationMapping.toHashMap = =>
  hashMap = StdUtil.getInstance()\createHashMap()
  hashMap\put(FtpConfigurationData.SERVER, self.ftpConfigurationInterface\getServer())
  hashMap\put(FtpConfigurationData.USERNAME, self.ftpConfigurationInterface\getUserName())
  hashMap\put(FtpConfigurationData.PASSWORD, self.ftpConfigurationInterface\getPassword())
  hashMap\put(FtpConfigurationData.PATH, self.ftpConfigurationInterface\getPath())
  return hashMap
FtpConfigurationMapping.getKey = =>
  return FtpConfigurationData.NAME
FtpConfigurationMapping.toVector = =>
  vector = BasicArrayListD.new()
  vector\add(self.ftpConfigurationInterface\getServer())
  vector\add(self.ftpConfigurationInterface\getUserName())
  vector\add(self.ftpConfigurationInterface\getPassword())
  vector\add(self.ftpConfigurationInterface\getPath())
  return vector
return FtpConfigurationMapping

