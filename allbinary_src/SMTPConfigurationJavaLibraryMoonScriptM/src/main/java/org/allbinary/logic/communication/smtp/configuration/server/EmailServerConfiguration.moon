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
EmailServerConfiguration = {}
package.loaded['org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfiguration'] = EmailServerConfiguration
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
EmailServerConfigurationInterface = require('org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationInterface')
EmailServerConfigurationData = java_lazy('org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationData')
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
EmailServerConfiguration.__index = EmailServerConfiguration
EmailServerConfiguration.className = 'EmailServerConfiguration'
EmailServerConfiguration.javaClassName = 'org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfiguration'
EmailServerConfiguration.java_implements = ' EmailServerConfigurationInterface '
EmailServerConfiguration.java_interfaces = ->
  return {EmailServerConfigurationInterface}
EmailServerConfiguration._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.accountName == nil
    self.accountName = nil
  if self.password == nil
    self.password = nil
  if self.smtpServer == nil
    self.smtpServer = nil
  return
EmailServerConfiguration._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 0
    return EmailServerConfiguration._new0(self, ...)
  elseif count == 1
    return EmailServerConfiguration._new1(self, ...)
  elseif count == 3
    return EmailServerConfiguration._new3(self, ...)
  error('No constructor of EmailServerConfiguration takes ' .. count .. ' arguments')
  return
EmailServerConfiguration.new = (...) ->
  self = setmetatable({}, EmailServerConfiguration)
  EmailServerConfiguration._jinit(self, ...)
  return self
EmailServerConfiguration._new0 = (self) ->
  EmailServerConfiguration._init_fields(self)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().EMAILLOGGING)
    commonStrings = CommonStrings.getInstance()
    self.logUtil\putF(commonStrings.START, self, commonStrings.CONSTRUCTOR)
  self\setSmtpServer(StringUtil.getInstance().EMPTY_STRING)
  return self
EmailServerConfiguration._new1 = (self, hashMap) ->
  EmailServerConfiguration._init_fields(self)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().EMAILLOGGING)
    commonStrings = CommonStrings.getInstance()
    self.logUtil\putF(commonStrings.START, self, 'EmailServerConfiguration(HashMap)')
  self\setAccountName(hashMap\get(EmailServerConfigurationData.ACCOUNT))
  self\setPassword(hashMap\get(EmailServerConfigurationData.PASSWORD))
  self\setSmtpServer(hashMap\get(EmailServerConfigurationData.SERVER))
  self\log()
  return self
EmailServerConfiguration._new3 = (self, account, password, server) ->
  EmailServerConfiguration._init_fields(self)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().EMAILLOGGING)
    commonStrings = CommonStrings.getInstance()
    self.logUtil\putF(commonStrings.START, self, 'EmailServerConfiguration(HashMap)')
  self\setAccountName(account)
  self\setPassword(password)
  self\setSmtpServer(server)
  self\log()
  return self
EmailServerConfiguration.setSmtpServer = (value) =>
  self.smtpServer = value
  return
EmailServerConfiguration.getSmtpServer = =>
  return self.smtpServer
EmailServerConfiguration.getAccountName = =>
  return self.accountName
EmailServerConfiguration.setAccountName = (accountName) =>
  self.accountName = accountName
  return
EmailServerConfiguration.getPassword = =>
  return self.password
EmailServerConfiguration.setPassword = (password) =>
  self.password = password
  return
EmailServerConfiguration.log = =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().EMAILLOGGING)
    self.logUtil\putF(tostring(self), self, 'EmailServerConfiguration')
  return
EmailServerConfiguration.toString = =>
  return require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('Email Server Configuration:\n') .. require('allbinary_java').to_string('Smtp Server: \n')) .. require('allbinary_java').to_string(self\getSmtpServer())) .. require('allbinary_java').to_string('\nAccount Name: ')) .. require('allbinary_java').to_string(self\getAccountName())) .. require('allbinary_java').to_string('\nPassword: ')) .. require('allbinary_java').to_string(self\getPassword())
EmailServerConfiguration.__tostring = (self) ->
  return self\toString()
return EmailServerConfiguration

