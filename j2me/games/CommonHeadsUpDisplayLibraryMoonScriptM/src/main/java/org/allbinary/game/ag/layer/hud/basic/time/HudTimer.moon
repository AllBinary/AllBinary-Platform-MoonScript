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
-- package org.allbinary.game.ag.layer.hud.basic.time
HudTimer = {}
package.loaded['org.allbinary.game.ag.layer.hud.basic.time.HudTimer'] = HudTimer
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
PrimitiveLongUtil = java_lazy('org.allbinary.logic.math.PrimitiveLongUtil')
GameTickTimeDelayHelper = java_lazy('org.allbinary.time.GameTickTimeDelayHelper')
GameTickTimeDelayHelperFactory = java_lazy('org.allbinary.time.GameTickTimeDelayHelperFactory')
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
HudTimer.__index = HudTimer
HudTimer.className = 'HudTimer'
HudTimer.javaClassName = 'org.allbinary.game.ag.layer.hud.basic.time.HudTimer'
HudTimer._init_fields = =>
  self.startTime = -1
  if self.hundredthTime == nil
    self.hundredthTime = 0
  if self.maxTime == nil
    self.maxTime = 0
  if self.modifier == nil
    self.modifier = 0
  self.hundrethsString = PrimitiveLongSingleton.getInstance().ZERO
  self.totalDigits = 1
  if self.primitiveLongUtil == nil
    self.primitiveLongUtil = nil
  self.MAX = {'L', 'O', 'L'}
  self.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
  return
HudTimer._jinit = (self, maxTime) ->
  HudTimer._init_fields(self)
  self.primitiveLongUtil = PrimitiveLongUtil.createPowerOfTen(maxTime)
  self.maxTime = maxTime
  return self
HudTimer.new = (...) ->
  self = setmetatable({}, HudTimer)
  HudTimer._jinit(self, ...)
  return self
HudTimer.start = =>
  self.hundredthTime = 0
  self.startTime = self.gameTickTimeDelayHelper.startTime
  return
HudTimer.get = =>
  return self.hundredthTime
HudTimer.update = =>
  lastLowerTime = self.hundredthTime
  currentTime = ((self.modifier + self.gameTickTimeDelayHelper.startTime) - self.startTime)
  if currentTime < 0
    currentTime = 0
  self.hundredthTime = java_idiv(currentTime, 100)
  if self.hundredthTime >= self.maxTime
    if self.startTime > 0
      self.hundrethsString = self.MAX
  elseif not rawequal(lastLowerTime, self.hundredthTime)
    self.hundrethsString = self.primitiveLongUtil\getCharArray(self.hundredthTime)
    self.totalDigits = self.primitiveLongUtil\getCurrentTotalDigits()
  return
HudTimer.reduce = (value) =>
  self.modifier = self.modifier - (value)
  return
HudTimer.add = (value) =>
  self.modifier = self.modifier + (value)
  return
HudTimer.getTimeChars = =>
  return self.hundrethsString
HudTimer.getCurrentTotalDigits = =>
  return self.totalDigits
return HudTimer

