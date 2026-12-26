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
-- package org.allbinary.canvas
BaseGameStatistics = {}
package.loaded['org.allbinary.canvas.BaseGameStatistics'] = BaseGameStatistics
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
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
PrimitiveLongSingleton = java_lazy('org.allbinary.logic.math.PrimitiveLongSingleton')
ScaleFactorFactory = java_lazy('org.allbinary.logic.math.ScaleFactorFactory')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
GameTickTimeDelayHelper = java_lazy('org.allbinary.time.GameTickTimeDelayHelper')
GameTickTimeDelayHelperFactory = java_lazy('org.allbinary.time.GameTickTimeDelayHelperFactory')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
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
BaseGameStatistics.__index = BaseGameStatistics
BaseGameStatistics.className = 'BaseGameStatistics'
BaseGameStatistics.javaClassName = 'org.allbinary.canvas.BaseGameStatistics'
BaseGameStatistics._init_fields = =>
  self.timeDelayHelper_pBaseGameStatistics = TimeDelayHelper.new(require('java.lang.Integer').MAX_VALUE)
  self.updateDelayHelper_pBaseGameStatistics = TimeDelayHelper.new(2000)
  if self.totalRefreshes_pBaseGameStatistics == nil
    self.totalRefreshes_pBaseGameStatistics = 0
  if self.totalFrames_pBaseGameStatistics == nil
    self.totalFrames_pBaseGameStatistics = 0
  self.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
  self.DEFAULT_SCALE_FACTOR_pBaseGameStatistics = ScaleFactorFactory.getInstance().DEFAULT_SCALE_FACTOR
  self.NOT = 'Not enough Time to Calculate'
  self.EMPTY_STRING_pBaseGameStatistics = StringUtil.getInstance().EMPTY_STRING
  self.STRING_ARRAY_pBaseGameStatistics = {' Total Time: ', self.EMPTY_STRING_pBaseGameStatistics, ' Total Frames: ', self.EMPTY_STRING_pBaseGameStatistics, ' Frames/10 Sec: ', self.EMPTY_STRING_pBaseGameStatistics, ' Total Paints: ', self.EMPTY_STRING_pBaseGameStatistics, ' Paints/10 Sec: ', self.EMPTY_STRING_pBaseGameStatistics}
  self.SPACE_CHAR_pBaseGameStatistics = ' '
  self.PLUS_CHAR_pBaseGameStatistics = '+'
  self.X_CHAR_pBaseGameStatistics = 'X'
  self.CHAR_ARRAY_pBaseGameStatistics = {{'F', 'r', 'a', 'm', 'e', 's', '/', '1', '0', ' ', 'S', 'e', 'c', ':'}, {'X', 'X'}, {'P', 'a', 'i', 'n', 't', 's', '/', '1', '0', ' ', 'S', 'e', 'c', ':'}, {'X', 'X'}}
  self.primitiveLongSingleton_pBaseGameStatistics = PrimitiveLongSingleton.getInstance()
  return
BaseGameStatistics._jinit = (self) ->
  BaseGameStatistics._init_fields(self)
  return self
BaseGameStatistics.new = (...) ->
  self = setmetatable({}, BaseGameStatistics)
  BaseGameStatistics._jinit(self, ...)
  return self
BaseGameStatistics.init = =>
  self.timeDelayHelper_pBaseGameStatistics\setStartTimeTNT()
  self.totalRefreshes_pBaseGameStatistics = 0
  self.totalFrames_pBaseGameStatistics = 0
  return
BaseGameStatistics.add = (string_) =>
  return
BaseGameStatistics.process = =>
  return
BaseGameStatistics.nextFrame = =>
  self.totalFrames_pBaseGameStatistics = self.totalFrames_pBaseGameStatistics + (1)
  return
BaseGameStatistics.nextRefresh = =>
  self.totalRefreshes_pBaseGameStatistics = self.totalRefreshes_pBaseGameStatistics + (1)
  return
BaseGameStatistics.getRefreshRate = =>
  elapsed = self.timeDelayHelper_pBaseGameStatistics\getElapsed(self.gameTickTimeDelayHelper.startTime)
  if elapsed > 1
    time = ((((java_ldiv(self.totalRefreshes_pBaseGameStatistics, (java_lsar(elapsed, self.DEFAULT_SCALE_FACTOR_pBaseGameStatistics))))) + 0x8000 & 0xFFFF) - 0x8000)
    return time
  else
    return 0
  return
BaseGameStatistics.getTimeDelayHelper = =>
  return self.timeDelayHelper_pBaseGameStatistics
