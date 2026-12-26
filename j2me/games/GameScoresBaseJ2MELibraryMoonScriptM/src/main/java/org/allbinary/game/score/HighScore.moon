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
ByteArrayOutputStream = java_lazy('java.io.ByteArrayOutputStream')
DataOutputStream = java_lazy('java.io.DataOutputStream')
GameInfo = java_lazy('org.allbinary.game.GameInfo')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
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
HighScore.__index = HighScore
HighScore.className = 'HighScore'
HighScore.javaClassName = 'org.allbinary.game.score.HighScore'
HighScore._init_fields = =>
  if self.id_pHighScore == nil
    self.id_pHighScore = 0
  if self.name_f_pHighScore == nil
    self.name_f_pHighScore = nil
  if self.gameInfo_pHighScore == nil
    self.gameInfo_pHighScore = nil
  if self.score_pHighScore == nil
    self.score_pHighScore = 0
  if self.scoreString_pHighScore == nil
    self.scoreString_pHighScore = nil
  return
HighScore._jinit = (self, id, name, gameInfo, score) ->
  HighScore._init_fields(self)
  self.id_pHighScore = id
  self.name_f_pHighScore = name
  self.gameInfo_pHighScore = gameInfo
  self.score_pHighScore = score
  self.scoreString_pHighScore = require('java.lang.Long').toString(self.score_pHighScore)
  return self
HighScore.new = (...) ->
  self = setmetatable({}, HighScore)
  HighScore._jinit(self, ...)
  return self
HighScore.getId = =>
  return self.id_pHighScore
HighScore.getName = =>
  return self.name_f_pHighScore
HighScore.getScore = =>
  return self.score_pHighScore
HighScore.getAsBytes = =>
  byteArrayOutputStream = require('java.io.ByteArrayOutputStream').new()
  outputStream = DataOutputStream.new(byteArrayOutputStream)
  outputStream\writeUTF(self\getName())
  outputStream\writeLong(self\getScore())
  return byteArrayOutputStream\toByteArray()
HighScore.getGameInfo = =>
  return self.gameInfo_pHighScore
HighScore.getScoreString = =>
  return self.scoreString_pHighScore
HighScore.setName = (name) =>
  self.name_f_pHighScore = name
  return
HighScore.toString = =>
  commonSeps = CommonSeps.getInstance()
  return require('allbinary_java').to_string(StringMaker.new()\append(self.name_f_pHighScore)\append(commonSeps.COLON)\appendlong(self.score_pHighScore)\append(commonSeps.FORWARD_SLASH)\append(self.scoreString_pHighScore))
HighScore.__tostring = (self) ->
  return self\toString()
return HighScore

