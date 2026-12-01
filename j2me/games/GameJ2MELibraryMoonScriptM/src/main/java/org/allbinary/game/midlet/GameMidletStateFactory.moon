-- Generated Code Do Not Modify
-- package org.allbinary.game.midlet
GameMidletStateFactory = {}
package.loaded['org.allbinary.game.midlet.GameMidletStateFactory'] = GameMidletStateFactory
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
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
GameMidletStateFactory.__index = GameMidletStateFactory
GameMidletStateFactory.className = 'GameMidletStateFactory'
GameMidletStateFactory.javaClassName = 'org.allbinary.game.midlet.GameMidletStateFactory'
GameMidletStateFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.currentGameState = GameStateFactory.getInstance().NO_GAME_STATE
  return
GameMidletStateFactory._jinit = (self) ->
  GameMidletStateFactory._init_fields(self)
  return self
GameMidletStateFactory.new = (...) ->
  self = setmetatable({}, GameMidletStateFactory)
  GameMidletStateFactory._jinit(self, ...)
  return self
GameMidletStateFactory.getInstance = ->
  return GameMidletStateFactory.INSTANCE
GameMidletStateFactory.getCurrentGameState = =>
  return self.currentGameState
GameMidletStateFactory.setCurrentGameState = (currentGameState) =>
  self.logUtil\putF(tostring(StringMaker.new()\append(CommonLabels.getInstance().CURRENT)\append(' GameState: ')\append(StringUtil.getInstance()\toString(currentGameState))), self, 'setCurrentGameState')
  self.currentGameState = currentGameState
  return
GameMidletStateFactory.INSTANCE = GameMidletStateFactory.new()
return GameMidletStateFactory

