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
UserEmailEventConfigurationMapping = {}
package.loaded['org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationMapping'] = UserEmailEventConfigurationMapping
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
UserEmailEventConfigurationData = java_lazy('org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationData')
UserEmailEventConfigurationInterface = java_lazy('org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationInterface')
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
UserEmailEventConfigurationMapping.__index = UserEmailEventConfigurationMapping
UserEmailEventConfigurationMapping.className = 'UserEmailEventConfigurationMapping'
UserEmailEventConfigurationMapping.javaClassName = 'org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationMapping'
UserEmailEventConfigurationMapping.java_implements = ' TableMappingInterface '
UserEmailEventConfigurationMapping.java_interfaces = ->
  return {TableMappingInterface}
UserEmailEventConfigurationMapping._init_fields = =>
  if self.userEmailEventConfigurationInterface == nil
    self.userEmailEventConfigurationInterface = nil
  return
UserEmailEventConfigurationMapping._jinit = (self, userEmailEventConfigurationInterface) ->
  UserEmailEventConfigurationMapping._init_fields(self)
  self.userEmailEventConfigurationInterface = userEmailEventConfigurationInterface
  return self
UserEmailEventConfigurationMapping.new = (...) ->
  self = setmetatable({}, UserEmailEventConfigurationMapping)
  UserEmailEventConfigurationMapping._jinit(self, ...)
  return self
UserEmailEventConfigurationMapping.toHashMap = =>
  hashMap = StdUtil.getInstance()\createHashMap()
  hashMap\put(UserEmailEventConfigurationData.NAME, self.userEmailEventConfigurationInterface\getName())
  hashMap\put(UserEmailEventConfigurationData.LISTENER_CLASSPATH, self.userEmailEventConfigurationInterface\getEventListenerClassPath())
  return hashMap
UserEmailEventConfigurationMapping.getKey = =>
  return UserEmailEventConfigurationData.NAME
UserEmailEventConfigurationMapping.toVector = =>
  vector = BasicArrayListD.new()
  vector\add(self.userEmailEventConfigurationInterface\getName())
  vector\add(self.userEmailEventConfigurationInterface\getEventListenerClassPath())
  return vector
return UserEmailEventConfigurationMapping

