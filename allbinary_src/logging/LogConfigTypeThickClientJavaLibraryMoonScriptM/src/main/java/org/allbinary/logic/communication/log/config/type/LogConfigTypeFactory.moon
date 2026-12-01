-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2022 AllBinary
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
LogConfigType = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigType')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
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
LogConfigTypeFactory.__index = LogConfigTypeFactory
LogConfigTypeFactory.className = 'LogConfigTypeFactory'
LogConfigTypeFactory.javaClassName = 'org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory'
LogConfigTypeFactory._init_fields = =>
  self.NO_DESCRIPTION = 'No Description'
  self.OS = LogConfigType.new('Operating System', self.NO_DESCRIPTION)
  self.FACTORYERROR = LogConfigType.new('Factory Error', self.NO_DESCRIPTION)
  self.FILE = LogConfigType.new('File', self.NO_DESCRIPTION)
  self.FILEERROR = LogConfigType.new('File Error', self.NO_DESCRIPTION)
  self.IDLOGGING = LogConfigType.new('ID Logging', self.NO_DESCRIPTION)
  self.REPLACE = LogConfigType.new('Replace', self.NO_DESCRIPTION)
  self.REPLACE_INFO = LogConfigType.new('Replace Info', self.NO_DESCRIPTION)
  self.REPLACEERROR = LogConfigType.new('Replace Error', self.NO_DESCRIPTION)
  return
LogConfigTypeFactory.getInstance = ->
  return LogConfigTypeFactory.instance_f
LogConfigTypeFactory._jinit = (self) ->
  LogConfigTypeFactory._init_fields(self)
  LogConfigTypes.LOGGING\add(self.OS)
  LogConfigTypes.LOGGING\add(self.FACTORYERROR)
  return self
LogConfigTypeFactory.new = (...) ->
  self = setmetatable({}, LogConfigTypeFactory)
  LogConfigTypeFactory._jinit(self, ...)
  return self
LogConfigTypeFactory.instance_f = LogConfigTypeFactory.new()
return LogConfigTypeFactory

