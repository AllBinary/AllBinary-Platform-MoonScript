-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2025 AllBinary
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
-- package org.allbinary.game.ag.layer.hud.basic
NumberStringHudFactory = {}
package.loaded['org.allbinary.game.ag.layer.hud.basic.NumberStringHudFactory'] = NumberStringHudFactory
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
BasicHudFactory = java_lazy('org.allbinary.game.graphics.hud.BasicHudFactory')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
NumberStringHud = java_lazy('org.allbinary.game.ag.layer.hud.basic.NumberStringHud')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
NumberStringHudFactory.__index = NumberStringHudFactory
NumberStringHudFactory.className = 'NumberStringHudFactory'
NumberStringHudFactory.javaClassName = 'org.allbinary.game.ag.layer.hud.basic.NumberStringHudFactory'
NumberStringHudFactory._init_fields = =>
  self.NULL_NUMBER_STRING_HUD = self\createHud()
  return
NumberStringHudFactory._jinit = (self) ->
  NumberStringHudFactory._init_fields(self)
  return self
NumberStringHudFactory.new = ->
  return NumberStringHudFactory._jinit(setmetatable({}, NumberStringHudFactory))
NumberStringHudFactory.getInstance = ->
  if rawequal(NumberStringHudFactory.instance_f, NullUtil.getInstance())
    NumberStringHudFactory.instance_f = NumberStringHudFactory.new()
  return NumberStringHudFactory.instance_f
NumberStringHudFactory.createHud = =>
  jm_fn_4 = ->
    do
      return '__jreturn', NumberStringHud.new(StringUtil.getInstance().EMPTY_STRING, 9, BasicHudFactory.getInstance().ABSOLUTE, 1, 0, BasicColorFactory.getInstance().NULL_COLOR)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    logUtil = LogUtil.getInstance()
    commonStrings = CommonStrings.getInstance()
    logUtil\put(commonStrings.EXCEPTION, self, commonStrings.CONSTRUCTOR, e)
    error(require('java.lang.RuntimeException').new(), 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
NumberStringHudFactory.instance_f = NullUtil.getInstance()
return NumberStringHudFactory

