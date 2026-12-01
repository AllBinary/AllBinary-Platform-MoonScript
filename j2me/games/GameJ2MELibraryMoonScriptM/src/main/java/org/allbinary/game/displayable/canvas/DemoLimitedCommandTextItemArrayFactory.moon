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
DemoLimitedCommandTextItemArrayFactory = {}
package.loaded['org.allbinary.game.displayable.canvas.DemoLimitedCommandTextItemArrayFactory'] = DemoLimitedCommandTextItemArrayFactory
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
CommandTextItemArrayFactory = java_lazy('org.allbinary.graphics.form.item.CommandTextItemArrayFactory')
LimitCommandsVisitor = java_lazy('org.allbinary.graphics.form.item.LimitCommandsVisitor')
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
DemoLimitedCommandTextItemArrayFactory.__index = DemoLimitedCommandTextItemArrayFactory
DemoLimitedCommandTextItemArrayFactory.className = 'DemoLimitedCommandTextItemArrayFactory'
DemoLimitedCommandTextItemArrayFactory.javaClassName = 'org.allbinary.game.displayable.canvas.DemoLimitedCommandTextItemArrayFactory'
DemoLimitedCommandTextItemArrayFactory._init_fields = =>
  self.commandTextItemArrayFactory = CommandTextItemArrayFactory.new(LimitCommandsVisitor.new())
  return
DemoLimitedCommandTextItemArrayFactory._jinit = (self) ->
  DemoLimitedCommandTextItemArrayFactory._init_fields(self)
  return self
DemoLimitedCommandTextItemArrayFactory.new = ->
  return DemoLimitedCommandTextItemArrayFactory._jinit(setmetatable({}, DemoLimitedCommandTextItemArrayFactory))
DemoLimitedCommandTextItemArrayFactory.getInstance = ->
  return DemoLimitedCommandTextItemArrayFactory.instance_f
DemoLimitedCommandTextItemArrayFactory.getCommandTextItemArrayFactory = =>
  return self.commandTextItemArrayFactory
DemoLimitedCommandTextItemArrayFactory.instance_f = DemoLimitedCommandTextItemArrayFactory.new()
return DemoLimitedCommandTextItemArrayFactory

