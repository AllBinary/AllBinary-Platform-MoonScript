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
UserEmailEventsConfigurationMapping = {}
package.loaded['org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationMapping'] = UserEmailEventsConfigurationMapping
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
UserEmailEventsConfigurationData = java_lazy('org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationData')
UserEmailEventsConfigurationInterface = java_lazy('org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationInterface')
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
UserEmailEventsConfigurationMapping.__index = UserEmailEventsConfigurationMapping
UserEmailEventsConfigurationMapping.className = 'UserEmailEventsConfigurationMapping'
UserEmailEventsConfigurationMapping.javaClassName = 'org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationMapping'
UserEmailEventsConfigurationMapping.java_implements = ' TableMappingInterface '
UserEmailEventsConfigurationMapping.java_interfaces = ->
  return {TableMappingInterface}
UserEmailEventsConfigurationMapping._init_fields = =>
  if self.userEmailEventsConfigurationInterface == nil
    self.userEmailEventsConfigurationInterface = nil
  return
UserEmailEventsConfigurationMapping._jinit = (self, userEmailEventsConfigurationInterface) ->
  UserEmailEventsConfigurationMapping._init_fields(self)
  self.userEmailEventsConfigurationInterface = userEmailEventsConfigurationInterface
  return self
UserEmailEventsConfigurationMapping.new = (...) ->
  self = setmetatable({}, UserEmailEventsConfigurationMapping)
  UserEmailEventsConfigurationMapping._jinit(self, ...)
  return self
UserEmailEventsConfigurationMapping.toHashMap = =>
  hashMap = StdUtil.getInstance()\createHashMap()
  return hashMap
UserEmailEventsConfigurationMapping.getKey = =>
  return UserEmailEventsConfigurationData.NAME
UserEmailEventsConfigurationMapping.toVector = =>
  vector = BasicArrayListD.new()
  return vector
return UserEmailEventsConfigurationMapping

