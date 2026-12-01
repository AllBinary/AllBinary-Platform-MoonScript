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
BasicPlayer = {}
package.loaded['org.allbinary.media.audio.BasicPlayer'] = BasicPlayer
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
Control = java_lazy('javax.microedition.media.Control')
MediaException = java_lazy('javax.microedition.media.MediaException')
Player = java_lazy('javax.microedition.media.Player')
PlayerListener = java_lazy('javax.microedition.media.PlayerListener')
TimeBase = java_lazy('javax.microedition.media.TimeBase')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
TimeBaseInterface = require('org.allbinary.media.audio.TimeBaseInterface')
Controllable2 = require('org.allbinary.media.audio.Controllable2')
NullControl = java_lazy('org.allbinary.media.audio.NullControl')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
BasicPlayer.__index = BasicPlayer
BasicPlayer.className = 'BasicPlayer'
BasicPlayer.javaClassName = 'org.allbinary.media.audio.BasicPlayer'
BasicPlayer.java_implements = ' Player TimeBaseInterface Controllable2 '
BasicPlayer.java_interfaces = ->
  return {Player, TimeBaseInterface, Controllable2}
BasicPlayer._init_fields = =>
  self.listenersList = BasicArrayListD.new()
  if self.timeBase == nil
    self.timeBase = nil
  if self.stateP == nil
    self.stateP = 0
  if self.loopCountP == nil
    self.loopCountP = 0
  return
BasicPlayer._jinit = (self) ->
  BasicPlayer._init_fields(self)
  self\setLoopCount(0)
  self\setState(Player.UNREALIZED)
  return self
BasicPlayer.new = (...) ->
  self = setmetatable({}, BasicPlayer)
  BasicPlayer._jinit(self, ...)
  return self
BasicPlayer.getContentType = =>
  return StringUtil.getInstance().EMPTY_STRING
BasicPlayer.getControl = (controlType) =>
  return NullControl.new()
BasicPlayer.getControls = =>
  return java_new_array(nil, 0)
BasicPlayer.close = =>
  return
BasicPlayer.addPlayerListener = (playerListener) =>
  if not (self.listenersList\contains(playerListener))
    self.listenersList\add(playerListener)
  return
BasicPlayer.removePlayerListener = (playerListener) =>
  self.listenersList\remove(playerListener)
  return
BasicPlayer.getState = =>
  return self.stateP
BasicPlayer.setState = (state) =>
  self.stateP = state
  return
BasicPlayer.getDuration = =>
  return 0
BasicPlayer.getMediaTime = =>
  return 0
BasicPlayer.getTimeBase = =>
  return self.timeBase
BasicPlayer.setTimeBase = (timeBase) =>
  self.timeBase = timeBase
  return
BasicPlayer.deallocate = =>
  return
BasicPlayer.prefetch = =>
  return
BasicPlayer.realize = =>
  return
BasicPlayer.setLoopCount = (count) =>
  self.loopCountP = count
  return
BasicPlayer.getLoopCount = =>
  return self.loopCountP
BasicPlayer.setMediaTime = (now) =>
  return 0
BasicPlayer.start = =>
  self\setState(Player.STARTED)
  return
BasicPlayer.stop = =>
  self\setState(Player.PREFETCHED)
  return
BasicPlayer.setVolume = (leftVolume, rightVolume) =>
  return
BasicPlayer.CONTROL_TYPE = 'ToneControl'
return BasicPlayer

