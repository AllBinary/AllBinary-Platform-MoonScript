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
-- package org.allbinary.game.input.motion.action
GameKeyCompleteMotionGestureInputEvent = {}
package.loaded['org.allbinary.game.input.motion.action.GameKeyCompleteMotionGestureInputEvent'] = GameKeyCompleteMotionGestureInputEvent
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
CompleteMotionGestureInputEvent = require('org.allbinary.game.input.CompleteMotionGestureInputEvent')
GameKey = java_lazy('org.allbinary.game.input.GameKey')
GameKeyEventSourceInterface = java_lazy('org.allbinary.game.input.GameKeyEventSourceInterface')
GameKeyEvent = java_lazy('org.allbinary.game.input.event.GameKeyEvent')
GameKeyEventFactory = java_lazy('org.allbinary.game.input.event.GameKeyEventFactory')
InputToGameKeyMapping = java_lazy('org.allbinary.game.input.mapping.InputToGameKeyMapping')
MotionGestureInput = java_lazy('org.allbinary.input.motion.gesture.MotionGestureInput')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
GameKeyCompleteMotionGestureInputEventFactory = java_lazy('org.allbinary.game.input.motion.action.GameKeyCompleteMotionGestureInputEventFactory')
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
GameKeyCompleteMotionGestureInputEvent.__index = GameKeyCompleteMotionGestureInputEvent
GameKeyCompleteMotionGestureInputEvent.className = 'GameKeyCompleteMotionGestureInputEvent'
GameKeyCompleteMotionGestureInputEvent.javaClassName = 'org.allbinary.game.input.motion.action.GameKeyCompleteMotionGestureInputEvent'
setmetatable(GameKeyCompleteMotionGestureInputEvent, {__index: CompleteMotionGestureInputEvent})
GameKeyCompleteMotionGestureInputEvent.java_implements = ' GameKeyEventSourceInterface '
GameKeyCompleteMotionGestureInputEvent.java_interfaces = ->
  return {GameKeyEventSourceInterface}
GameKeyCompleteMotionGestureInputEvent._init_fields = =>
  self.gameKeyEventFactory = GameKeyEventFactory.getInstance()
  self.SOURCE_ID = self.gameKeyEventFactory.MOTION_GESTURE_SOURCE_ID
  self.gameKey = GameKey.NULL_GAME_KEY
  self.gameKeyEvent = GameKeyEvent.NONE
  if self.inputToGameKeyMapping == nil
    self.inputToGameKeyMapping = nil
  return
GameKeyCompleteMotionGestureInputEvent._jinit = (self, name, motionGestureInput, inputToGameKeyMapping) ->
  java_super_init(CompleteMotionGestureInputEvent, self, name, motionGestureInput)
  GameKeyCompleteMotionGestureInputEvent._init_fields(self)
  self.inputToGameKeyMapping = inputToGameKeyMapping
  GameKeyCompleteMotionGestureInputEventFactory.getInstance()\add(self)
  self\update()
  return self
GameKeyCompleteMotionGestureInputEvent.new = (...) ->
  self = setmetatable({}, GameKeyCompleteMotionGestureInputEvent)
  GameKeyCompleteMotionGestureInputEvent._jinit(self, ...)
  return self
GameKeyCompleteMotionGestureInputEvent.getSourceId = =>
  return self.SOURCE_ID
java_overload(GameKeyCompleteMotionGestureInputEvent, 'getSourceId', 0)
GameKeyCompleteMotionGestureInputEvent.update = =>
  jm_fn_3 = ->
    self\setGameKey(self.inputToGameKeyMapping\getInstance(self\getMotionGestureInput()\getId()))
    self\setGameKeyEvent(self.gameKeyEventFactory\getInstanceForInput(self, self\getGameKey()))
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.UPDATE, e)
  return
java_overload(GameKeyCompleteMotionGestureInputEvent, 'update', 0)
GameKeyCompleteMotionGestureInputEvent.setGameKeyEvent = (gameKeyEvent) =>
  self.gameKeyEvent = gameKeyEvent
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GameKeyEvent'))
  java_overload(GameKeyCompleteMotionGestureInputEvent, 'setGameKeyEvent', 1, jm_fn_4)
GameKeyCompleteMotionGestureInputEvent.getGameKeyEvent = =>
  return self.gameKeyEvent
java_overload(GameKeyCompleteMotionGestureInputEvent, 'getGameKeyEvent', 0)
GameKeyCompleteMotionGestureInputEvent.setGameKey = (gameKey) =>
  self.gameKey = gameKey
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GameKey'))
  java_overload(GameKeyCompleteMotionGestureInputEvent, 'setGameKey', 1, jm_fn_5)
GameKeyCompleteMotionGestureInputEvent.getGameKey = =>
  return self.gameKey
java_overload(GameKeyCompleteMotionGestureInputEvent, 'getGameKey', 0)
return GameKeyCompleteMotionGestureInputEvent

