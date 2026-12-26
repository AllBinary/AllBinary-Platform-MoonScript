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
PrimitiveLongSingleton = java_lazy('org.allbinary.logic.math.PrimitiveLongSingleton')
PrimitiveLongUtil = java_lazy('org.allbinary.logic.math.PrimitiveLongUtil')
GameTickTimeDelayHelper = java_lazy('org.allbinary.time.GameTickTimeDelayHelper')
GameTickTimeDelayHelperFactory = java_lazy('org.allbinary.time.GameTickTimeDelayHelperFactory')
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
HudTimer.__index = HudTimer
HudTimer.className = 'HudTimer'
HudTimer.javaClassName = 'org.allbinary.game.ag.layer.hud.basic.time.HudTimer'
HudTimer._init_fields = =>
  self.startTime_pHudTimer = -(1)
  if self.hundredthTime_pHudTimer == nil
    self.hundredthTime_pHudTimer = 0
  if self.maxTime_pHudTimer == nil
    self.maxTime_pHudTimer = 0
  if self.modifier_pHudTimer == nil
    self.modifier_pHudTimer = 0
  self.hundrethsString_pHudTimer = PrimitiveLongSingleton.getInstance().ZERO
  self.totalDigits_pHudTimer = 1
  if self.primitiveLongUtil_pHudTimer == nil
    self.primitiveLongUtil_pHudTimer = nil
  self.MAX_pHudTimer = {'L', 'O', 'L'}
  self.gameTickTimeDelayHelper_pHudTimer = GameTickTimeDelayHelperFactory.getInstance()
  return
HudTimer._jinit = (self, maxTime) ->
  HudTimer._init_fields(self)
  self.primitiveLongUtil_pHudTimer = PrimitiveLongUtil.createPowerOfTen(maxTime)
  self.maxTime_pHudTimer = maxTime
  return self
HudTimer.new = (...) ->
  self = setmetatable({}, HudTimer)
  HudTimer._jinit(self, ...)
  return self
HudTimer.start = =>
  self.hundredthTime_pHudTimer = 0
  self.startTime_pHudTimer = self.gameTickTimeDelayHelper_pHudTimer.startTime
  return
HudTimer.get = =>
  return self.hundredthTime_pHudTimer
HudTimer.update = =>
  lastLowerTime = self.hundredthTime_pHudTimer
  currentTime = ((self.modifier_pHudTimer + self.gameTickTimeDelayHelper_pHudTimer.startTime) - self.startTime_pHudTimer)
  if currentTime < 0
    currentTime = 0
  self.hundredthTime_pHudTimer = java_ldiv(currentTime, 100)
  if self.hundredthTime_pHudTimer >= self.maxTime_pHudTimer
    if self.startTime_pHudTimer > 0
      self.hundrethsString_pHudTimer = self.MAX_pHudTimer
  elseif not rawequal(lastLowerTime, self.hundredthTime_pHudTimer)
    self.hundrethsString_pHudTimer = self.primitiveLongUtil_pHudTimer\getCharArray((((self.hundredthTime_pHudTimer) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
    self.totalDigits_pHudTimer = self.primitiveLongUtil_pHudTimer\getCurrentTotalDigits()
  return
HudTimer.reduce = (value) =>
  self.modifier_pHudTimer = self.modifier_pHudTimer - (value)
  return
HudTimer.add = (value) =>
  self.modifier_pHudTimer = self.modifier_pHudTimer + (value)
  return
HudTimer.getTimeChars = =>
  return self.hundrethsString_pHudTimer
HudTimer.getCurrentTotalDigits = =>
  return self.totalDigits_pHudTimer
return HudTimer

