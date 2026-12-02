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
GameNotificationHud = {}
package.loaded['org.allbinary.game.ag.layer.hud.basic.notification.GameNotificationHud'] = GameNotificationHud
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
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
BasicHud = require('org.allbinary.game.graphics.hud.BasicHud')
BasicHudFactory = java_lazy('org.allbinary.game.graphics.hud.BasicHudFactory')
GameNotificationEvent = java_lazy('org.allbinary.game.layer.hud.event.GameNotificationEvent')
GameNotificationListenerInterface = java_lazy('org.allbinary.game.layer.hud.event.GameNotificationListenerInterface')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
EventStrings = java_lazy('org.allbinary.logic.util.event.EventStrings')
GameNotification = java_lazy('org.allbinary.game.ag.layer.hud.basic.notification.GameNotification')
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
local java_super_init
java_super_init = (base, self, ...) ->
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  typed = (self, ...) ->
    if test == nil or test(...)
      return override(self, ...)
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return override(self, ...)
    return inherited(self, ...)
  class_jm[mangled] = typed
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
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
GameNotificationHud.__index = GameNotificationHud
GameNotificationHud.className = 'GameNotificationHud'
GameNotificationHud.javaClassName = 'org.allbinary.game.ag.layer.hud.basic.notification.GameNotificationHud'
setmetatable(GameNotificationHud, {__index: BasicHud})
GameNotificationHud.java_implements = ' GameNotificationListenerInterface '
GameNotificationHud.java_interfaces = ->
  return {GameNotificationListenerInterface}
GameNotificationHud._init_fields = =>
  self.METHOD_NAME = 'onGameNotificationEvent'
  self.lastGameNotificationEvent = GameNotification.NULL_GAME_NOTIFICATION_EVENT
  return
GameNotificationHud._jinit = (self, location, direction, bufferZone, basicColor) ->
  java_super_init(BasicHud, self, location, direction, bufferZone, basicColor)
  GameNotificationHud._init_fields(self)
  return self
GameNotificationHud.new = (...) ->
  self = setmetatable({}, GameNotificationHud)
  GameNotificationHud._jinit(self, ...)
  return self
GameNotificationHud.onEvent = (eventObject) =>
  ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryEventObject'))
  java_overload(GameNotificationHud, 'onEvent', 1, jm_fn_3)
GameNotificationHud.onGameNotificationEvent = (gameNotificationEvent) =>
  if not rawequal(self.lastGameNotificationEvent, gameNotificationEvent)
    self.lastGameNotificationEvent = gameNotificationEvent
    self.logUtil\putF(gameNotificationEvent\getString(), self, self.METHOD_NAME)
  self\add(gameNotificationEvent\getString(), gameNotificationEvent\getSeconds(), gameNotificationEvent\getBasicColorP(), gameNotificationEvent\getPermanent())
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GameNotificationEvent'))
  java_overload(GameNotificationHud, 'onGameNotificationEvent', 1, jm_fn_4)
GameNotificationHud.add = (string_, seconds, basicColor, permanent) =>
  return
do
  jm_fn_5 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or math.type(java_a2) == 'integer') and (java_a3 == nil or java_is(java_a3, 'BasicColor')) and (java_a4 == nil or type(java_a4) == 'boolean')
  java_overload(GameNotificationHud, 'add', 4, jm_fn_5)
GameNotificationHud.processTick = =>
  return
java_overload(GameNotificationHud, 'processTick', 0)
GameNotificationHud.paint = (graphics) =>
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(GameNotificationHud, 'paint', 1, jm_fn_6)
GameNotificationHud.clear = =>
  return
java_overload(GameNotificationHud, 'clear', 0)
GameNotificationHud.NULL_GAME_NOTIFICATION = GameNotificationHud.new(BasicHudFactory.getInstance().TOPCENTER, BasicHudFactory.getInstance().HORIZONTAL, 0, BasicColorFactory.getInstance().RED)
return GameNotificationHud

