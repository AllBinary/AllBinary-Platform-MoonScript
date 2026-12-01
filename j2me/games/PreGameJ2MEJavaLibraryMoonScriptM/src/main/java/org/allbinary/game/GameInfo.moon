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
GameInfo = {}
package.loaded['org.allbinary.game.GameInfo'] = GameInfo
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
GameInfoData = java_lazy('org.allbinary.game.GameInfoData')
GameMode = java_lazy('org.allbinary.game.GameMode')
GameType = java_lazy('org.allbinary.game.GameType')
GameTypeFactory = java_lazy('org.allbinary.game.GameTypeFactory')
PlayerType = java_lazy('org.allbinary.game.PlayerType')
PlayerTypesFactory = java_lazy('org.allbinary.game.PlayerTypesFactory')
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
GameInfo.__index = GameInfo
GameInfo.className = 'GameInfo'
GameInfo.javaClassName = 'org.allbinary.game.GameInfo'
GameInfo._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.gameInfoData = GameInfoData.getInstance()
  if self.gameType == nil
    self.gameType = nil
  if self.gameMode == nil
    self.gameMode = nil
  if self.playerType == nil
    self.playerType = nil
  if self.highestLevel == nil
    self.highestLevel = 0
  if self.currentLevel == nil
    self.currentLevel = 0
  self.NEW_LEVEL = 'New Level: '
  self.SET_CURRENT_LEVEL = 'setCurrentLevel'
  self.NEXT_GAME_LEVEL = 'nextGameLevel'
  return
GameInfo._jinit = (self, gameType, gameMode, playerType, highestLevel, currentLevel) ->
  GameInfo._init_fields(self)
  self.gameType = gameType
  self.gameMode = gameMode
  self\setHighestLevel(highestLevel)
  self.currentLevel = currentLevel
  self.playerType = playerType
  return self
GameInfo.new = (...) ->
  self = setmetatable({}, GameInfo)
  GameInfo._jinit(self, ...)
  return self
GameInfo.getGameType = =>
  return self.gameType
GameInfo.getGameMode = =>
  return self.gameMode
GameInfo.getPlayerType = =>
  return self.playerType
GameInfo.getHighestLevel = =>
  return self.highestLevel
GameInfo.setHighestLevel = (highestLevel) =>
  self.highestLevel = highestLevel
  return
GameInfo.getCurrentLevel = =>
  return self.currentLevel
GameInfo.setCurrentLevel = (currentLevel) =>
  self.currentLevel = currentLevel
  self.logUtil\putF(tostring(StringMaker.new()\append(self.NEW_LEVEL)\appendint(self\getCurrentLevel())), self, self.SET_CURRENT_LEVEL)
  return
GameInfo.nextGameLevel = =>
  if self\getCurrentLevel() < self\getHighestLevel()
    self.currentLevel = self.currentLevel + 1
  self.logUtil\putF(tostring(StringMaker.new()\append(CommonLabels.getInstance().NEXT)\append(CommonSeps.getInstance().SPACE)\append(self.NEW_LEVEL)\appendint(self\getCurrentLevel())), self, self.NEXT_GAME_LEVEL)
  return
GameInfo.previousGameLevel = =>
  if self\getCurrentLevel() > 1
    self.currentLevel = self.currentLevel - 1
  return
GameInfo.isLastLevel = =>
  if self\getCurrentLevel() >= self\getHighestLevel()
    return true
  else
    return false
  return
GameInfo.toHashtable = =>
  hashtable = StdUtil.getInstance()\createHashtable()
  hashtable\put(self.gameInfoData.GAME_TYPE, tostring(self\getGameType()))
  hashtable\put(self.gameInfoData.GAME_MODE, tostring(self.gameMode))
  hashtable\put(self.gameInfoData.PLAYER_TYPE, tostring(self.playerType))
  hashtable\put(self.gameInfoData.HIGHEST_LEVEL, tostring(self\getHighestLevel()))
  hashtable\put(self.gameInfoData.CURRENT_LEVEL, tostring(self.currentLevel))
  return hashtable
GameInfo.toString = =>
  stringBuffer = StringMaker.new()
  commonSeps = CommonSeps.getInstance()
  stringBuffer\append(self.gameInfoData.GAME_TYPE)
  stringBuffer\append(commonSeps.EQUALS)
  stringBuffer\append(tostring(self\getGameType()))
  stringBuffer\append(commonSeps.COMMA_SEP)
  stringBuffer\append(self.gameInfoData.GAME_MODE)
  stringBuffer\append(commonSeps.EQUALS)
  stringBuffer\append(tostring(self.gameMode))
  stringBuffer\append(commonSeps.COMMA_SEP)
  stringBuffer\append(self.gameInfoData.PLAYER_TYPE)
  stringBuffer\append(commonSeps.EQUALS)
  stringBuffer\append(StringUtil.getInstance()\toString(self.playerType))
  stringBuffer\append(commonSeps.COMMA_SEP)
  stringBuffer\append(self.gameInfoData.HIGHEST_LEVEL)
  stringBuffer\append(commonSeps.EQUALS)
  stringBuffer\appendint(self\getHighestLevel())
  stringBuffer\append(commonSeps.COMMA_SEP)
  stringBuffer\append(self.gameInfoData.CURRENT_LEVEL)
  stringBuffer\append(commonSeps.EQUALS)
  stringBuffer\appendint(self.currentLevel)
  return tostring(stringBuffer)
GameInfo.__tostring = (self) ->
  return self\toString()
GameInfo.NONE = GameInfo.new(GameTypeFactory.getInstance().NONE, GameMode.NONE, PlayerTypesFactory.getInstance().PLAYER_TYPE_ONE, -1, -1)
GameInfo.LEVEL_NAME = 'LEVEL'
return GameInfo

