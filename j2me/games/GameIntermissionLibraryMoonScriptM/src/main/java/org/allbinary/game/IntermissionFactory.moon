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
-- package org.allbinary.game
IntermissionFactory = {}
package.loaded['org.allbinary.game.IntermissionFactory'] = IntermissionFactory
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
GameState = java_lazy('org.allbinary.game.state.GameState')
GameStateFactory = java_lazy('org.allbinary.game.state.GameStateFactory')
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
IntermissionFactory.__index = IntermissionFactory
IntermissionFactory.className = 'IntermissionFactory'
IntermissionFactory.javaClassName = 'org.allbinary.game.IntermissionFactory'
IntermissionFactory._init_fields = =>
  self.START_LEVEL_INTERMISSION_GAME_STATE = GameStateFactory.getInstance()\createGameState('START_LEVEL_INTERMISSION_GAME_STATE')
  self.WAIT_LEVEL_INTERMISSION_GAME_STATE = GameStateFactory.getInstance()\createGameState('WAIT_LEVEL_INTERMISSION_GAME_STATE')
  self.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE = GameStateFactory.getInstance()\createGameState('SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE')
  self.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE = GameStateFactory.getInstance()\createGameState('SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE')
  return
IntermissionFactory._jinit = (self) ->
  IntermissionFactory._init_fields(self)
  return self
IntermissionFactory.new = ->
  return IntermissionFactory._jinit(setmetatable({}, IntermissionFactory))
IntermissionFactory.getInstance = ->
  return IntermissionFactory.instance_f
IntermissionFactory.instance_f = IntermissionFactory.new()
return IntermissionFactory

