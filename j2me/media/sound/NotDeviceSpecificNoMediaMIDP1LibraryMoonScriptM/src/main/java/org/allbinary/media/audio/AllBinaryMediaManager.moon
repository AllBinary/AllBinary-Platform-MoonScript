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
InputStream = java_lazy('java.io.InputStream')
Player = java_lazy('javax.microedition.media.Player')
TsUtil = java_lazy('org.allbinary.TsUtil')
ProgressCanvasFactory = java_lazy('org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
NoPlayer = java_lazy('org.allbinary.media.audio.NoPlayer')
Sounds = java_lazy('org.allbinary.media.audio.Sounds')
SoundsFactoryInterface = java_lazy('org.allbinary.media.audio.SoundsFactoryInterface')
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
AllBinaryMediaManager.createPlayerFromInputStream = (stream, type) ->
  logUtil = LogUtil.getInstance()
  commonString = CommonStrings.getInstance()
  logUtil\putF(commonString.START, AllBinaryMediaManager.THIS, 'creatPlayer(InputStream)')
  return NoPlayer.NO_PLAYER
AllBinaryMediaManager.createPlayer = (locator) ->
  logUtil = LogUtil.getInstance()
  commonString = CommonStrings.getInstance()
  logUtil\putF(commonString.START, AllBinaryMediaManager.THIS, 'creatPlayer(locator)')
  return NoPlayer.NO_PLAYER
AllBinaryMediaManager.playTone = (frequency, time, volume) ->
  return
AllBinaryMediaManager.getSupportedContentTypes = (protocol) ->
  return StringUtil.getInstance()\getArrayInstance()
AllBinaryMediaManager.getSupportedProtocols = (content_type) ->
  return StringUtil.getInstance()\getArrayInstance()
AllBinaryMediaManager.THIS = 'AllBinaryMediaManagerNoMediaMIDP1'
return AllBinaryMediaManager

