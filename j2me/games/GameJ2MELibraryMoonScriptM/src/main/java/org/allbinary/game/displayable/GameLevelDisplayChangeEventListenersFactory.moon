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
-- package org.allbinary.game.displayable
GameLevelDisplayChangeEventListenersFactory = {}
package.loaded['org.allbinary.game.displayable.GameLevelDisplayChangeEventListenersFactory'] = GameLevelDisplayChangeEventListenersFactory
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
DisplayChangeEventHandler = java_lazy('org.allbinary.graphics.displayable.event.DisplayChangeEventHandler')
DisplayChangeEventListener = java_lazy('org.allbinary.graphics.displayable.event.DisplayChangeEventListener')
BasicEventHandler = java_lazy('org.allbinary.logic.util.event.handler.BasicEventHandler')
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
GameLevelDisplayChangeEventListenersFactory.__index = GameLevelDisplayChangeEventListenersFactory
GameLevelDisplayChangeEventListenersFactory.className = 'GameLevelDisplayChangeEventListenersFactory'
GameLevelDisplayChangeEventListenersFactory.javaClassName = 'org.allbinary.game.displayable.GameLevelDisplayChangeEventListenersFactory'
GameLevelDisplayChangeEventListenersFactory._init_fields = =>
  self.list = BasicArrayListD.new()
  return
GameLevelDisplayChangeEventListenersFactory._jinit = (self) ->
  GameLevelDisplayChangeEventListenersFactory._init_fields(self)
  return self
GameLevelDisplayChangeEventListenersFactory.new = ->
  return GameLevelDisplayChangeEventListenersFactory._jinit(setmetatable({}, GameLevelDisplayChangeEventListenersFactory))
GameLevelDisplayChangeEventListenersFactory.getInstance = ->
  return GameLevelDisplayChangeEventListenersFactory.instance_f
GameLevelDisplayChangeEventListenersFactory.add = (displayChangeEventListener) =>
  self.list\add(displayChangeEventListener)
  DisplayChangeEventHandler.getInstance()\addListenerInterface(displayChangeEventListener)
  return
GameLevelDisplayChangeEventListenersFactory.clear = =>
  displayChangeEventHandler = DisplayChangeEventHandler.getInstance()
  displayChangeEventListener = nil
  do
    index = self.list\size()
    jm_fn_3 = ->
      index = index - 1
      return index
    while (jm_fn_3)() >= 0
      displayChangeEventListener = self.list.objectArray[index + 1]
      displayChangeEventHandler\removeListener(displayChangeEventListener)
  self.list\clear()
  return
GameLevelDisplayChangeEventListenersFactory.instance_f = GameLevelDisplayChangeEventListenersFactory.new()
return GameLevelDisplayChangeEventListenersFactory

