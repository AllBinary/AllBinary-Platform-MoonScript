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
PrimitiveLongSingleton = java_lazy('org.allbinary.logic.math.PrimitiveLongSingleton')
ScaleFactorFactory = java_lazy('org.allbinary.logic.math.ScaleFactorFactory')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
GameTickTimeDelayHelper = java_lazy('org.allbinary.time.GameTickTimeDelayHelper')
GameTickTimeDelayHelperFactory = java_lazy('org.allbinary.time.GameTickTimeDelayHelperFactory')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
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
BaseGameStatistics.__index = BaseGameStatistics
BaseGameStatistics.className = 'BaseGameStatistics'
BaseGameStatistics.javaClassName = 'org.allbinary.canvas.BaseGameStatistics'
BaseGameStatistics._init_fields = =>
  self.timeDelayHelper = TimeDelayHelper.new(require('java.lang.Integer').MAX_VALUE)
  self.updateDelayHelper = TimeDelayHelper.new(2000)
  if self.totalRefreshes == nil
    self.totalRefreshes = 0
  if self.totalFrames == nil
    self.totalFrames = 0
  self.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
  self.DEFAULT_SCALE_FACTOR = ScaleFactorFactory.getInstance().DEFAULT_SCALE_FACTOR
  self.NOT = 'Not enough Time to Calculate'
  self.EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING
  self.STRING_ARRAY = {' Total Time: ', self.EMPTY_STRING, ' Total Frames: ', self.EMPTY_STRING, ' Frames/10 Sec: ', self.EMPTY_STRING, ' Total Paints: ', self.EMPTY_STRING, ' Paints/10 Sec: ', self.EMPTY_STRING}
  self.SPACE_CHAR = ' '
  self.PLUS_CHAR = '+'
  self.X_CHAR = 'X'
  self.CHAR_ARRAY = {{'F', 'r', 'a', 'm', 'e', 's', '/', '1', '0', ' ', 'S', 'e', 'c', ':'}, {'X', 'X'}, {'P', 'a', 'i', 'n', 't', 's', '/', '1', '0', ' ', 'S', 'e', 'c', ':'}, {'X', 'X'}}
  self.primitiveLongSingleton = PrimitiveLongSingleton.getInstance()
  return
BaseGameStatistics._jinit = (self) ->
  BaseGameStatistics._init_fields(self)
  return self
BaseGameStatistics.new = (...) ->
  self = setmetatable({}, BaseGameStatistics)
  BaseGameStatistics._jinit(self, ...)
  return self
BaseGameStatistics.init = =>
  self.timeDelayHelper\setStartTimeTNT()
  self.totalRefreshes = 0
  self.totalFrames = 0
  return
BaseGameStatistics.add = (string_) =>
  return
BaseGameStatistics.process = =>
  return
BaseGameStatistics.nextFrame = =>
  self.totalFrames = self.totalFrames + 1
  return
BaseGameStatistics.nextRefresh = =>
  self.totalRefreshes = self.totalRefreshes + 1
  return
