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
-- package org.allbinary.game.midlet
CreateGameRunnable = {}
package.loaded['org.allbinary.game.midlet.CreateGameRunnable'] = CreateGameRunnable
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
ProgressCanvas = java_lazy('org.allbinary.graphics.canvas.transition.progress.ProgressCanvas')
ProgressCanvasFactory = java_lazy('org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory')
MyCommandsFactory = java_lazy('org.allbinary.graphics.displayable.command.MyCommandsFactory')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
Runnable = require('java.lang.Runnable')
DemoGameMidlet = java_lazy('org.allbinary.game.midlet.DemoGameMidlet')
DemoGameMidletEvent = java_lazy('org.allbinary.game.midlet.DemoGameMidletEvent')
DemoGameMidletEventHandler = java_lazy('org.allbinary.game.midlet.DemoGameMidletEventHandler')
DemoGameMidletStateFactory = java_lazy('org.allbinary.game.midlet.DemoGameMidletStateFactory')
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
CreateGameRunnable.__index = CreateGameRunnable
CreateGameRunnable.className = 'CreateGameRunnable'
CreateGameRunnable.javaClassName = 'org.allbinary.game.midlet.CreateGameRunnable'
CreateGameRunnable.java_implements = ' Runnable '
CreateGameRunnable.java_interfaces = ->
  return {Runnable}
CreateGameRunnable._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.demoGameMidlet == nil
    self.demoGameMidlet = nil
  if self.hashtable == nil
    self.hashtable = nil
  if self.startGameMidletEvent == nil
    self.startGameMidletEvent = nil
  return
CreateGameRunnable._jinit = (self, demoGameMidlet, hashtable) ->
  CreateGameRunnable._init_fields(self)
  self.demoGameMidlet = demoGameMidlet
  self.hashtable = hashtable
  self.startGameMidletEvent = DemoGameMidletEvent.new(self, DemoGameMidletStateFactory.getInstance().START_GAME)
  return self
CreateGameRunnable.new = (...) ->
  self = setmetatable({}, CreateGameRunnable)
  CreateGameRunnable._jinit(self, ...)
  return self
CreateGameRunnable.run = =>
  jm_fn_3 = ->
    self.logUtil\putF(self.commonStrings.START_RUNNABLE, self, self.commonStrings.RUN)
    progressCanvas = ProgressCanvasFactory.getInstance()
    self.demoGameMidlet\commandAction(MyCommandsFactory.getInstance().SET_DISPLAYABLE, progressCanvas)
    self.demoGameMidlet\stopGameCanvasRunnableInterface()
    self.demoGameMidlet\setGameCanvasRunnableInterface(self.demoGameMidlet\createGameCanvasRunnableInterface())
    self.demoGameMidlet\getGameCanvasRunnableInterface()\setLoadStateHashtable(self.hashtable)
    self.demoGameMidlet\startGameCanvasRunnableInterface()
    DemoGameMidletEventHandler.getInstance()\fireEvent(self.startGameMidletEvent)
    self.logUtil\putF(self.commonStrings.END_RUNNABLE, self, self.commonStrings.RUN)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.RUN, e)
  return
return CreateGameRunnable

