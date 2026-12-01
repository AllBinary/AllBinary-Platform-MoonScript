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
-- package org.allbinary.audio
AudioContentTypeDataFactory = {}
package.loaded['org.allbinary.audio.AudioContentTypeDataFactory'] = AudioContentTypeDataFactory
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
AudioContentTypeData = java_lazy('org.allbinary.audio.AudioContentTypeData')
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
AudioContentTypeDataFactory.__index = AudioContentTypeDataFactory
AudioContentTypeDataFactory.className = 'AudioContentTypeDataFactory'
AudioContentTypeDataFactory.javaClassName = 'org.allbinary.audio.AudioContentTypeDataFactory'
AudioContentTypeDataFactory._init_fields = =>
  self.MIME_AUDIO_TONE = AudioContentTypeData.new('audio/x-tone-seq')
  self.MIME_AUDIO_AMR = AudioContentTypeData.new('audio/amr')
  self.MIME_AUDIO_AMR_WB = AudioContentTypeData.new('audio/amr-wb')
  self.MIME_AUDIO_WAV = AudioContentTypeData.new('audio/x-wav')
  self.MIME_AUDIO_MIDI = AudioContentTypeData.new('audio/midi')
  self.MIME_AUDIO_SP_MIDI = AudioContentTypeData.new('audio/sp-midi')
  return
AudioContentTypeDataFactory.getInstance = ->
  return AudioContentTypeDataFactory.instance_f
AudioContentTypeDataFactory._jinit = (self) ->
  AudioContentTypeDataFactory._init_fields(self)
  return self
AudioContentTypeDataFactory.new = (...) ->
  self = setmetatable({}, AudioContentTypeDataFactory)
  AudioContentTypeDataFactory._jinit(self, ...)
  return self
AudioContentTypeDataFactory.instance_f = AudioContentTypeDataFactory.new()
return AudioContentTypeDataFactory

