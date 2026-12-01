-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2022 AllBinary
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
-- package org.allbinary.game.score
HighScoresHelperBase = {}
package.loaded['org.allbinary.game.score.HighScoresHelperBase'] = HighScoresHelperBase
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
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
HighScoresHelperBaseInterface = require('org.allbinary.game.score.HighScoresHelperBaseInterface')
HighScores = java_lazy('org.allbinary.game.score.HighScores')
LastFetchHighScoresFactory = java_lazy('org.allbinary.game.score.LastFetchHighScoresFactory')
NullHighScoresSingletonFactory = java_lazy('org.allbinary.game.score.NullHighScoresSingletonFactory')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
HighScoresHelperBase.__index = HighScoresHelperBase
HighScoresHelperBase.className = 'HighScoresHelperBase'
HighScoresHelperBase.javaClassName = 'org.allbinary.game.score.HighScoresHelperBase'
HighScoresHelperBase.java_implements = ' HighScoresHelperBaseInterface '
HighScoresHelperBase.java_interfaces = ->
  return {HighScoresHelperBaseInterface}
HighScoresHelperBase._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.highScoresArrayP = LastFetchHighScoresFactory.getInstance().highScoresArray
  return
HighScoresHelperBase._jinit = (self) ->
  HighScoresHelperBase._init_fields(self)
  return self
HighScoresHelperBase.new = ->
  return HighScoresHelperBase._jinit(setmetatable({}, HighScoresHelperBase))
HighScoresHelperBase.setHighScoresArray = (highScoresArrayP) =>
  if not rawequal(highScoresArrayP, nil)
    commonStrings = CommonStrings.getInstance()
    self.logUtil\putF(tostring(StringMaker.new()\append(commonStrings.START)\appendint((highScoresArrayP.n or (#highScoresArrayP)))), self, 'setHighScoresArray')
  else
    commonStrings = CommonStrings.getInstance()
    self.logUtil\putF(commonStrings.START, self, 'setHighScoresArray')
  self.highScoresArrayP = highScoresArrayP
  return
HighScoresHelperBase.getNextHighScores = =>
  return NullHighScoresSingletonFactory.getInstance()
HighScoresHelperBase.isAnyHighScores = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
HighScoresHelperBase.setSelectedHighScores = (selectedHighScores) =>
  return
HighScoresHelperBase.getSelectedHighScores = =>
  return NullHighScoresSingletonFactory.getInstance()
HighScoresHelperBase.getHighScoresArray = =>
  return self.highScoresArrayP
HighScoresHelperBase.selectHighScores = =>
  return
return HighScoresHelperBase

