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
-- package org.allbinary.game.input.mapping.event
NullInputMappingEventListener = {}
package.loaded['org.allbinary.game.input.mapping.event.NullInputMappingEventListener'] = NullInputMappingEventListener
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
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
InputMappingEventListenerInterface = require('org.allbinary.game.input.mapping.event.InputMappingEventListenerInterface')
InputMappingEvent = java_lazy('org.allbinary.game.input.mapping.event.InputMappingEvent')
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
NullInputMappingEventListener.__index = NullInputMappingEventListener
NullInputMappingEventListener.className = 'NullInputMappingEventListener'
NullInputMappingEventListener.javaClassName = 'org.allbinary.game.input.mapping.event.NullInputMappingEventListener'
NullInputMappingEventListener.java_implements = ' InputMappingEventListenerInterface '
NullInputMappingEventListener.java_interfaces = ->
  return {InputMappingEventListenerInterface}
NullInputMappingEventListener._jinit = (self) ->
  return self
NullInputMappingEventListener.new = ->
  return NullInputMappingEventListener._jinit(setmetatable({}, NullInputMappingEventListener))
NullInputMappingEventListener.onInputMappingEvent = (inputMappingEvent) =>
  return
NullInputMappingEventListener.onEvent = (eventObject) =>
  return
NullInputMappingEventListener.NULL_INPUT_MAPPING_EVENT_LISTENER = NullInputMappingEventListener.new()
return NullInputMappingEventListener

