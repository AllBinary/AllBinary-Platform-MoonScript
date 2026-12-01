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
MediaPlayerUtil = {}
package.loaded['org.allbinary.media.audio.MediaPlayerUtil'] = MediaPlayerUtil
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
MediaPlayer = java_lazy('android.media.MediaPlayer')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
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
local java_sleep
java_sleep = (milliseconds) ->
  finish = os.clock() + milliseconds / 1000
  while os.clock() < finish
    nil
  return
MediaPlayerUtil.__index = MediaPlayerUtil
MediaPlayerUtil.className = 'MediaPlayerUtil'
MediaPlayerUtil.javaClassName = 'org.allbinary.media.audio.MediaPlayerUtil'
MediaPlayerUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
MediaPlayerUtil._jinit = (self) ->
  MediaPlayerUtil._init_fields(self)
  return self
MediaPlayerUtil.new = ->
  return MediaPlayerUtil._jinit(setmetatable({}, MediaPlayerUtil))
MediaPlayerUtil.getInstance = ->
  return MediaPlayerUtil.instance_f
MediaPlayerUtil.waitForMediaPlayer = (mediaPlayer) =>
  MESSAGE = 'Not Stopped Waiting'
  METHOD_NAME = 'wait'
  index = 0
  while mediaPlayer\isPlaying() and index < 50
    self.logUtil\putF(MESSAGE, self, METHOD_NAME)
    require('java.lang.Thread').sleep(100)
    index = index + 1
  return
MediaPlayerUtil.instance_f = MediaPlayerUtil.new()
return MediaPlayerUtil

