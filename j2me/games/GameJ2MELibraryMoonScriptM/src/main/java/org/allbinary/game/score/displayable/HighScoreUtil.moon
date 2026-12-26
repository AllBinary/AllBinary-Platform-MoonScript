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
HighScoreUtil.__index = HighScoreUtil
HighScoreUtil.className = 'HighScoreUtil'
HighScoreUtil.javaClassName = 'org.allbinary.game.score.displayable.HighScoreUtil'
HighScoreUtil.java_implements = ' HighScoresResultsListener '
HighScoreUtil.java_interfaces = ->
  return {HighScoresResultsListener}
HighScoreUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pHighScoreUtil = CommonStrings.getInstance()
  if self.highScoresFactoryInterface_pHighScoreUtil == nil
    self.highScoresFactoryInterface_pHighScoreUtil = nil
  if self.highScoresArray_pHighScoreUtil == nil
    self.highScoresArray_pHighScoreUtil = nil
  if self.highScore_pHighScoreUtil == nil
    self.highScore_pHighScoreUtil = nil
  if self.abeClientInformation_pHighScoreUtil == nil
    self.abeClientInformation_pHighScoreUtil = nil
  if self.gameInfo_pHighScoreUtil == nil
    self.gameInfo_pHighScoreUtil = nil
  if self.highScoresHelper_pHighScoreUtil == nil
    self.highScoresHelper_pHighScoreUtil = nil
  self.firstTime_pHighScoreUtil = true
  return
HighScoreUtil._jinit = (self, highScoresFactoryInterface, highScoresHelper, abeClientInformation, gameInfo, cmdListener, name, highScore) ->
  HighScoreUtil._init_fields(self)
  self.highScoresFactoryInterface_pHighScoreUtil = highScoresFactoryInterface
  self.highScoresHelper_pHighScoreUtil = highScoresHelper
  self.highScoresArray_pHighScoreUtil = self.highScoresHelper_pHighScoreUtil\getHighScoresArray()
  self.highScore_pHighScoreUtil = highScore
  self.abeClientInformation_pHighScoreUtil = abeClientInformation
  self.gameInfo_pHighScoreUtil = gameInfo
  return self
HighScoreUtil.new = (...) ->
  self = setmetatable({}, HighScoreUtil)
  HighScoreUtil._jinit(self, ...)
  return self
HighScoreUtil.setHighScoresArray = (highScoresArray) =>
  self.highScoresArray_pHighScoreUtil = highScoresArray
  self.firstTime_pHighScoreUtil = false
  self\saveHighScore()
  return
HighScoreUtil.update = (name) =>
  HighScoreNamePersistanceSingleton.getInstance()\save(self.abeClientInformation_pHighScoreUtil, self.gameInfo_pHighScoreUtil, name)
  self.highScore_pHighScoreUtil\setName(name)
  return
HighScoreUtil.saveHighScore = =>
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(self.commonStrings_pHighScoreUtil.START)\append(StringUtil.getInstance()\toString(self.highScore_pHighScoreUtil))), self, 'saveHighScore')
  size = (self.highScoresArray_pHighScoreUtil.n or (#self.highScoresArray_pHighScoreUtil))
  if self.firstTime_pHighScoreUtil and rawequal(size, 0)
    self.logUtil\putF('Games canvas did not give us any HighScores', self, 'saveHighScore')
    self.highScoresFactoryInterface_pHighScoreUtil\fetchHighScores(self.gameInfo_pHighScoreUtil, self)
    return
  highScores = nil
  highScoresAsString = nil
  for index = 0, size - 1
    highScores = self.highScoresArray_pHighScoreUtil[index + 1]
    highScores\addHighScore(self.highScore_pHighScoreUtil)
    highScoresAsString = require('allbinary_java').to_string(highScores)
    self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('Added/Adding Score: ')\append(highScoresAsString)), self, 'saveHighScore')
  self.highScoresHelper_pHighScoreUtil\setHighScoresArray(self.highScoresArray_pHighScoreUtil)
  return
HighScoreUtil.submit = (myCanvas) =>
  commandListener = myCanvas\getCustomCommandListener()
  commandListener\commandAction(HighScoreUtil.SUBMIT_TEXTBOX_COMMAND, myCanvas)
  return
HighScoreUtil.SUBMIT_TEXTBOX_COMMAND = Command.new('Submit', StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1)
return HighScoreUtil

