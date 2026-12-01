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
-- package org.allbinary.game.input.event
GameKeyEventHandler = {}
package.loaded['org.allbinary.game.input.event.GameKeyEventHandler'] = GameKeyEventHandler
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
EventListenerInterface = java_lazy('org.allbinary.logic.util.event.EventListenerInterface')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
DownGameKeyEventHandler = java_lazy('org.allbinary.game.input.event.DownGameKeyEventHandler')
PressGameKeyEventHandler = java_lazy('org.allbinary.game.input.event.PressGameKeyEventHandler')
UpGameKeyEventHandler = java_lazy('org.allbinary.game.input.event.UpGameKeyEventHandler')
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
GameKeyEventHandler.__index = GameKeyEventHandler
GameKeyEventHandler.className = 'GameKeyEventHandler'
GameKeyEventHandler.javaClassName = 'org.allbinary.game.input.event.GameKeyEventHandler'
GameKeyEventHandler._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.pressGameKeyEventHandler = PressGameKeyEventHandler.getInstance()
  self.upGameKeyEventHandler = UpGameKeyEventHandler.getInstance()
  self.downGameKeyEventHandler = DownGameKeyEventHandler.getInstance()
  return
GameKeyEventHandler._jinit = (self) ->
  GameKeyEventHandler._init_fields(self)
  return self
GameKeyEventHandler.new = ->
  return GameKeyEventHandler._jinit(setmetatable({}, GameKeyEventHandler))
GameKeyEventHandler.getInstance = ->
  return GameKeyEventHandler.instance_f
GameKeyEventHandler.removeAllListeners = =>
  self.pressGameKeyEventHandler\removeAllListeners()
  self.upGameKeyEventHandler\removeAllListeners()
  self.downGameKeyEventHandler\removeAllListeners()
  return
GameKeyEventHandler.addListenerForPlayer = (eventListenerInterface, playerInputId) =>
  self.logUtil\putF(tostring(eventListenerInterface), self, self.commonStrings.ADD_LISTENER)
  self.pressGameKeyEventHandler\addListenerSingleThreaded(eventListenerInterface)
  self.upGameKeyEventHandler\getInstanceForPlayer(playerInputId)\addListenerSingleThreaded(eventListenerInterface)
  self.downGameKeyEventHandler\getInstanceForPlayer(playerInputId)\addListenerSingleThreaded(eventListenerInterface)
  return
GameKeyEventHandler.addListener = (eventListenerInterface) =>
  self.logUtil\putF(tostring(eventListenerInterface), self, self.commonStrings.ADD_LISTENER)
  self.pressGameKeyEventHandler\addListenerSingleThreaded(eventListenerInterface)
  self.upGameKeyEventHandler\addListenerSingleThreaded(eventListenerInterface)
  self.downGameKeyEventHandler\addListenerSingleThreaded(eventListenerInterface)
  return
GameKeyEventHandler.removeListener = (eventListenerInterface) =>
  self.logUtil\putF(tostring(eventListenerInterface), self, self.commonStrings.REMOVE_LISTENER)
  self.pressGameKeyEventHandler\removeListenerSingleThreaded(eventListenerInterface)
  self.upGameKeyEventHandler\removeListenerSingleThreaded(eventListenerInterface)
  self.downGameKeyEventHandler\removeListenerSingleThreaded(eventListenerInterface)
  return
GameKeyEventHandler.instance_f = GameKeyEventHandler.new()
return GameKeyEventHandler

