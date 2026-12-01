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
-- package org.allbinary.logic.communication.smtp.configuration.user.event
UserEmailEventConfiguration = {}
package.loaded['org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfiguration'] = UserEmailEventConfiguration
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
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
UserEmailEventConfigurationInterface = require('org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationInterface')
UserEmailEventConfigurationData = java_lazy('org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationData')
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
UserEmailEventConfiguration.__index = UserEmailEventConfiguration
UserEmailEventConfiguration.className = 'UserEmailEventConfiguration'
UserEmailEventConfiguration.javaClassName = 'org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfiguration'
UserEmailEventConfiguration.java_implements = ' UserEmailEventConfigurationInterface '
UserEmailEventConfiguration.java_interfaces = ->
  return {UserEmailEventConfigurationInterface}
UserEmailEventConfiguration._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.name_f == nil
    self.name_f = nil
  if self.eventListenerClassPath == nil
    self.eventListenerClassPath = nil
  return
UserEmailEventConfiguration._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 0
    return UserEmailEventConfiguration._new0(self, ...)
  elseif count == 1
    return UserEmailEventConfiguration._new1(self, ...)
  error('No constructor of UserEmailEventConfiguration takes ' .. count .. ' arguments')
  return
UserEmailEventConfiguration.new = (...) ->
  self = setmetatable({}, UserEmailEventConfiguration)
  UserEmailEventConfiguration._jinit(self, ...)
  return self
UserEmailEventConfiguration._new0 = (self) ->
  UserEmailEventConfiguration._init_fields(self)
  self\setName(StringUtil.getInstance().EMPTY_STRING)
  self\setEventListenerClassPath(StringUtil.getInstance().EMPTY_STRING)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().EMAILLOGGING)
    self.logUtil\putF('New', self, ' Constructor')
  return self
UserEmailEventConfiguration._new1 = (self, hashMap) ->
  UserEmailEventConfiguration._init_fields(self)
  self\setName(hashMap\get(UserEmailEventConfigurationData.NAME))
  self\setEventListenerClassPath(hashMap\get(UserEmailEventConfigurationData.LISTENER_CLASSPATH))
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().EMAILLOGGING)
    self.logUtil\putF(require('allbinary_java').to_string('Log: ') .. require('allbinary_java').to_string(self\log()), self, ' Constructor')
  return self
UserEmailEventConfiguration.getName = =>
  return self.name_f
UserEmailEventConfiguration.setName = (name) =>
  self.name_f = name
  return
UserEmailEventConfiguration.getEventListenerClassPath = =>
  return self.eventListenerClassPath
UserEmailEventConfiguration.setEventListenerClassPath = (eventListenerClassPath) =>
  self.eventListenerClassPath = eventListenerClassPath
  return
UserEmailEventConfiguration.log = =>
  return require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('\nUser Email Event Log Info:') .. require('allbinary_java').to_string('\nName: ')) .. require('allbinary_java').to_string(self\getName())) .. require('allbinary_java').to_string('\nEventListenerClassPath: ')) .. require('allbinary_java').to_string(self\getEventListenerClassPath())
return UserEmailEventConfiguration

