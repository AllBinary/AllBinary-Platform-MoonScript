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
AllBinaryMediaManager = {}
package.loaded['org.allbinary.media.audio.AllBinaryMediaManager'] = AllBinaryMediaManager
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
BufferedInputStream = java_lazy('java.io.BufferedInputStream')
ByteArrayInputStream = java_lazy('java.io.ByteArrayInputStream')
IOException = java_lazy('java.io.IOException')
InputStream = java_lazy('java.io.InputStream')
Manager = java_lazy('javax.microedition.media.Manager')
MediaException = java_lazy('javax.microedition.media.MediaException')
Player = java_lazy('javax.microedition.media.Player')
TsUtil = java_lazy('org.allbinary.TsUtil')
AudioContentTypeDataFactory = java_lazy('org.allbinary.audio.AudioContentTypeDataFactory')
ResourceUtil = java_lazy('org.allbinary.data.resource.ResourceUtil')
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
GameFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.GameFeatureFactory')
ProgressCanvasFactory = java_lazy('org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
NoPlayer = java_lazy('org.allbinary.media.audio.NoPlayer')
PCClipWavPlayer = java_lazy('org.allbinary.media.audio.PCClipWavPlayer')
Sounds = java_lazy('org.allbinary.media.audio.Sounds')
SoundsFactoryInterface = java_lazy('org.allbinary.media.audio.SoundsFactoryInterface')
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
AllBinaryMediaManager.__index = AllBinaryMediaManager
AllBinaryMediaManager.className = 'AllBinaryMediaManager'
AllBinaryMediaManager.javaClassName = 'org.allbinary.media.audio.AllBinaryMediaManager'
AllBinaryMediaManager._jinit = (self) ->
  return self
AllBinaryMediaManager.new = (...) ->
  self = setmetatable({}, AllBinaryMediaManager)
  AllBinaryMediaManager._jinit(self, ...)
  return self
AllBinaryMediaManager.isMuted = ->
  return false
AllBinaryMediaManager.setMuted = (aMuted) ->
  return
AllBinaryMediaManager.update = ->
  return true
AllBinaryMediaManager.init = (soundsFactoryInterface) ->
  logUtil = LogUtil.getInstance()
  commonString = CommonStrings.getInstance()
  logUtil\putF(commonString.START, AllBinaryMediaManager.THIS, commonString.INIT)
  ProgressCanvasFactory.getInstance()\addNormalPortion(50, 'Media Manager')
  Sounds.new(soundsFactoryInterface)\init()
  return
AllBinaryMediaManager.shutdown = (soundsFactoryInterface) ->
  Sounds.new(soundsFactoryInterface)\stopAll()
  Sounds.new(soundsFactoryInterface)\closeAll()
  TsUtil.getInstance()\gc()
  return
AllBinaryMediaManager.createPlayer = (resource) ->
  if (not rawequal(resource, nil)) and (not rawequal(Manager.TONE_DEVICE_LOCATOR, nil)) and (string.sub(resource, 1, #Manager.TONE_DEVICE_LOCATOR) == Manager.TONE_DEVICE_LOCATOR)
    return AllBinaryMediaManager.createPlayerFromInputStream(ByteArrayInputStream.new(NullUtil.getInstance().NULL_BYTE_ARRAY), AudioContentTypeDataFactory.getInstance().MIME_AUDIO_TONE\getName())
  elseif Features.getInstance()\isFeature(GameFeatureFactory.getInstance().SOUND)
    jm_fn_4 = ->
      inputStream = ResourceUtil.getInstance()\getResourceAsStream(resource)
      bufferedInputStream = BufferedInputStream.new(inputStream)
      do
        return '__jreturn', PCClipWavPlayer.new(bufferedInputStream)
      return
    try_ok, try_error, try_value = pcall(jm_fn_4)
    if not try_ok
      e = try_error
      if type(e) != 'table'
        e = require('java.lang.RuntimeException').new(tostring(e))
      logUtil = LogUtil.getInstance()
      commonString = CommonStrings.getInstance()
      logUtil\put(commonString.EXCEPTION, AllBinaryMediaManager.THIS, AllBinaryMediaManager.CREATE_PLAYER, e)
      return NoPlayer.NO_PLAYER
    if try_ok and try_error == '__jreturn'
      return try_value
  else
    return NoPlayer.NO_PLAYER
  return
AllBinaryMediaManager.createPlayerFromInputStream = (stream, type) ->
  error(java_exception('MediaException', 'No Impl'), 0)
  return
AllBinaryMediaManager.playTone = (frequency, time, volume) ->
  error(java_exception('MediaException', 'No Impl'), 0)
  return
AllBinaryMediaManager.isInitialized = ->
  return true
AllBinaryMediaManager.THIS = 'AllBinaryMediaManagerPC'
AllBinaryMediaManager.CREATE_PLAYER = 'createPlayer'
return AllBinaryMediaManager

