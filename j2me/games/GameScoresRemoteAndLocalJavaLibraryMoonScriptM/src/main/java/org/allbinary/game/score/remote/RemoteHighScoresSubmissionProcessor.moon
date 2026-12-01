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
-- package org.allbinary.game.score.remote
RemoteHighScoresSubmissionProcessor = {}
package.loaded['org.allbinary.game.score.remote.RemoteHighScoresSubmissionProcessor'] = RemoteHighScoresSubmissionProcessor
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
GameInfoData = java_lazy('org.allbinary.game.GameInfoData')
GameConfigurationCentral = java_lazy('org.allbinary.game.configuration.GameConfigurationCentral')
HighScore = java_lazy('org.allbinary.game.score.HighScore')
DisplayInfoSingleton = java_lazy('org.allbinary.graphics.displayable.DisplayInfoSingleton')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
XmlRpcAbeClient = java_lazy('org.allbinary.logic.communication.xmlrpc.XmlRpcAbeClient')
BooleanFactory = java_lazy('org.allbinary.logic.java.bool.BooleanFactory')
NoCrypt = java_lazy('org.allbinary.logic.system.security.crypt.jcehelper.NoCrypt')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
HashtableUtil = java_lazy('org.allbinary.util.HashtableUtil')
RemoteHighScoresSubmissionProcessorInterface = require('org.allbinary.game.score.remote.RemoteHighScoresSubmissionProcessorInterface')
RemoteHighScores = java_lazy('org.allbinary.game.score.remote.RemoteHighScores')
RemoteHighScoresData = java_lazy('org.allbinary.game.score.remote.RemoteHighScoresData')
XmlRpcRemoteHighScoresClient = java_lazy('org.allbinary.game.score.remote.XmlRpcRemoteHighScoresClient')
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
RemoteHighScoresSubmissionProcessor.__index = RemoteHighScoresSubmissionProcessor
RemoteHighScoresSubmissionProcessor.className = 'RemoteHighScoresSubmissionProcessor'
RemoteHighScoresSubmissionProcessor.javaClassName = 'org.allbinary.game.score.remote.RemoteHighScoresSubmissionProcessor'
RemoteHighScoresSubmissionProcessor.java_implements = ' RemoteHighScoresSubmissionProcessorInterface '
RemoteHighScoresSubmissionProcessor.java_interfaces = ->
  return {RemoteHighScoresSubmissionProcessorInterface}
RemoteHighScoresSubmissionProcessor._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.noCrypt = NoCrypt.new()
  return
RemoteHighScoresSubmissionProcessor._jinit = (self) ->
  RemoteHighScoresSubmissionProcessor._init_fields(self)
  return self
RemoteHighScoresSubmissionProcessor.new = (...) ->
  self = setmetatable({}, RemoteHighScoresSubmissionProcessor)
  RemoteHighScoresSubmissionProcessor._jinit(self, ...)
  return self
RemoteHighScoresSubmissionProcessor.process = (remoteHighScores, abeClientInformation, highScore) =>
  jm_fn_3 = ->
    self.logUtil\putF('Begin Remote HighScores Submission', self, self.commonStrings.PROCESS)
    gameInfoData = GameInfoData.getInstance()
    hashtable = abeClientInformation\toHashtable()
    HashtableUtil.getInstance()\putAll(highScore\getGameInfo()\toHashtable(), hashtable)
    hashtable\put(RemoteHighScoresData.getInstance().CUSTOMER_USER_NAME, 'None')
    hashtable\put(RemoteHighScoresData.getInstance().DISPLAY_NAME, highScore\getName())
    hashtable\put(gameInfoData.SOFTWARE_INFORMATION, tostring(remoteHighScores\getSoftwareInformation()))
    hashtable\put(remoteHighScores.ASCENDING, tostring(remoteHighScores\getAscending()))
    displayInfoSingleton = DisplayInfoSingleton.getInstance()
    hashtable\put(displayInfoSingleton.ORIENTATION, BooleanFactory.getInstance()\toStringb(displayInfoSingleton\isPortrait()))
    hashtable\put(RemoteHighScoresData.getInstance().GAME_CONFIGURATION, tostring(GameConfigurationCentral.getInstance()))
    hashtable\put(RemoteHighScoresData.getInstance().SCORE, tostring(highScore\getScore()))
    if XmlRpcAbeClient.isOnline
      resultHashtable = XmlRpcRemoteHighScoresClient.new(abeClientInformation, 'highscoresubmissionservicessl.php', 'HighScoreSubmissionService.process')\get(hashtable, self.noCrypt)
      remoteHighScores\update(resultHashtable)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
  return
return RemoteHighScoresSubmissionProcessor

