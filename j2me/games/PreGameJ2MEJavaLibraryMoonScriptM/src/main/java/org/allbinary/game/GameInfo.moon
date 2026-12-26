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
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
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
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
GameInfo.__index = GameInfo
GameInfo.className = 'GameInfo'
GameInfo.javaClassName = 'org.allbinary.game.GameInfo'
GameInfo._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.gameInfoData_pGameInfo = GameInfoData.getInstance()
  if self.gameType_pGameInfo == nil
    self.gameType_pGameInfo = nil
  if self.gameMode_pGameInfo == nil
    self.gameMode_pGameInfo = nil
  if self.playerType_pGameInfo == nil
    self.playerType_pGameInfo = nil
  if self.highestLevel_pGameInfo == nil
    self.highestLevel_pGameInfo = 0
  if self.currentLevel_pGameInfo == nil
    self.currentLevel_pGameInfo = 0
  self.NEW_LEVEL_pGameInfo = 'New Level: '
  self.SET_CURRENT_LEVEL_pGameInfo = 'setCurrentLevel'
  self.NEXT_GAME_LEVEL_pGameInfo = 'nextGameLevel'
  return
GameInfo._jinit = (self, gameType, gameMode, playerType, highestLevel, currentLevel) ->
  GameInfo._init_fields(self)
  self.gameType_pGameInfo = gameType
  self.gameMode_pGameInfo = gameMode
  self\setHighestLevel(highestLevel)
  self.currentLevel_pGameInfo = currentLevel
  self.playerType_pGameInfo = playerType
  return self
GameInfo.new = (...) ->
  self = setmetatable({}, GameInfo)
  GameInfo._jinit(self, ...)
  return self
GameInfo.getGameType = =>
  return self.gameType_pGameInfo
GameInfo.getGameMode = =>
  return self.gameMode_pGameInfo
GameInfo.getPlayerType = =>
  return self.playerType_pGameInfo
GameInfo.getHighestLevel = =>
  return self.highestLevel_pGameInfo
GameInfo.setHighestLevel = (highestLevel) =>
  self.highestLevel_pGameInfo = highestLevel
  return
GameInfo.getCurrentLevel = =>
  return self.currentLevel_pGameInfo
GameInfo.setCurrentLevel = (currentLevel) =>
  self.currentLevel_pGameInfo = currentLevel
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(self.NEW_LEVEL_pGameInfo)\appendint(self\getCurrentLevel())), self, self.SET_CURRENT_LEVEL_pGameInfo)
  return
GameInfo.nextGameLevel = =>
  if self\getCurrentLevel() < self\getHighestLevel()
    self.currentLevel_pGameInfo = (((self.currentLevel_pGameInfo + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(CommonLabels.getInstance().NEXT)\append(CommonSeps.getInstance().SPACE)\append(self.NEW_LEVEL_pGameInfo)\appendint(self\getCurrentLevel())), self, self.NEXT_GAME_LEVEL_pGameInfo)
  return
GameInfo.previousGameLevel = =>
  if self\getCurrentLevel() > 1
    self.currentLevel_pGameInfo = (((self.currentLevel_pGameInfo - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return
GameInfo.isLastLevel = =>
  if self\getCurrentLevel() >= self\getHighestLevel()
    return true
  else
    return false
  return
GameInfo.toHashtable = =>
  hashtable = StdUtil.getInstance()\createHashtable()
  hashtable\put(self.gameInfoData_pGameInfo.GAME_TYPE, require('allbinary_java').to_string(self\getGameType()))
  hashtable\put(self.gameInfoData_pGameInfo.GAME_MODE, require('allbinary_java').to_string(self.gameMode_pGameInfo))
  hashtable\put(self.gameInfoData_pGameInfo.PLAYER_TYPE, require('allbinary_java').to_string(self.playerType_pGameInfo))
  hashtable\put(self.gameInfoData_pGameInfo.HIGHEST_LEVEL, require('java.lang.Integer').toString(self\getHighestLevel()))
  hashtable\put(self.gameInfoData_pGameInfo.CURRENT_LEVEL, require('java.lang.Integer').toString(self.currentLevel_pGameInfo))
  return hashtable
GameInfo.toString = =>
  stringBuffer = StringMaker.new()
  commonSeps = CommonSeps.getInstance()
  stringBuffer\append(self.gameInfoData_pGameInfo.GAME_TYPE)
  stringBuffer\append(commonSeps.EQUALS)
  stringBuffer\append(require('allbinary_java').to_string(self\getGameType()))
  stringBuffer\append(commonSeps.COMMA_SEP)
  stringBuffer\append(self.gameInfoData_pGameInfo.GAME_MODE)
  stringBuffer\append(commonSeps.EQUALS)
  stringBuffer\append(require('allbinary_java').to_string(self.gameMode_pGameInfo))
  stringBuffer\append(commonSeps.COMMA_SEP)
  stringBuffer\append(self.gameInfoData_pGameInfo.PLAYER_TYPE)
  stringBuffer\append(commonSeps.EQUALS)
  stringBuffer\append(StringUtil.getInstance()\toString(self.playerType_pGameInfo))
  stringBuffer\append(commonSeps.COMMA_SEP)
  stringBuffer\append(self.gameInfoData_pGameInfo.HIGHEST_LEVEL)
  stringBuffer\append(commonSeps.EQUALS)
  stringBuffer\appendint(self\getHighestLevel())
  stringBuffer\append(commonSeps.COMMA_SEP)
  stringBuffer\append(self.gameInfoData_pGameInfo.CURRENT_LEVEL)
  stringBuffer\append(commonSeps.EQUALS)
  stringBuffer\appendint(self.currentLevel_pGameInfo)
  return require('allbinary_java').to_string(stringBuffer)
GameInfo.__tostring = (self) ->
  return self\toString()
GameInfo.NONE = GameInfo.new(GameTypeFactory.getInstance().NONE, GameMode.NONE, PlayerTypesFactory.getInstance().PLAYER_TYPE_ONE, -(1), -(1))
GameInfo.LEVEL_NAME = 'LEVEL'
return GameInfo

