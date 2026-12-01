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
-- package org.allbinary.logic.communication.log.config.type
LogConfigTypeFactory = {}
package.loaded['org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory'] = LogConfigTypeFactory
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
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
LogConfigTypeFactory_jm3 = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigType = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigType')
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
LogConfigTypeFactory_jm3.__index = LogConfigTypeFactory_jm3
LogConfigTypeFactory_jm3.className = 'LogConfigTypeFactory'
LogConfigTypeFactory_jm3.javaClassName = 'org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory'
LogConfigTypeFactory_jm3._init_fields = =>
  self.NO_DESCRIPTION = 'No Description'
  self.INIT_SERVER = LogConfigType.new('Init Server', self.NO_DESCRIPTION)
  self.LOBBY_SERVER = LogConfigType.new('Lobby Server', self.NO_DESCRIPTION)
  self.GAME_SERVER = LogConfigType.new('Game Server', self.NO_DESCRIPTION)
  self.GAME_SIMULATOR = LogConfigType.new('Game Simulator', self.NO_DESCRIPTION)
  self.CUSTOM_TYPES = LogConfigType.new('Custom Types', self.NO_DESCRIPTION)
  return
LogConfigTypeFactory_jm3.getInstance = ->
  return LogConfigTypeFactory_jm3.instance_f
LogConfigTypeFactory_jm3._jinit = (self) ->
  LogConfigTypeFactory_jm3._init_fields(self)
  LogConfigTypes.LOGGING\add(self.INIT_SERVER)
  return self
LogConfigTypeFactory_jm3.new = (...) ->
  self = setmetatable({}, LogConfigTypeFactory_jm3)
  LogConfigTypeFactory_jm3._jinit(self, ...)
  return self
LogConfigTypeFactory_jm3.instance_f = LogConfigTypeFactory_jm3.new()
return LogConfigTypeFactory_jm3

