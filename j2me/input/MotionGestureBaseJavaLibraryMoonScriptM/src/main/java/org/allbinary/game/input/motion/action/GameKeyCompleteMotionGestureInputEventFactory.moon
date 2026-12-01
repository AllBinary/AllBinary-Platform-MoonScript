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
GameKeyCompleteMotionGestureInputEventFactory = {}
package.loaded['org.allbinary.game.input.motion.action.GameKeyCompleteMotionGestureInputEventFactory'] = GameKeyCompleteMotionGestureInputEventFactory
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
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
GameKeyCompleteMotionGestureInputEvent = java_lazy('org.allbinary.game.input.motion.action.GameKeyCompleteMotionGestureInputEvent')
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
GameKeyCompleteMotionGestureInputEventFactory.__index = GameKeyCompleteMotionGestureInputEventFactory
GameKeyCompleteMotionGestureInputEventFactory.className = 'GameKeyCompleteMotionGestureInputEventFactory'
GameKeyCompleteMotionGestureInputEventFactory.javaClassName = 'org.allbinary.game.input.motion.action.GameKeyCompleteMotionGestureInputEventFactory'
GameKeyCompleteMotionGestureInputEventFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.eventList = BasicArrayListD.new()
  return
GameKeyCompleteMotionGestureInputEventFactory._jinit = (self) ->
  GameKeyCompleteMotionGestureInputEventFactory._init_fields(self)
  return self
GameKeyCompleteMotionGestureInputEventFactory.new = ->
  return GameKeyCompleteMotionGestureInputEventFactory._jinit(setmetatable({}, GameKeyCompleteMotionGestureInputEventFactory))
GameKeyCompleteMotionGestureInputEventFactory.getInstance = ->
  return GameKeyCompleteMotionGestureInputEventFactory.SINGLETON
GameKeyCompleteMotionGestureInputEventFactory.add = (gameKeyCompleteMotionGestureInputEvent) =>
  self.eventList\add(gameKeyCompleteMotionGestureInputEvent)
  return
GameKeyCompleteMotionGestureInputEventFactory.updateAll = =>
  self.logUtil\putF(tostring(StringMaker.new()\append(CommonLabels.getInstance().START_LABEL)\appendint(self.eventList\size())), self, 'updateAll')
  for index = self.eventList\size() - 1, 0, -1
    gameKeyCompleteMotionGestureInputEvent = self.eventList.objectArray[index + 1]
    gameKeyCompleteMotionGestureInputEvent\update()
  return
GameKeyCompleteMotionGestureInputEventFactory.SINGLETON = GameKeyCompleteMotionGestureInputEventFactory.new()
return GameKeyCompleteMotionGestureInputEventFactory

