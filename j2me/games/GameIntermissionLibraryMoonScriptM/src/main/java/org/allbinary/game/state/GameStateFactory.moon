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
-- package org.allbinary.game.state
GameStateFactory = {}
package.loaded['org.allbinary.game.state.GameStateFactory'] = GameStateFactory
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
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
GameState = java_lazy('org.allbinary.game.state.GameState')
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
GameStateFactory.__index = GameStateFactory
GameStateFactory.className = 'GameStateFactory'
GameStateFactory.javaClassName = 'org.allbinary.game.state.GameStateFactory'
GameStateFactory._init_fields = =>
  self.index = 0
  self.NO_GAME_STATE = self\createGameState('NO_GAME_STATE')
  self.PLAYING_GAME_STATE = self\createGameState('PLAYING_GAME_STATE')
  self.SHOW_END_RESULT_GAME_STATE = self\createGameState('SHOW_END_RESULT_GAME_STATE')
  self.SHOW_HIGH_SCORE_GAME_STATE = self\createGameState('SHOW_HIGH_SCORE_GAME_STATE')
  return
GameStateFactory.getInstance = ->
  if rawequal(GameStateFactory.instance_f, NullUtil.getInstance().NULL_OBJECT)
    GameStateFactory.instance_f = GameStateFactory.new()
  return GameStateFactory.instance_f
GameStateFactory._jinit = (self) ->
  GameStateFactory._init_fields(self)
  return self
GameStateFactory.new = (...) ->
  self = setmetatable({}, GameStateFactory)
  GameStateFactory._jinit(self, ...)
  return self
GameStateFactory.createGameState = (name) =>
  jm_fn_3 = ->
    value = self.index
    self.index = value + 1
    return value
  return GameState.new(name, (jm_fn_3)())
GameStateFactory.instance_f = NullUtil.getInstance().NULL_OBJECT
return GameStateFactory

