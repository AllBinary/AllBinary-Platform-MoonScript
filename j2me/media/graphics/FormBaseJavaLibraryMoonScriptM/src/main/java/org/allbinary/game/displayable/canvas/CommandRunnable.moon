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
-- package org.allbinary.game.displayable.canvas
CommandRunnable = {}
package.loaded['org.allbinary.game.displayable.canvas.CommandRunnable'] = CommandRunnable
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
Command = java_lazy('javax.microedition.lcdui.Command')
CommandListener = java_lazy('javax.microedition.lcdui.CommandListener')
MyCanvas = java_lazy('org.allbinary.graphics.displayable.MyCanvas')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Runnable = require('java.lang.Runnable')
CommandFormInputProcessor = java_lazy('org.allbinary.game.displayable.canvas.CommandFormInputProcessor')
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
CommandRunnable.__index = CommandRunnable
CommandRunnable.className = 'CommandRunnable'
CommandRunnable.javaClassName = 'org.allbinary.game.displayable.canvas.CommandRunnable'
CommandRunnable.java_implements = ' Runnable '
CommandRunnable.java_interfaces = ->
  return {Runnable}
CommandRunnable._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.commandFormInputProcessor == nil
    self.commandFormInputProcessor = nil
  if self.command == nil
    self.command = nil
  return
CommandRunnable._jinit = (self, commandFormInputProcessor, command) ->
  CommandRunnable._init_fields(self)
  self.commandFormInputProcessor = commandFormInputProcessor
  self.command = command
  return self
CommandRunnable.new = (...) ->
  self = setmetatable({}, CommandRunnable)
  CommandRunnable._jinit(self, ...)
  return self
CommandRunnable.run = =>
  jm_fn_3 = ->
    self.logUtil\putF(self.commonStrings.START_RUNNABLE, self, self.commonStrings.RUN)
    canvas = self.commandFormInputProcessor\getCanvas()
    commandListener = canvas\getCustomCommandListener()
    commandListener\commandAction(self.command, canvas)
    self.logUtil\putF(self.commonStrings.END_RUNNABLE, self, self.commonStrings.RUN)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.RUN, e)
  return
return CommandRunnable

