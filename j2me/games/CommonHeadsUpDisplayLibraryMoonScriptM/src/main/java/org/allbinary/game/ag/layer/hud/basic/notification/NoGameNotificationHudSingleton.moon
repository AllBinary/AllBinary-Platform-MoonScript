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
-- package org.allbinary.game.ag.layer.hud.basic.notification
NoGameNotificationHudSingleton = {}
package.loaded['org.allbinary.game.ag.layer.hud.basic.notification.NoGameNotificationHudSingleton'] = NoGameNotificationHudSingleton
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
BasicHudFactory = java_lazy('org.allbinary.game.graphics.hud.BasicHudFactory')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
GameNotificationHud = java_lazy('org.allbinary.game.ag.layer.hud.basic.notification.GameNotificationHud')
NoGameGameNotificationHud = java_lazy('org.allbinary.game.ag.layer.hud.basic.notification.NoGameGameNotificationHud')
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
NoGameNotificationHudSingleton.__index = NoGameNotificationHudSingleton
NoGameNotificationHudSingleton.className = 'NoGameNotificationHudSingleton'
NoGameNotificationHudSingleton.javaClassName = 'org.allbinary.game.ag.layer.hud.basic.notification.NoGameNotificationHudSingleton'
NoGameNotificationHudSingleton._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.gameNotificationHud = GameNotificationHud.NULL_GAME_NOTIFICATION
  return
NoGameNotificationHudSingleton.getInstance = ->
  return NoGameNotificationHudSingleton.instance_f
NoGameNotificationHudSingleton._jinit = (self) ->
  NoGameNotificationHudSingleton._init_fields(self)
  jm_fn_3 = ->
    basicHudFactory = BasicHudFactory.getInstance()
    self.gameNotificationHud = NoGameGameNotificationHud.new()
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.CONSTRUCTOR, e)
  return self
NoGameNotificationHudSingleton.new = (...) ->
  self = setmetatable({}, NoGameNotificationHudSingleton)
  NoGameNotificationHudSingleton._jinit(self, ...)
  return self
NoGameNotificationHudSingleton.getGameNotificationHud = =>
  return self.gameNotificationHud
NoGameNotificationHudSingleton.instance_f = NoGameNotificationHudSingleton.new()
return NoGameNotificationHudSingleton

