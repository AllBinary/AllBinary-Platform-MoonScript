-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2025 AllBinary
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
-- package org.allbinary.business.advertisement
GameAdStateBase = {}
package.loaded['org.allbinary.business.advertisement.GameAdStateBase'] = GameAdStateBase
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
GameType = java_lazy('org.allbinary.game.GameType')
GameState = java_lazy('org.allbinary.game.state.GameState')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
EventStrings = java_lazy('org.allbinary.logic.util.event.EventStrings')
AdConfiguration = java_lazy('org.allbinary.business.advertisement.AdConfiguration')
Advertisements = java_lazy('org.allbinary.business.advertisement.Advertisements')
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
GameAdStateBase.__index = GameAdStateBase
GameAdStateBase.className = 'GameAdStateBase'
GameAdStateBase.javaClassName = 'org.allbinary.business.advertisement.GameAdStateBase'
GameAdStateBase._init_fields = =>
  if self.adConfigurationP == nil
    self.adConfigurationP = nil
  self.advertisementsP = Advertisements.new()
  if self.okayToShowAdsP == nil
    self.okayToShowAdsP = false
  return
GameAdStateBase._jinit = (self, adConfiguration) ->
  GameAdStateBase._init_fields(self)
  self.adConfigurationP = adConfiguration
  return self
GameAdStateBase.new = (...) ->
  self = setmetatable({}, GameAdStateBase)
  GameAdStateBase._jinit(self, ...)
  return self
GameAdStateBase.initViewArray = (viewArray) =>
  return
GameAdStateBase.onStart = (anyType) =>
  self\init()
  return
GameAdStateBase.init = =>
  return
GameAdStateBase.isShowingAtLocation = (location) =>
  return false
GameAdStateBase.isShowingAt = =>
  return false
GameAdStateBase.show = =>
  return
GameAdStateBase.hide = =>
  return
GameAdStateBase.onEvent = (eventObject) =>
  ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
  return
GameAdStateBase.processAdState = (gameState, gameType) =>
  return
GameAdStateBase.processPageAdState = =>
  return
GameAdStateBase.playingAdState = =>
  return
GameAdStateBase.playingAdStateWH = (width, height) =>
  return
GameAdStateBase.notPlayingAdState = =>
  return
GameAdStateBase.setGameIsReady = (gameIsReady) =>
  return
GameAdStateBase.isGameIsReady = =>
  return false
GameAdStateBase.getAdvertisements = =>
  return self.advertisementsP
GameAdStateBase.getAdConfiguration = =>
  return self.adConfigurationP
GameAdStateBase.isOkayToShowPageAd = =>
  return false
GameAdStateBase.setOkayToShowAds = (okayToShowAds) =>
  self.okayToShowAdsP = okayToShowAds
  return
GameAdStateBase.isOkayToShowAds = =>
  return self.okayToShowAdsP
GameAdStateBase.isEnabled = =>
  return false
return GameAdStateBase

