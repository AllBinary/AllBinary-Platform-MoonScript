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
PlayerComposite.__index = PlayerComposite
PlayerComposite.className = 'PlayerComposite'
PlayerComposite.javaClassName = 'org.allbinary.media.audio.PlayerComposite'
PlayerComposite.java_implements = ' Controllable Player '
PlayerComposite.java_interfaces = ->
  return {Controllable, Player}
PlayerComposite._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.player == nil
    self.player = nil
  self.timeElapsedHelper = TimeDelayHelper.new(0)
  self.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
  return
PlayerComposite._jinit = (self, player, repeatTime) ->
  PlayerComposite._init_fields(self)
  self.player = player
  self.timeElapsedHelper.delay = repeatTime
  return self
PlayerComposite.new = (...) ->
  self = setmetatable({}, PlayerComposite)
  PlayerComposite._jinit(self, ...)
  return self
PlayerComposite.addPlayerListener = (playerListener) =>
  self.player\addPlayerListener(playerListener)
  return
PlayerComposite.removePlayerListener = (playerListener) =>
  self.player\removePlayerListener(playerListener)
  return
PlayerComposite.close = =>
  self.player\close()
  return
PlayerComposite.deallocate = =>
  self.player\deallocate()
  return
PlayerComposite.getContentType = =>
  return self.player\getContentType()
PlayerComposite.getDuration = =>
  return self.player\getDuration()
PlayerComposite.getMediaTime = =>
  return self.player\getMediaTime()
PlayerComposite.getTimeBase = =>
  return (self.player)\getTimeBase()
PlayerComposite.setTimeBase = (timeBase) =>
  (self.player)\setTimeBase(timeBase)
  return
PlayerComposite.prefetch = =>
  jm_fn_4 = ->
    self.player\prefetch()
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'prefetch', e)
  return
PlayerComposite.realize = =>
  jm_fn_5 = ->
    self.player\realize()
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'realize', e)
  return
PlayerComposite.getState = =>
  return self.player\getState()
PlayerComposite.setLoopCount = (count) =>
  self.player\setLoopCount(count)
  return
PlayerComposite.setMediaTime = (now) =>
  jm_fn_6 = ->
    do
      return '__jreturn', self.player\setMediaTime(now)
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'setMediaTime', e)
    return -1
  if try_ok and try_error == '__jreturn'
    return try_value
  return
PlayerComposite.start = =>
  jm_fn_7 = ->
    if self.timeElapsedHelper\isTime(self.gameTickTimeDelayHelper.startTime)
      self.player\start()
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.START_METHOD_NAME, e)
  return
PlayerComposite.stop = =>
  jm_fn_8 = ->
    self.player\stop()
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'stop', e)
  return
PlayerComposite.getControl = (controlType) =>
  return self.player\getControl(controlType)
PlayerComposite.getControls = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
PlayerComposite.setVolume = (leftVolume, rightVolume) =>
  controllable2 = (self.player)
  controllable2\setVolume(leftVolume, rightVolume)
  return
PlayerComposite.getPlayerP = =>
  return self.player
return PlayerComposite

