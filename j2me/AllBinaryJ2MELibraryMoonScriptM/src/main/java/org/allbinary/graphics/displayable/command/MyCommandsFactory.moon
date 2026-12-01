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
-- package org.allbinary.graphics.displayable.command
MyCommandsFactory = {}
package.loaded['org.allbinary.graphics.displayable.command.MyCommandsFactory'] = MyCommandsFactory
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
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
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
MyCommandsFactory.__index = MyCommandsFactory
MyCommandsFactory.className = 'MyCommandsFactory'
MyCommandsFactory.javaClassName = 'org.allbinary.graphics.displayable.command.MyCommandsFactory'
MyCommandsFactory._init_fields = =>
  self.NO_COMMAND = Command.new(StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, -1, -1)
  self.GAUGE_CHANGE = Command.new('GAUGE_CHANGE', StringUtil.getInstance().EMPTY_STRING, Command.ITEM, 1)
  self.SET_DISPLAYABLE = Command.new('Display', StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 2)
  self.PAUSE_COMMAND = Command.new('Pause', StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 0)
  self.RESUME_COMMAND = Command.new('Resume', StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 0)
  return
MyCommandsFactory.getInstance = ->
  return MyCommandsFactory.instance_f
MyCommandsFactory._jinit = (self) ->
  MyCommandsFactory._init_fields(self)
  return self
MyCommandsFactory.new = (...) ->
  self = setmetatable({}, MyCommandsFactory)
  MyCommandsFactory._jinit(self, ...)
  return self
MyCommandsFactory.instance_f = MyCommandsFactory.new()
return MyCommandsFactory

