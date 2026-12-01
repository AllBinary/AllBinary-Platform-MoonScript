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
-- package org.allbinary.game.configuration
InGameOptionsFormFactory = {}
package.loaded['org.allbinary.game.configuration.InGameOptionsFormFactory'] = InGameOptionsFormFactory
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
CommandListener = java_lazy('javax.microedition.lcdui.CommandListener')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
CommandForm = java_lazy('org.allbinary.graphics.displayable.screen.CommandForm')
Init = java_lazy('org.allbinary.init.Init')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
InGameOptionsForm = java_lazy('org.allbinary.game.configuration.InGameOptionsForm')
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
InGameOptionsFormFactory.__index = InGameOptionsFormFactory
InGameOptionsFormFactory.className = 'InGameOptionsFormFactory'
InGameOptionsFormFactory.javaClassName = 'org.allbinary.game.configuration.InGameOptionsFormFactory'
InGameOptionsFormFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.SINGLETON = CommandForm.getNullCommandForm()
  return
InGameOptionsFormFactory._jinit = (self) ->
  InGameOptionsFormFactory._init_fields(self)
  return self
InGameOptionsFormFactory.new = ->
  return InGameOptionsFormFactory._jinit(setmetatable({}, InGameOptionsFormFactory))
InGameOptionsFormFactory.getInstance = ->
  if rawequal(InGameOptionsFormFactory.instance_f, NullUtil.getInstance().NULL_OBJECT)
    InGameOptionsFormFactory.instance_f = InGameOptionsFormFactory.new()
  return InGameOptionsFormFactory.instance_f
InGameOptionsFormFactory.init = (commandListener, initInterface, title, backgrounBasicColor, foregroundBasicColor) =>
  jm_fn_3 = ->
    if rawequal(self.SINGLETON, CommandForm.getNullCommandForm())
      initInterface\init()
      self.SINGLETON = InGameOptionsForm.new(commandListener, title, backgrounBasicColor, foregroundBasicColor)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.INIT, e)
  return
InGameOptionsFormFactory.get = =>
  return self.SINGLETON
InGameOptionsFormFactory.instance_f = NullUtil.getInstance().NULL_OBJECT
return InGameOptionsFormFactory

