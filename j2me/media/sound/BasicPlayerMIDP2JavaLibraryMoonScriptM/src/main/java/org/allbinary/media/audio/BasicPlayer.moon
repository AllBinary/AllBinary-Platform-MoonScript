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
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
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
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
BasicPlayer.__index = BasicPlayer
BasicPlayer.className = 'BasicPlayer'
BasicPlayer.javaClassName = 'org.allbinary.media.audio.BasicPlayer'
BasicPlayer.java_implements = ' Player TimeBaseInterface Controllable2 '
BasicPlayer.java_interfaces = ->
  return {Player, TimeBaseInterface, Controllable2}
BasicPlayer._init_fields = =>
  self.listenersList = BasicArrayListD.new()
  if self.timeBase_pBasicPlayer == nil
    self.timeBase_pBasicPlayer = nil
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
  return self.timeBase_pBasicPlayer
BasicPlayer.setTimeBase = (timeBase) =>
  self.timeBase_pBasicPlayer = timeBase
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

