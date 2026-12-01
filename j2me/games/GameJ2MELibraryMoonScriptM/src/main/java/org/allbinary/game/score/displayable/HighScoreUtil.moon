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
-- package org.allbinary.game.score.displayable
HighScoreUtil = {}
package.loaded['org.allbinary.game.score.displayable.HighScoreUtil'] = HighScoreUtil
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
Command = java_lazy('javax.microedition.lcdui.Command')
CommandListener = java_lazy('javax.microedition.lcdui.CommandListener')
GameInfo = java_lazy('org.allbinary.game.GameInfo')
HighScore = java_lazy('org.allbinary.game.score.HighScore')
HighScoreNamePersistanceSingleton = java_lazy('org.allbinary.game.score.HighScoreNamePersistanceSingleton')
HighScores = java_lazy('org.allbinary.game.score.HighScores')
HighScoresFactoryInterface = java_lazy('org.allbinary.game.score.HighScoresFactoryInterface')
HighScoresHelperBaseInterface = java_lazy('org.allbinary.game.score.HighScoresHelperBaseInterface')
HighScoresResultsListener = java_lazy('org.allbinary.game.score.HighScoresResultsListener')
MyCanvas = java_lazy('org.allbinary.graphics.displayable.MyCanvas')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
HighScoreUtil.__index = HighScoreUtil
HighScoreUtil.className = 'HighScoreUtil'
HighScoreUtil.javaClassName = 'org.allbinary.game.score.displayable.HighScoreUtil'
HighScoreUtil.java_implements = ' HighScoresResultsListener '
HighScoreUtil.java_interfaces = ->
  return {HighScoresResultsListener}
HighScoreUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.highScoresFactoryInterface == nil
    self.highScoresFactoryInterface = nil
  if self.highScoresArray == nil
    self.highScoresArray = nil
  if self.highScore == nil
    self.highScore = nil
  if self.abeClientInformation == nil
    self.abeClientInformation = nil
  if self.gameInfo == nil
    self.gameInfo = nil
  if self.highScoresHelper == nil
    self.highScoresHelper = nil
  self.firstTime = true
  return
HighScoreUtil._jinit = (self, highScoresFactoryInterface, highScoresHelper, abeClientInformation, gameInfo, cmdListener, name, highScore) ->
  HighScoreUtil._init_fields(self)
  self.highScoresFactoryInterface = highScoresFactoryInterface
  self.highScoresHelper = highScoresHelper
  self.highScoresArray = self.highScoresHelper\getHighScoresArray()
  self.highScore = highScore
  self.abeClientInformation = abeClientInformation
  self.gameInfo = gameInfo
  return self
HighScoreUtil.new = (...) ->
  self = setmetatable({}, HighScoreUtil)
  HighScoreUtil._jinit(self, ...)
  return self
HighScoreUtil.setHighScoresArray = (highScoresArray) =>
  self.highScoresArray = highScoresArray
  self.firstTime = false
  self\saveHighScore()
  return
HighScoreUtil.update = (name) =>
  HighScoreNamePersistanceSingleton.getInstance()\save(self.abeClientInformation, self.gameInfo, name)
  self.highScore\setName(name)
  return
HighScoreUtil.saveHighScore = =>
  self.logUtil\putF(tostring(StringMaker.new()\append(self.commonStrings.START)\append(StringUtil.getInstance()\toString(self.highScore))), self, 'saveHighScore')
  size = (self.highScoresArray.n or (#self.highScoresArray))
  if self.firstTime and rawequal(size, 0)
    self.logUtil\putF('Games canvas did not give us any HighScores', self, 'saveHighScore')
    self.highScoresFactoryInterface\fetchHighScores(self.gameInfo, self)
    return
  highScores = nil
  highScoresAsString = nil
  for index = 0, size - 1
    highScores = self.highScoresArray[index + 1]
    highScores\addHighScore(self.highScore)
    highScoresAsString = tostring(highScores)
    self.logUtil\putF(tostring(StringMaker.new()\append('Added/Adding Score: ')\append(highScoresAsString)), self, 'saveHighScore')
  self.highScoresHelper\setHighScoresArray(self.highScoresArray)
  return
HighScoreUtil.submit = (myCanvas) =>
  commandListener = myCanvas\getCustomCommandListener()
  commandListener\commandAction(HighScoreUtil.SUBMIT_TEXTBOX_COMMAND, myCanvas)
  return
HighScoreUtil.SUBMIT_TEXTBOX_COMMAND = Command.new('Submit', StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1)
return HighScoreUtil

