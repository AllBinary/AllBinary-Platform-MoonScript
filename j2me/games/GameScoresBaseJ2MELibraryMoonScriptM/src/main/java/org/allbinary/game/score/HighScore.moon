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
-- package org.allbinary.game.score
HighScore = {}
package.loaded['org.allbinary.game.score.HighScore'] = HighScore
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
ByteArrayOutputStream = java_lazy('java.io.ByteArrayOutputStream')
DataOutputStream = java_lazy('java.io.DataOutputStream')
GameInfo = java_lazy('org.allbinary.game.GameInfo')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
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
HighScore.__index = HighScore
HighScore.className = 'HighScore'
HighScore.javaClassName = 'org.allbinary.game.score.HighScore'
HighScore._init_fields = =>
  if self.id == nil
    self.id = 0
  if self.name_f == nil
    self.name_f = nil
  if self.gameInfo == nil
    self.gameInfo = nil
  if self.score == nil
    self.score = 0
  if self.scoreString == nil
    self.scoreString = nil
  return
HighScore._jinit = (self, id, name, gameInfo, score) ->
  HighScore._init_fields(self)
  self.id = id
  self.name_f = name
  self.gameInfo = gameInfo
  self.score = score
  self.scoreString = tostring(self.score)
  return self
HighScore.new = (...) ->
  self = setmetatable({}, HighScore)
  HighScore._jinit(self, ...)
  return self
HighScore.getId = =>
  return self.id
HighScore.getName = =>
  return self.name_f
HighScore.getScore = =>
  return self.score
HighScore.getAsBytes = =>
  byteArrayOutputStream = require('java.io.ByteArrayOutputStream').new()
  outputStream = DataOutputStream.new(byteArrayOutputStream)
  outputStream\writeUTF(self\getName())
  outputStream\writeLong(self\getScore())
  return byteArrayOutputStream\toByteArray()
HighScore.getGameInfo = =>
  return self.gameInfo
HighScore.getScoreString = =>
  return self.scoreString
HighScore.setName = (name) =>
  self.name_f = name
  return
HighScore.toString = =>
  commonSeps = CommonSeps.getInstance()
  return tostring(StringMaker.new()\append(self.name_f)\append(commonSeps.COLON)\appendlong(self.score)\append(commonSeps.FORWARD_SLASH)\append(self.scoreString))
HighScore.__tostring = (self) ->
  return self\toString()
return HighScore

