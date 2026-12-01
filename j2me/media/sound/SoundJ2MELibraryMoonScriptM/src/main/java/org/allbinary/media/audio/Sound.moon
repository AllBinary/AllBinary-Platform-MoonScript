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
-- package org.allbinary.media.audio
Sound = {}
package.loaded['org.allbinary.media.audio.Sound'] = Sound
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
Player = java_lazy('javax.microedition.media.Player')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
SoundInterface = require('org.allbinary.media.audio.SoundInterface')
Runnable = require('java.lang.Runnable')
NoPlayer = java_lazy('org.allbinary.media.audio.NoPlayer')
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
Sound.__index = Sound
Sound.className = 'Sound'
Sound.javaClassName = 'org.allbinary.media.audio.Sound'
Sound.java_implements = ' SoundInterface Runnable '
Sound.java_interfaces = ->
  return {SoundInterface, Runnable}
Sound._init_fields = =>
  if self.resource == nil
    self.resource = nil
  self.player = NoPlayer.NO_PLAYER
  return
Sound._jinit = (self, resource) ->
  Sound._init_fields(self)
  self.resource = resource
  return self
Sound.new = (...) ->
  self = setmetatable({}, Sound)
  Sound._jinit(self, ...)
  return self
Sound.getResource = =>
  return self.resource
Sound.getPlayerP = =>
  return self.player
Sound.setPlayerP = (player) =>
  self.player = player
  return
Sound.init = =>
  return
Sound.getDuration = =>
  return -1
Sound.run = =>
  jm_fn_3 = ->
    self.player\start()
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    PreLogUtil.put(commonStrings.EXCEPTION, self, commonStrings.RUN)
  return
return Sound

