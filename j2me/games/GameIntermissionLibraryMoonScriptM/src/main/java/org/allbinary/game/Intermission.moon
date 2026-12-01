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
-- package org.allbinary.game
Intermission = {}
package.loaded['org.allbinary.game.Intermission'] = Intermission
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
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
IntermissionInterface = require('org.allbinary.game.IntermissionInterface')
IntermissionEnableListenerInterface = java_lazy('org.allbinary.game.IntermissionEnableListenerInterface')
NullIntermissionEnableListener = java_lazy('org.allbinary.game.NullIntermissionEnableListener')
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
Intermission.__index = Intermission
Intermission.className = 'Intermission'
Intermission.javaClassName = 'org.allbinary.game.Intermission'
Intermission.java_implements = ' IntermissionInterface '
Intermission.java_interfaces = ->
  return {IntermissionInterface}
Intermission._init_fields = =>
  if self.enabled == nil
    self.enabled = false
  self.timeElapsedHelper = TimeDelayHelper.new(0)
  self.intermissionEnableListener = NullIntermissionEnableListener.getInstance()
  return
Intermission._jinit = (self) ->
  Intermission._init_fields(self)
  return self
Intermission.new = (...) ->
  self = setmetatable({}, Intermission)
  Intermission._jinit(self, ...)
  return self
Intermission.setListener = (enableListener) =>
  self.intermissionEnableListener = enableListener
  return
Intermission.getTimeDelayHelper = =>
  return self.timeElapsedHelper
Intermission.setEnabled = (enabled) =>
  self.enabled = enabled
  if self\isEnabled()
    self\getTimeDelayHelper()\setStartTimeTNT()
  self.intermissionEnableListener\notifyIntermission(enabled)
  return
Intermission.isEnabled = =>
  return self.enabled
return Intermission

