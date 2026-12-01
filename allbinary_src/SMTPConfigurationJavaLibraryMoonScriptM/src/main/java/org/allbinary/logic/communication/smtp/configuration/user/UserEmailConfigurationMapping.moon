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
-- package org.allbinary.logic.communication.smtp.configuration.user
UserEmailConfigurationMapping = {}
package.loaded['org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationMapping'] = UserEmailConfigurationMapping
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
UserEmailConfigurationData = java_lazy('org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationData')
UserEmailConfigurationInterface = java_lazy('org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationInterface')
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
UserEmailConfigurationMapping.__index = UserEmailConfigurationMapping
UserEmailConfigurationMapping.className = 'UserEmailConfigurationMapping'
UserEmailConfigurationMapping.javaClassName = 'org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationMapping'
UserEmailConfigurationMapping.java_implements = ' TableMappingInterface '
UserEmailConfigurationMapping.java_interfaces = ->
  return {TableMappingInterface}
UserEmailConfigurationMapping._init_fields = =>
  if self.userEmailConfigurationInterface == nil
    self.userEmailConfigurationInterface = nil
  return
UserEmailConfigurationMapping._jinit = (self, userEmailConfigurationInterface) ->
  UserEmailConfigurationMapping._init_fields(self)
  self.userEmailConfigurationInterface = userEmailConfigurationInterface
  return self
UserEmailConfigurationMapping.new = (...) ->
  self = setmetatable({}, UserEmailConfigurationMapping)
  UserEmailConfigurationMapping._jinit(self, ...)
  return self
UserEmailConfigurationMapping.toHashMap = =>
  hashMap = StdUtil.getInstance()\createHashMap()
  return hashMap
UserEmailConfigurationMapping.getKey = =>
  return UserEmailConfigurationData.NAME
UserEmailConfigurationMapping.toVector = =>
  vector = BasicArrayListD.new()
  return vector
return UserEmailConfigurationMapping

