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
IOException = java_lazy('java.io.IOException')
InputStream = java_lazy('java.io.InputStream')
MediaException = java_lazy('javax.microedition.media.MediaException')
Player = java_lazy('javax.microedition.media.Player')
TsUtil = java_lazy('org.allbinary.TsUtil')
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
GameFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.GameFeatureFactory')
ProgressCanvasFactory = java_lazy('org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory')
ABSystemWrapper = java_lazy('org.allbinary.logic.ABSystemWrapper')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
AndroidMediaPlayerWrapper = java_lazy('org.allbinary.media.audio.AndroidMediaPlayerWrapper')
MediaPlayerUtil = java_lazy('org.allbinary.media.audio.MediaPlayerUtil')
NoPlayer = java_lazy('org.allbinary.media.audio.NoPlayer')
PlayerComposite = java_lazy('org.allbinary.media.audio.PlayerComposite')
Sound = java_lazy('org.allbinary.media.audio.Sound')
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
local java_instanceof_interface
java_instanceof_interface = (interface, wanted, depth) ->
  interface = java_real(interface)
  if interface == wanted
    return true
  if type(interface) != 'table' or depth > 32
    return false
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_instanceof_interface(each, wanted, depth + 1)
        return true
  return false
local java_instanceof
java_instanceof = (object, class_jm) ->
  class_jm = java_real(class_jm)
  metatable = getmetatable(object)
  while metatable
    if metatable == class_jm
      return true
    interfaces = rawget(metatable, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_instanceof_interface(each, class_jm, 0)
          return true
    parent = getmetatable(metatable)
    metatable = parent and java_real(parent.__index)
  return false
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
  AllBinaryMediaManager.shutdown(soundsFactoryInterface)
  ProgressCanvasFactory.getInstance()\addNormalPortion(50, 'Media Manager')
  TsUtil.getInstance()\gc()
  Sounds.new(soundsFactoryInterface)\init()
  logUtil\putF(commonString.END, AllBinaryMediaManager.THIS, commonString.INIT)
  return
AllBinaryMediaManager.shutdown = (soundsFactoryInterface) ->
  logUtil = LogUtil.getInstance()
  commonString = CommonStrings.getInstance()
  logUtil\putF(commonString.START, AllBinaryMediaManager.THIS, 'shutdown')
  if soundsFactoryInterface\isInitialized()
    Sounds.new(soundsFactoryInterface)\stopAll()
    soundInterfaceArray = soundsFactoryInterface\getSoundInterfaceArray()
    player = nil
    player2 = nil
    androidMediaPlayerWrapper = nil
    for i = 0, (soundInterfaceArray.n or (#soundInterfaceArray)) - 1
      if not rawequal(soundInterfaceArray[i + 1], nil)
        player = soundInterfaceArray[i + 1]\getPlayerP()
        if not rawequal(player, nil)
          player2 = (player)\getPlayerP()
          if java_instanceof(player2, AndroidMediaPlayerWrapper)
            androidMediaPlayerWrapper = player2
            MediaPlayerUtil.getInstance()\waitForMediaPlayer(androidMediaPlayerWrapper\getMediaPlayer())
          else
            error(require('java.lang.Exception').new('Unknown Property Player: ' .. require('allbinary_java').to_string((require('allbinary_java').get_class(player).javaClassName or require('allbinary_java').get_class(player).className))), 0)
    Sounds.new(soundsFactoryInterface)\closeAll()
    TsUtil.getInstance()\gc()
    soundsFactoryInterface\setInitialized(false)
    AllBinaryMediaManager.mostUsedTotal = 0
  logUtil\putF(commonString.START, AllBinaryMediaManager.THIS, 'shutdown')
  return
AllBinaryMediaManager.createPlayer = (resource) ->
  AllBinaryMediaManager.mostUsedTotal = (((AllBinaryMediaManager.mostUsedTotal + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  logUtil = LogUtil.getInstance()
  if Features.getInstance()\isFeature(GameFeatureFactory.getInstance().SOUND)
    jm_fn_4 = ->
      do
        return '__jreturn', AndroidMediaPlayerWrapper.new(resource)
      return
    try_ok, try_error, try_value = pcall(jm_fn_4)
    if not try_ok
      try_error = require('allbinary_java').throwable(try_error)
      if require('allbinary_java').catches(try_error, 'Exception')
        try_ok = true
        e = try_error
        logUtil\put('Could not create AndroidMediaPlayerWrapper using NoPlayer at ' .. require('allbinary_java').to_string(CommonLabels.getInstance().TOTAL_LABEL) .. require('allbinary_java').to_string(AllBinaryMediaManager.mostUsedTotal), AllBinaryMediaManager.THIS, 'createPlayer', e)
        return NoPlayer.NO_PLAYER
    if not try_ok
      error(try_error, 0)
    if try_ok and try_error == '__jreturn'
      return try_value
  else
    return NoPlayer.NO_PLAYER
  return
AllBinaryMediaManager.createPlayerFromInputStream = (stream, type) ->
  error(java_exception('MediaException', 'No Input Stream Player'), 0)
  return
AllBinaryMediaManager.playTone = (frequency, time, volume) ->
  error(java_exception('MediaException', 'No Tone Player'), 0)
  return
AllBinaryMediaManager.isInitialized = ->
  return true
AllBinaryMediaManager.THIS = 'AllBinaryMediaManagerAndroid'
AllBinaryMediaManager.mostUsedTotal = 0
return AllBinaryMediaManager

