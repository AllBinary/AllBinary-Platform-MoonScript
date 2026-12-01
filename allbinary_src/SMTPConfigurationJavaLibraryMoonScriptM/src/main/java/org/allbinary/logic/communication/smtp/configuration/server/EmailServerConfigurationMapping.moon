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
-- package org.allbinary.logic.communication.smtp.configuration.server
EmailServerConfigurationMapping = {}
package.loaded['org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationMapping'] = EmailServerConfigurationMapping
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
EmailServerConfigurationData = java_lazy('org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationData')
EmailServerConfigurationInterface = java_lazy('org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationInterface')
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
EmailServerConfigurationMapping.__index = EmailServerConfigurationMapping
EmailServerConfigurationMapping.className = 'EmailServerConfigurationMapping'
EmailServerConfigurationMapping.javaClassName = 'org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationMapping'
EmailServerConfigurationMapping.java_implements = ' TableMappingInterface '
EmailServerConfigurationMapping.java_interfaces = ->
  return {TableMappingInterface}
EmailServerConfigurationMapping._init_fields = =>
  if self.emailServerConfigurationInterface == nil
    self.emailServerConfigurationInterface = nil
  return
EmailServerConfigurationMapping._jinit = (self, emailServerConfigurationInterface) ->
  EmailServerConfigurationMapping._init_fields(self)
  self.emailServerConfigurationInterface = emailServerConfigurationInterface
  return self
EmailServerConfigurationMapping.new = (...) ->
  self = setmetatable({}, EmailServerConfigurationMapping)
  EmailServerConfigurationMapping._jinit(self, ...)
  return self
EmailServerConfigurationMapping.toHashMap = =>
  hashMap = StdUtil.getInstance()\createHashMap()
  hashMap\put(EmailServerConfigurationData.SERVER, self.emailServerConfigurationInterface\getSmtpServer())
  hashMap\put(EmailServerConfigurationData.ACCOUNT, self.emailServerConfigurationInterface\getAccountName())
  hashMap\put(EmailServerConfigurationData.PASSWORD, self.emailServerConfigurationInterface\getPassword())
  return hashMap
EmailServerConfigurationMapping.getKey = =>
  return EmailServerConfigurationData.NAME
EmailServerConfigurationMapping.toVector = =>
  vector = BasicArrayListD.new()
  vector\add(self.emailServerConfigurationInterface\getSmtpServer())
  return vector
return EmailServerConfigurationMapping

