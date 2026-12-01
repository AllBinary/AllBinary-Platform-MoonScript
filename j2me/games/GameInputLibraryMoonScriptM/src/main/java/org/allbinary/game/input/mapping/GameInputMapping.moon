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
-- package org.allbinary.game.input.mapping
GameInputMapping = {}
package.loaded['org.allbinary.game.input.mapping.GameInputMapping'] = GameInputMapping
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
GameKey = java_lazy('org.allbinary.game.input.GameKey')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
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
GameInputMapping.__index = GameInputMapping
GameInputMapping.className = 'GameInputMapping'
GameInputMapping.javaClassName = 'org.allbinary.game.input.mapping.GameInputMapping'
GameInputMapping._init_fields = =>
  self.name_f = StringUtil.getInstance().EMPTY_STRING
  self.gameKey = GameKey.NULL_GAME_KEY
  return
GameInputMapping._jinit = (self, name, gameKey) ->
  GameInputMapping._init_fields(self)
  self\setName(name)
  self\setGameKey(gameKey)
  return self
GameInputMapping.new = (...) ->
  self = setmetatable({}, GameInputMapping)
  GameInputMapping._jinit(self, ...)
  return self
GameInputMapping.setGameKey = (gameKey) =>
  self.gameKey = gameKey
  return
GameInputMapping.getGameKey = =>
  return self.gameKey
GameInputMapping.setName = (name) =>
  self.name_f = name
  return
GameInputMapping.getName = =>
  return self.name_f
return GameInputMapping

