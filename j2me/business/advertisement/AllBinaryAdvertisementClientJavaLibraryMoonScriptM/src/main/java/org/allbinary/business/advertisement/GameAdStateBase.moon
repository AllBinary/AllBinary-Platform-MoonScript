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
GameType = java_lazy('org.allbinary.game.GameType')
GameState = java_lazy('org.allbinary.game.state.GameState')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
EventStrings = java_lazy('org.allbinary.logic.util.event.EventStrings')
AdConfiguration = java_lazy('org.allbinary.business.advertisement.AdConfiguration')
Advertisements = java_lazy('org.allbinary.business.advertisement.Advertisements')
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

