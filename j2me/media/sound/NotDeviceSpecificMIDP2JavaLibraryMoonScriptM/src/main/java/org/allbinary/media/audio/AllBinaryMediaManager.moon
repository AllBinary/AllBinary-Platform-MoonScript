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
InputStream = java_lazy('java.io.InputStream')
Manager = java_lazy('javax.microedition.media.Manager')
MediaException = java_lazy('javax.microedition.media.MediaException')
Player = java_lazy('javax.microedition.media.Player')
MIDPUtil = java_lazy('org.allbinary.MIDPUtil')
TsUtil = java_lazy('org.allbinary.TsUtil')
AudioContentTypeDataFactory = java_lazy('org.allbinary.audio.AudioContentTypeDataFactory')
ResourceUtil = java_lazy('org.allbinary.data.resource.ResourceUtil')
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
GameFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.GameFeatureFactory')
ProgressCanvasFactory = java_lazy('org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
NoPlayer = java_lazy('org.allbinary.media.audio.NoPlayer')
Sounds = java_lazy('org.allbinary.media.audio.Sounds')
SoundsFactoryInterface = java_lazy('org.allbinary.media.audio.SoundsFactoryInterface')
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
  if Features.getInstance()\isFeature(GameFeatureFactory.getInstance().SOUND)
    if rawequal(TsUtil.getInstance()\compareTo(resource, Manager.TONE_DEVICE_LOCATOR), 0)
      return Manager.createPlayer(resource)
    else
      inputStream = ResourceUtil.getInstance()\getResourceAsStream(resource)
      return MIDPUtil.getInstance()\createPlayerFromInputStream(inputStream, AudioContentTypeDataFactory.getInstance().MIME_AUDIO_WAV\getName())
  else
    return NoPlayer.NO_PLAYER
  return
AllBinaryMediaManager.playTone = (frequency, time, volume) ->
  if Features.getInstance()\isFeature(GameFeatureFactory.getInstance().SOUND)
    Manager.playTone(frequency, time, volume)
  return
AllBinaryMediaManager.THIS = 'AllBinaryMediaManagerNoMIPD2'
return AllBinaryMediaManager

