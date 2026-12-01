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
-- package org.allbinary.business.user.modules.configuration
UserConfiguration = {}
package.loaded['org.allbinary.business.user.modules.configuration.UserConfiguration'] = UserConfiguration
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
EntryData = java_lazy('org.allbinary.business.entry.EntryData')
TimeCreated = java_lazy('org.allbinary.business.time.created.TimeCreated')
TimeLastModified = java_lazy('org.allbinary.business.time.modified.TimeLastModified')
UserEmailConfiguration = java_lazy('org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfiguration')
UserEmailConfigurationInterface = java_lazy('org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationInterface')
UserConfigurationInterface = require('org.allbinary.business.user.modules.configuration.UserConfigurationInterface')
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
UserConfiguration.__index = UserConfiguration
UserConfiguration.className = 'UserConfiguration'
UserConfiguration.javaClassName = 'org.allbinary.business.user.modules.configuration.UserConfiguration'
UserConfiguration.java_implements = ' UserConfigurationInterface '
UserConfiguration.java_interfaces = ->
  return {UserConfigurationInterface}
UserConfiguration._init_fields = =>
  if self.userEmailConfigurationInterface == nil
    self.userEmailConfigurationInterface = nil
  if self.timeCreated == nil
    self.timeCreated = nil
  if self.timeLastModified == nil
    self.timeLastModified = nil
  return
UserConfiguration._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 0
    return UserConfiguration._new0(self, ...)
  elseif count == 1
    return UserConfiguration._new1(self, ...)
  error('No constructor of UserConfiguration takes ' .. count .. ' arguments')
  return
UserConfiguration.new = (...) ->
  self = setmetatable({}, UserConfiguration)
  UserConfiguration._jinit(self, ...)
  return self
UserConfiguration._new0 = (self) ->
  UserConfiguration._init_fields(self)
  self.userEmailConfigurationInterface = UserEmailConfiguration.new()
  self.timeCreated = TimeCreated.new(0)
  self.timeLastModified = TimeLastModified.new(0)
  return self
UserConfiguration._new1 = (self, hashMap) ->
  UserConfiguration._init_fields(self)
  self.userEmailConfigurationInterface = UserEmailConfiguration.new(hashMap)
  self.timeCreated = TimeCreated.new(hashMap\get(EntryData.getInstance().TIMECREATED))
  self.timeLastModified = TimeLastModified.new(hashMap\get(EntryData.getInstance().LASTMODIFIED))
  return self
UserConfiguration.getUserEmailConfigurationInterface = =>
  return self.userEmailConfigurationInterface
UserConfiguration.setUserEmailConfigurationInterface = (userEmailConfigurationInterface) =>
  self.userEmailConfigurationInterface = userEmailConfigurationInterface
  return
UserConfiguration.getTimeCreated = =>
  return self.timeCreated
UserConfiguration.getTimeLastModified = =>
  return self.timeLastModified
UserConfiguration.setTimeCreated = (timeCreated) =>
  self.timeCreated = timeCreated
  return
UserConfiguration.setTimeLastModified = (timeLastModified) =>
  self.timeLastModified = timeLastModified
  return
return UserConfiguration

