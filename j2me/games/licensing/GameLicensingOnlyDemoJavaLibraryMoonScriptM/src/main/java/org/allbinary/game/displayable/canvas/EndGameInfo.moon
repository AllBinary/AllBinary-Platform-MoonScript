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
-- package org.allbinary.game.displayable.canvas
EndGameInfo = {}
package.loaded['org.allbinary.game.displayable.canvas.EndGameInfo'] = EndGameInfo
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
GameInfo = java_lazy('org.allbinary.game.GameInfo')
MyCanvas = java_lazy('org.allbinary.graphics.displayable.MyCanvas')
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
EndGameInfo.__index = EndGameInfo
EndGameInfo.className = 'EndGameInfo'
EndGameInfo.javaClassName = 'org.allbinary.game.displayable.canvas.EndGameInfo'
EndGameInfo._init_fields = =>
  self.NORMAL_GAME_OVER_WIN = 'You Won'
  self.TEASER_DEMO_GAME_END_LAST_LEVEL = 'End of Demo.'
  self.TEASER_DEMO_GAME_END = 'Demo Game Over.'
  self.gameOverStr = StringUtil.getInstance().EMPTY_STRING
  self.winStr = self.gameOverStr
  return
EndGameInfo._jinit = (self) ->
  EndGameInfo._init_fields(self)
  return self
EndGameInfo.new = ->
  return EndGameInfo._jinit(setmetatable({}, EndGameInfo))
EndGameInfo.update = (gameInfo, myCanvas) =>
  if gameInfo\isLastLevel()
    self\setWinStr(self.TEASER_DEMO_GAME_END_LAST_LEVEL)
    self\setGameOverStr(self.TEASER_DEMO_GAME_END_LAST_LEVEL)
  else
    self\setWinStr(self.NORMAL_GAME_OVER_WIN)
    self\setGameOverStr(self.TEASER_DEMO_GAME_END)
  return
EndGameInfo.getGameOverStr = =>
  return self.gameOverStr
EndGameInfo.setGameOverStr = (gameOverStr) =>
  self.gameOverStr = gameOverStr
  return
EndGameInfo.getWinStr = =>
  return self.winStr
EndGameInfo.setWinStr = (winStr) =>
  self.winStr = winStr
  return
return EndGameInfo

