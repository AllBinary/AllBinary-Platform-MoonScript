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
-- package org.allbinary.game.combat.destroy.event
DestroyEventFactory = {}
package.loaded['org.allbinary.game.combat.destroy.event.DestroyEventFactory'] = DestroyEventFactory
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
AllBinaryGameCanvas = java_lazy('org.allbinary.game.displayable.canvas.AllBinaryGameCanvas')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
AllBinaryEventObjectFactoryInterface = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObjectFactoryInterface')
DestroyedEvent = java_lazy('org.allbinary.game.combat.destroy.event.DestroyedEvent')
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
DestroyEventFactory.__index = DestroyEventFactory
DestroyEventFactory.className = 'DestroyEventFactory'
DestroyEventFactory.javaClassName = 'org.allbinary.game.combat.destroy.event.DestroyEventFactory'
DestroyEventFactory.java_implements = ' AllBinaryEventObjectFactoryInterface '
DestroyEventFactory.java_interfaces = ->
  return {AllBinaryEventObjectFactoryInterface}
DestroyEventFactory._init_fields = =>
  if self.combatGameCanvas == nil
    self.combatGameCanvas = nil
  return
DestroyEventFactory._jinit = (self, combatGameCanvas) ->
  DestroyEventFactory._init_fields(self)
  self.combatGameCanvas = combatGameCanvas
  return self
DestroyEventFactory.new = (...) ->
  self = setmetatable({}, DestroyEventFactory)
  DestroyEventFactory._jinit(self, ...)
  return self
DestroyEventFactory.getInstance = =>
  return DestroyedEvent.new(self.combatGameCanvas)
return DestroyEventFactory