BaseGameStatistics.to2DCharArray = =>
  totalTime = self.timeDelayHelper_pBaseGameStatistics\getElapsed(self.gameTickTimeDelayHelper.startTime)
  totalTime = (java_lsar(totalTime, self.DEFAULT_SCALE_FACTOR_pBaseGameStatistics))
  if totalTime > 0 and self.updateDelayHelper_pBaseGameStatistics\isTime(self.gameTickTimeDelayHelper.startTime)
    framesPerSec = ((((java_ldiv(self.totalFrames_pBaseGameStatistics, totalTime))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    if framesPerSec < 10
      self.CHAR_ARRAY_pBaseGameStatistics[2][1] = self.SPACE_CHAR_pBaseGameStatistics
      self.CHAR_ARRAY_pBaseGameStatistics[2][2] = self.primitiveLongSingleton_pBaseGameStatistics.NUMBER_CHAR_ARRAY[framesPerSec + 1]
    elseif framesPerSec < 100
      tens = java_idiv(framesPerSec, 10)
      removeTens = (((tens * 10) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      self.CHAR_ARRAY_pBaseGameStatistics[2][1] = self.primitiveLongSingleton_pBaseGameStatistics.NUMBER_CHAR_ARRAY[tens + 1]
      self.CHAR_ARRAY_pBaseGameStatistics[2][2] = self.primitiveLongSingleton_pBaseGameStatistics.NUMBER_CHAR_ARRAY[framesPerSec - removeTens + 1]
    else
      self.CHAR_ARRAY_pBaseGameStatistics[2][1] = self.PLUS_CHAR_pBaseGameStatistics
      self.CHAR_ARRAY_pBaseGameStatistics[2][2] = self.PLUS_CHAR_pBaseGameStatistics
    refreshesPerSec = ((((java_ldiv(self.totalRefreshes_pBaseGameStatistics, totalTime))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    if refreshesPerSec < 10
      self.CHAR_ARRAY_pBaseGameStatistics[4][1] = self.X_CHAR_pBaseGameStatistics
      self.CHAR_ARRAY_pBaseGameStatistics[4][2] = self.primitiveLongSingleton_pBaseGameStatistics.NUMBER_CHAR_ARRAY[refreshesPerSec + 1]
    elseif refreshesPerSec < 100
      tens = java_idiv(refreshesPerSec, 10)
      removeTens = (((tens * 10) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      self.CHAR_ARRAY_pBaseGameStatistics[4][1] = self.primitiveLongSingleton_pBaseGameStatistics.NUMBER_CHAR_ARRAY[java_idiv(refreshesPerSec, 10) + 1]
      self.CHAR_ARRAY_pBaseGameStatistics[4][2] = self.primitiveLongSingleton_pBaseGameStatistics.NUMBER_CHAR_ARRAY[refreshesPerSec - removeTens + 1]
    else
      self.CHAR_ARRAY_pBaseGameStatistics[4][1] = self.PLUS_CHAR_pBaseGameStatistics
      self.CHAR_ARRAY_pBaseGameStatistics[4][2] = self.PLUS_CHAR_pBaseGameStatistics
  return self.CHAR_ARRAY_pBaseGameStatistics
BaseGameStatistics.toStringArray = =>
  totalTime = self.timeDelayHelper_pBaseGameStatistics\getElapsed(self.gameTickTimeDelayHelper.startTime)
  totalTime = (java_ldiv(totalTime, 10000))
  if totalTime > 0
    self.STRING_ARRAY_pBaseGameStatistics[2] = require('java.lang.Long').toString(totalTime)
    self.STRING_ARRAY_pBaseGameStatistics[4] = require('java.lang.Long').toString(self.totalFrames_pBaseGameStatistics)
    self.STRING_ARRAY_pBaseGameStatistics[6] = require('java.lang.Long').toString(java_ldiv(self.totalFrames_pBaseGameStatistics, totalTime))
    self.STRING_ARRAY_pBaseGameStatistics[8] = require('java.lang.Long').toString(self.totalRefreshes_pBaseGameStatistics)
    self.STRING_ARRAY_pBaseGameStatistics[10] = require('java.lang.Long').toString(java_ldiv(self.totalRefreshes_pBaseGameStatistics, totalTime))
  else
    string_ = self.EMPTY_STRING_pBaseGameStatistics
    self.STRING_ARRAY_pBaseGameStatistics[2] = string_
    self.STRING_ARRAY_pBaseGameStatistics[4] = string_
    self.STRING_ARRAY_pBaseGameStatistics[6] = string_
    self.STRING_ARRAY_pBaseGameStatistics[8] = string_
    self.STRING_ARRAY_pBaseGameStatistics[10] = string_
  return self.STRING_ARRAY_pBaseGameStatistics
BaseGameStatistics.toStringAt = (totalTime) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.STRING_ARRAY_pBaseGameStatistics[1])
  stringBuffer\appendlong(totalTime)
  stringBuffer\append(self.STRING_ARRAY_pBaseGameStatistics[3])
  stringBuffer\appendlong(self.totalFrames_pBaseGameStatistics)
  stringBuffer\append(self.STRING_ARRAY_pBaseGameStatistics[5])
  stringBuffer\appendlong(java_ldiv(self.totalFrames_pBaseGameStatistics, totalTime))
  if self.totalRefreshes_pBaseGameStatistics > 0
    stringBuffer\append(self.STRING_ARRAY_pBaseGameStatistics[7])
    stringBuffer\appendlong(self.totalRefreshes_pBaseGameStatistics)
    stringBuffer\append(self.STRING_ARRAY_pBaseGameStatistics[9])
    stringBuffer\appendlong(java_ldiv(self.totalRefreshes_pBaseGameStatistics, totalTime))
    stringBuffer\append(CommonSeps.getInstance().NEW_LINE)
  return require('allbinary_java').to_string(stringBuffer)
BaseGameStatistics.toString = =>
  totalTime = self.timeDelayHelper_pBaseGameStatistics\getElapsed(self.gameTickTimeDelayHelper.startTime)
  totalTime = (java_ldiv(totalTime, 1000))
  if totalTime > 0
    return self\toStringAt(totalTime)
  else
    return self.NOT
  return
BaseGameStatistics.__tostring = (self) ->
  return self\toString()
return BaseGameStatistics

