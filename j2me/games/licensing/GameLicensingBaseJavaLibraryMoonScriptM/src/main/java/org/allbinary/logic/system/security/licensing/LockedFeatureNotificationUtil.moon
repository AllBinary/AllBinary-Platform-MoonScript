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
-- package org.allbinary.logic.system.security.licensing
LockedFeatureNotificationUtil = {}
package.loaded['org.allbinary.logic.system.security.licensing.LockedFeatureNotificationUtil'] = LockedFeatureNotificationUtil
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
GameNotificationEvent = java_lazy('org.allbinary.game.layer.hud.event.GameNotificationEvent')
GameNotificationEventHandler = java_lazy('org.allbinary.game.layer.hud.event.GameNotificationEventHandler')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
BooleanFactory = java_lazy('org.allbinary.logic.java.bool.BooleanFactory')
SmallIntegerSingletonFactory = java_lazy('org.allbinary.logic.math.SmallIntegerSingletonFactory')
ErrorSound = java_lazy('org.allbinary.media.audio.ErrorSound')
PrimaryPlayerQueueFactory = java_lazy('org.allbinary.media.audio.PrimaryPlayerQueueFactory')
LicenseStrings = java_lazy('org.allbinary.logic.system.security.licensing.LicenseStrings')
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
LockedFeatureNotificationUtil.__index = LockedFeatureNotificationUtil
LockedFeatureNotificationUtil.className = 'LockedFeatureNotificationUtil'
LockedFeatureNotificationUtil.javaClassName = 'org.allbinary.logic.system.security.licensing.LockedFeatureNotificationUtil'
LockedFeatureNotificationUtil._init_fields = =>
  self.gameNotificationEvent = GameNotificationEvent.new(self, LicenseStrings.getInstance().LOCKED, SmallIntegerSingletonFactory.getInstance()\getAt(3), BasicColorFactory.getInstance().RED, BooleanFactory.getInstance().FALSE)
  return
LockedFeatureNotificationUtil._jinit = (self) ->
  LockedFeatureNotificationUtil._init_fields(self)
  return self
LockedFeatureNotificationUtil.new = ->
  return LockedFeatureNotificationUtil._jinit(setmetatable({}, LockedFeatureNotificationUtil))
LockedFeatureNotificationUtil.getInstance = ->
  return LockedFeatureNotificationUtil.instance_f
LockedFeatureNotificationUtil.fire = =>
  PrimaryPlayerQueueFactory.getInstance()\add(ErrorSound.getInstance())
  GameNotificationEventHandler.getInstance()\fireEvent(self.gameNotificationEvent)
  return
LockedFeatureNotificationUtil.fireWithColor = (basicColor) =>
  PrimaryPlayerQueueFactory.getInstance()\add(ErrorSound.getInstance())
  self.gameNotificationEvent\setBasicColorP(basicColor)
  GameNotificationEventHandler.getInstance()\fireEvent(self.gameNotificationEvent)
  return
LockedFeatureNotificationUtil.instance_f = LockedFeatureNotificationUtil.new()
return LockedFeatureNotificationUtil

