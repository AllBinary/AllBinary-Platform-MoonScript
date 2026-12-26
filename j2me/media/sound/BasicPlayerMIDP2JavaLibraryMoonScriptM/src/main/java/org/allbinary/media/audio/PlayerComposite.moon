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
PlayerComposite = {}
package.loaded['org.allbinary.media.audio.PlayerComposite'] = PlayerComposite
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
Controllable = java_lazy('javax.microedition.media.Controllable')
MediaException = java_lazy('javax.microedition.media.MediaException')
Player = java_lazy('javax.microedition.media.Player')
PlayerListener = java_lazy('javax.microedition.media.PlayerListener')
TimeBase = java_lazy('javax.microedition.media.TimeBase')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
GameTickTimeDelayHelper = java_lazy('org.allbinary.time.GameTickTimeDelayHelper')
GameTickTimeDelayHelperFactory = java_lazy('org.allbinary.time.GameTickTimeDelayHelperFactory')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
Controllable2 = java_lazy('org.allbinary.media.audio.Controllable2')
TimeBaseInterface = java_lazy('org.allbinary.media.audio.TimeBaseInterface')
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
PlayerComposite.__index = PlayerComposite
PlayerComposite.className = 'PlayerComposite'
PlayerComposite.javaClassName = 'org.allbinary.media.audio.PlayerComposite'
PlayerComposite.java_implements = ' Controllable Player '
PlayerComposite.java_interfaces = ->
  return {Controllable, Player}
PlayerComposite._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pPlayerComposite = CommonStrings.getInstance()
  if self.player_pPlayerComposite == nil
    self.player_pPlayerComposite = nil
  self.timeElapsedHelper_pPlayerComposite = TimeDelayHelper.new(0)
  self.gameTickTimeDelayHelper_pPlayerComposite = GameTickTimeDelayHelperFactory.getInstance()
  return
PlayerComposite._jinit = (self, player, repeatTime) ->
  PlayerComposite._init_fields(self)
  self.player_pPlayerComposite = player
  self.timeElapsedHelper_pPlayerComposite.delay = repeatTime
  return self
PlayerComposite.new = (...) ->
  self = setmetatable({}, PlayerComposite)
  PlayerComposite._jinit(self, ...)
  return self
PlayerComposite.addPlayerListener = (playerListener) =>
  self.player_pPlayerComposite\addPlayerListener(playerListener)
  return
PlayerComposite.removePlayerListener = (playerListener) =>
  self.player_pPlayerComposite\removePlayerListener(playerListener)
  return
PlayerComposite.close = =>
  self.player_pPlayerComposite\close()
  return
PlayerComposite.deallocate = =>
  self.player_pPlayerComposite\deallocate()
  return
PlayerComposite.getContentType = =>
  return self.player_pPlayerComposite\getContentType()
PlayerComposite.getDuration = =>
  return self.player_pPlayerComposite\getDuration()
PlayerComposite.getMediaTime = =>
  return self.player_pPlayerComposite\getMediaTime()
PlayerComposite.getTimeBase = =>
  return (self.player_pPlayerComposite)\getTimeBase()
PlayerComposite.setTimeBase = (timeBase) =>
  (self.player_pPlayerComposite)\setTimeBase(timeBase)
  return
PlayerComposite.prefetch = =>
  jm_fn_4 = ->
    self.player_pPlayerComposite\prefetch()
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pPlayerComposite.EXCEPTION, self, 'prefetch', e)
  if not try_ok
    error(try_error, 0)
  return
PlayerComposite.realize = =>
  jm_fn_5 = ->
    self.player_pPlayerComposite\realize()
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pPlayerComposite.EXCEPTION, self, 'realize', e)
  if not try_ok
    error(try_error, 0)
  return
PlayerComposite.getState = =>
  return self.player_pPlayerComposite\getState()
PlayerComposite.setLoopCount = (count) =>
  self.player_pPlayerComposite\setLoopCount(count)
  return
PlayerComposite.setMediaTime = (now) =>
  jm_fn_6 = ->
    do
      return '__jreturn', self.player_pPlayerComposite\setMediaTime(now)
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pPlayerComposite.EXCEPTION, self, 'setMediaTime', e)
      return -(1)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
PlayerComposite.start = =>
  jm_fn_7 = ->
    if self.timeElapsedHelper_pPlayerComposite\isTime(self.gameTickTimeDelayHelper_pPlayerComposite.startTime)
      self.player_pPlayerComposite\start()
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pPlayerComposite.EXCEPTION, self, self.commonStrings_pPlayerComposite.START_METHOD_NAME, e)
  if not try_ok
    error(try_error, 0)
  return
PlayerComposite.stop = =>
  jm_fn_8 = ->
    self.player_pPlayerComposite\stop()
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pPlayerComposite.EXCEPTION, self, 'stop', e)
  if not try_ok
    error(try_error, 0)
  return
PlayerComposite.getControl = (controlType) =>
  return self.player_pPlayerComposite\getControl(controlType)
PlayerComposite.getControls = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
PlayerComposite.setVolume = (leftVolume, rightVolume) =>
  controllable2 = (self.player_pPlayerComposite)
  controllable2\setVolume(leftVolume, rightVolume)
  return
PlayerComposite.getPlayerP = =>
  return self.player_pPlayerComposite
return PlayerComposite