BaseGameStatistics.getRefreshRate = =>
  elapsed = self.timeDelayHelper\getElapsed(self.gameTickTimeDelayHelper.startTime)
  if elapsed > 1
    time = (java_idiv(self.totalRefreshes, (((elapsed) // (1 << (self.DEFAULT_SCALE_FACTOR))))))
    return time
  else
    return 0
  return
BaseGameStatistics.getTimeDelayHelper = =>
  return self.timeDelayHelper
BaseGameStatistics.to2DCharArray = =>
  totalTime = self.timeDelayHelper\getElapsed(self.gameTickTimeDelayHelper.startTime)
  totalTime = (((totalTime) // (1 << (self.DEFAULT_SCALE_FACTOR))))
  if totalTime > 0 and self.updateDelayHelper\isTime(self.gameTickTimeDelayHelper.startTime)
    framesPerSec = (java_idiv(self.totalFrames, totalTime))
    if framesPerSec < 10
      self.CHAR_ARRAY[2][1] = self.SPACE_CHAR
      self.CHAR_ARRAY[2][2] = self.primitiveLongSingleton.NUMBER_CHAR_ARRAY[framesPerSec + 1]
    elseif framesPerSec < 100
      tens = java_idiv(framesPerSec, 10)
      removeTens = tens * 10
      self.CHAR_ARRAY[2][1] = self.primitiveLongSingleton.NUMBER_CHAR_ARRAY[tens + 1]
      self.CHAR_ARRAY[2][2] = self.primitiveLongSingleton.NUMBER_CHAR_ARRAY[framesPerSec - removeTens + 1]
    else
      self.CHAR_ARRAY[2][1] = self.PLUS_CHAR
      self.CHAR_ARRAY[2][2] = self.PLUS_CHAR
    refreshesPerSec = (java_idiv(self.totalRefreshes, totalTime))
    if refreshesPerSec < 10
      self.CHAR_ARRAY[4][1] = self.X_CHAR
      self.CHAR_ARRAY[4][2] = self.primitiveLongSingleton.NUMBER_CHAR_ARRAY[refreshesPerSec + 1]
    elseif refreshesPerSec < 100
      tens = java_idiv(refreshesPerSec, 10)
      removeTens = tens * 10
      self.CHAR_ARRAY[4][1] = self.primitiveLongSingleton.NUMBER_CHAR_ARRAY[java_idiv(refreshesPerSec, 10) + 1]
      self.CHAR_ARRAY[4][2] = self.primitiveLongSingleton.NUMBER_CHAR_ARRAY[refreshesPerSec - removeTens + 1]
    else
      self.CHAR_ARRAY[4][1] = self.PLUS_CHAR
      self.CHAR_ARRAY[4][2] = self.PLUS_CHAR
  return self.CHAR_ARRAY
BaseGameStatistics.toStringArray = =>
  totalTime = self.timeDelayHelper\getElapsed(self.gameTickTimeDelayHelper.startTime)
  totalTime = (java_idiv(totalTime, 10000))
  if totalTime > 0
    self.STRING_ARRAY[2] = tostring(totalTime)
    self.STRING_ARRAY[4] = tostring(self.totalFrames)
    self.STRING_ARRAY[6] = tostring(java_idiv(self.totalFrames, totalTime))
    self.STRING_ARRAY[8] = tostring(self.totalRefreshes)
    self.STRING_ARRAY[10] = tostring(java_idiv(self.totalRefreshes, totalTime))
  else
    string_ = self.EMPTY_STRING
    self.STRING_ARRAY[2] = string_
    self.STRING_ARRAY[4] = string_
    self.STRING_ARRAY[6] = string_
    self.STRING_ARRAY[8] = string_
    self.STRING_ARRAY[10] = string_
  return self.STRING_ARRAY
BaseGameStatistics.toStringAt = (totalTime) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.STRING_ARRAY[1])
  stringBuffer\appendlong(totalTime)
  stringBuffer\append(self.STRING_ARRAY[3])
  stringBuffer\appendlong(self.totalFrames)
  stringBuffer\append(self.STRING_ARRAY[5])
  stringBuffer\appendlong(java_idiv(self.totalFrames, totalTime))
  if self.totalRefreshes > 0
    stringBuffer\append(self.STRING_ARRAY[7])
    stringBuffer\appendlong(self.totalRefreshes)
    stringBuffer\append(self.STRING_ARRAY[9])
    stringBuffer\appendlong(java_idiv(self.totalRefreshes, totalTime))
    stringBuffer\append(CommonSeps.getInstance().NEW_LINE)
  return tostring(stringBuffer)
BaseGameStatistics.toString = =>
  totalTime = self.timeDelayHelper\getElapsed(self.gameTickTimeDelayHelper.startTime)
  totalTime = (java_idiv(totalTime, 1000))
  if totalTime > 0
    return self\toStringAt(totalTime)
  else
    return self.NOT
  return
BaseGameStatistics.__tostring = (self) ->
  return self\toString()
return BaseGameStatistics

