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
DemoRunnable = {}
package.loaded['org.allbinary.game.midlet.DemoRunnable'] = DemoRunnable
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
ProgressCanvasFactory = java_lazy('org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory')
MyCommandsFactory = java_lazy('org.allbinary.graphics.displayable.command.MyCommandsFactory')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
DemoRunnable.__index = DemoRunnable
DemoRunnable.className = 'DemoRunnable'
DemoRunnable.javaClassName = 'org.allbinary.game.midlet.DemoRunnable'
DemoRunnable.java_implements = ' Runnable '
DemoRunnable.java_interfaces = ->
  return {Runnable}
DemoRunnable._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.demoGameMidlet == nil
    self.demoGameMidlet = nil
  if self.startDemoGameMidletEvent == nil
    self.startDemoGameMidletEvent = nil
  return
DemoRunnable._jinit = (self, demoGameMidlet) ->
  DemoRunnable._init_fields(self)
  self.demoGameMidlet = demoGameMidlet
  self.startDemoGameMidletEvent = DemoGameMidletEvent.new(self.demoGameMidlet, DemoGameMidletStateFactory.getInstance().START_DEMO)
  return self
DemoRunnable.new = (...) ->
  self = setmetatable({}, DemoRunnable)
  DemoRunnable._jinit(self, ...)
  return self
DemoRunnable.run = =>
  jm_fn_3 = ->
    self.logUtil\putF(tostring(StringMaker.new()\append(CommonLabels.getInstance().START_LABEL)\append('GameCanvasRunnableInterface')), self, self.commonStrings.RUN)
    self.demoGameMidlet\commandAction(MyCommandsFactory.getInstance().SET_DISPLAYABLE, ProgressCanvasFactory.getInstance())
    self.demoGameMidlet\setGameCanvasRunnableInterface(self.demoGameMidlet\createDemoGameCanvasRunnableInterface())
    self.demoGameMidlet\demoSetup()
    DemoGameMidletEventHandler.getInstance()\fireEvent(self.startDemoGameMidletEvent)
    self.demoGameMidlet\startGameCanvasRunnableInterface()
    self.demoGameMidlet\postDemoSetup()
    self.logUtil\putF(self.commonStrings.END_RUNNABLE, self, self.commonStrings.RUN)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.RUN, e)
  return
return DemoRunnable

