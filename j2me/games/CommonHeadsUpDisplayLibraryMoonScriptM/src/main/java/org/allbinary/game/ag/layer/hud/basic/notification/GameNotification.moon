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
GameNotification = {}
package.loaded['org.allbinary.game.ag.layer.hud.basic.notification.GameNotification'] = GameNotification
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
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
BooleanFactory = java_lazy('org.allbinary.logic.java.bool.BooleanFactory')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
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
GameNotification.__index = GameNotification
GameNotification.className = 'GameNotification'
GameNotification.javaClassName = 'org.allbinary.game.ag.layer.hud.basic.notification.GameNotification'
GameNotification._init_fields = =>
  self.stringList = BasicArrayListD.new()
  self.timeList = BasicArrayListD.new()
  self.colorList = BasicArrayListD.new()
  return
GameNotification._jinit = (self) ->
  GameNotification._init_fields(self)
  return self
GameNotification.new = ->
  return GameNotification._jinit(setmetatable({}, GameNotification))
GameNotification.add = (string_, seconds, basicColor) =>
  if not (self.stringList\contains(string_))
    self.stringList\add(string_)
    self.timeList\add(seconds)
    self.colorList\add(basicColor)
  return
GameNotification.clear = =>
  self.stringList\clear()
  self.timeList\clear()
  self.colorList\clear()
  return
GameNotification.getSize = =>
  return self.stringList\size()
GameNotification.NULL_GAME_NOTIFICATION_EVENT = GameNotificationEvent.new(NullUtil.getInstance().NULL_OBJECT, StringUtil.getInstance().EMPTY_STRING, 0, BasicColorFactory.getInstance().RED, BooleanFactory.getInstance().FALSE)
return GameNotification

