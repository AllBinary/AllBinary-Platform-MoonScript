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
GameKeyEventFactory = {}
package.loaded['org.allbinary.game.input.event.GameKeyEventFactory'] = GameKeyEventFactory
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
GameKeyEventSourceInterface = java_lazy('org.allbinary.game.input.GameKeyEventSourceInterface')
Input = java_lazy('org.allbinary.game.input.Input')
InputFactory = java_lazy('org.allbinary.game.input.InputFactory')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
GameKeyEvent = java_lazy('org.allbinary.game.input.event.GameKeyEvent')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
GameKeyEventFactory.__index = GameKeyEventFactory
GameKeyEventFactory.className = 'GameKeyEventFactory'
GameKeyEventFactory.javaClassName = 'org.allbinary.game.input.event.GameKeyEventFactory'
GameKeyEventFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.TOUCH_BUTTON_SOURCE_ID = 2
  self.MOTION_GESTURE_SOURCE_ID = 3
  self.MAX_SOURCES = 4
  self.ARRAY = java_new_array(nil, self.MAX_SOURCES, InputFactory.getInstance().MAX)
  return
GameKeyEventFactory.getInstance = ->
  if rawequal(GameKeyEventFactory.instance_f, NullUtil.getInstance().NULL_OBJECT)
    GameKeyEventFactory.instance_f = GameKeyEventFactory.new()
  return GameKeyEventFactory.instance_f
GameKeyEventFactory._jinit = (self) ->
  GameKeyEventFactory._init_fields(self)
  return self
GameKeyEventFactory.new = (...) ->
  self = setmetatable({}, GameKeyEventFactory)
  GameKeyEventFactory._jinit(self, ...)
  return self
GameKeyEventFactory.init = =>
  nullUtil = NullUtil.getInstance()
  size = InputFactory.getInstance().MAX
  do
    index = self.MAX_SOURCES
    jm_fn_3 = ->
      index = index - 1
      return index
    while (jm_fn_3)() >= 0
      do
        index2 = size
        jm_fn_4 = ->
          index2 = index2 - 1
          return index2
        while (jm_fn_4)() >= 0
          self.ARRAY[index + 1][index2 + 1] = GameKeyEvent.createEvent(nullUtil.NULL_OBJECT, index, index2)
  return
GameKeyEventFactory.getInstanceForKey = (anyType, key) =>
  gameKeyEvent = self.ARRAY[anyType\getSourceId() + 1][key + 1]
  return gameKeyEvent
GameKeyEventFactory.getInstanceForInput = (anyType, input) =>
  gameKeyEvent = self.ARRAY[anyType\getSourceId() + 1][input\getId() + 1]
  return gameKeyEvent
GameKeyEventFactory.instance_f = NullUtil.getInstance().NULL_OBJECT
return GameKeyEventFactory

