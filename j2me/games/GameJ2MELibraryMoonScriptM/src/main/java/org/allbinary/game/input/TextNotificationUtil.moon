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
-- package org.allbinary.game.input
TextNotificationUtil = {}
package.loaded['org.allbinary.game.input.TextNotificationUtil'] = TextNotificationUtil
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
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
BooleanFactory = java_lazy('org.allbinary.logic.java.bool.BooleanFactory')
SmallIntegerSingletonFactory = java_lazy('org.allbinary.logic.math.SmallIntegerSingletonFactory')
ErrorSound = java_lazy('org.allbinary.media.audio.ErrorSound')
PrimaryPlayerQueueFactory = java_lazy('org.allbinary.media.audio.PrimaryPlayerQueueFactory')
SelectSound = java_lazy('org.allbinary.media.audio.SelectSound')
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
TextNotificationUtil.__index = TextNotificationUtil
TextNotificationUtil.className = 'TextNotificationUtil'
TextNotificationUtil.javaClassName = 'org.allbinary.game.input.TextNotificationUtil'
TextNotificationUtil._init_fields = =>
  self.TWO = SmallIntegerSingletonFactory.getInstance()\getAt(2)
  self.FALSE = BooleanFactory.getInstance().FALSE
  self.gameNotificationEventHandler = GameNotificationEventHandler.getInstance()
  return
TextNotificationUtil._jinit = (self) ->
  TextNotificationUtil._init_fields(self)
  return self
TextNotificationUtil.new = ->
  return TextNotificationUtil._jinit(setmetatable({}, TextNotificationUtil))
TextNotificationUtil.getInstance = ->
  return TextNotificationUtil.instance_f
TextNotificationUtil.fireError = (message) =>
  PrimaryPlayerQueueFactory.getInstance()\add(ErrorSound.getInstance())
  self\fire(message)
  return
TextNotificationUtil.fireNew = (message) =>
  PrimaryPlayerQueueFactory.getInstance()\add(SelectSound.getInstance())
  self\fire(message)
  return
TextNotificationUtil.fireSuccess = (message) =>
  PrimaryPlayerQueueFactory.getInstance()\add(SelectSound.getInstance())
  self\fire(message)
  return
TextNotificationUtil.fire = (message) =>
  gameNotificationEvent = GameNotificationEvent.new(self, message, self.TWO, BasicColorFactory.getInstance().RED, self.FALSE)
  self.gameNotificationEventHandler\fireEvent(gameNotificationEvent)
  return
TextNotificationUtil.instance_f = TextNotificationUtil.new()
return TextNotificationUtil

