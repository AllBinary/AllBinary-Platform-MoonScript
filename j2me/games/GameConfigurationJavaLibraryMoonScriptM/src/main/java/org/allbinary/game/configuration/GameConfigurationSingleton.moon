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
-- package org.allbinary.game.configuration
GameConfigurationSingleton = {}
package.loaded['org.allbinary.game.configuration.GameConfigurationSingleton'] = GameConfigurationSingleton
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
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
GameConfiguration = java_lazy('org.allbinary.game.configuration.GameConfiguration')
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
GameConfigurationSingleton.__index = GameConfigurationSingleton
GameConfigurationSingleton.className = 'GameConfigurationSingleton'
GameConfigurationSingleton.javaClassName = 'org.allbinary.game.configuration.GameConfigurationSingleton'
GameConfigurationSingleton._init_fields = =>
  if self.list == nil
    self.list = nil
  if self.hashtable == nil
    self.hashtable = nil
  return
GameConfigurationSingleton.getInstance = ->
  return GameConfigurationSingleton.SINGLETON
GameConfigurationSingleton._jinit = (self) ->
  GameConfigurationSingleton._init_fields(self)
  self.list = BasicArrayListD.new()
  self.hashtable = StdUtil.getInstance()\createHashtable()
  return self
GameConfigurationSingleton.new = (...) ->
  self = setmetatable({}, GameConfigurationSingleton)
  GameConfigurationSingleton._jinit(self, ...)
  return self
GameConfigurationSingleton.getInstanceByName = (name) =>
  return self.hashtable\get(name)
GameConfigurationSingleton.getOptionsBasicArrayList = =>
  return self.list
GameConfigurationSingleton.add = (gameConfiguration) =>
  self.list\add(gameConfiguration)
  return
GameConfigurationSingleton.getHashtable = =>
  return self.hashtable
GameConfigurationSingleton.SINGLETON = GameConfigurationSingleton.new()
return GameConfigurationSingleton

