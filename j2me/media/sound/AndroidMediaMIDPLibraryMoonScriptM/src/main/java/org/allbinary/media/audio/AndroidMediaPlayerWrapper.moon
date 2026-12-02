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
AndroidMediaPlayerWrapper = {}
package.loaded['org.allbinary.media.audio.AndroidMediaPlayerWrapper'] = AndroidMediaPlayerWrapper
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
MediaException = java_lazy('javax.microedition.media.MediaException')
Player = java_lazy('javax.microedition.media.Player')
PlayerListener = java_lazy('javax.microedition.media.PlayerListener')
MediaPlayer = java_lazy('android.media.MediaPlayer')
NullAndroidCanvas = java_lazy('org.allbinary.android.NullAndroidCanvas')
ResourceUtil = java_lazy('org.allbinary.data.resource.ResourceUtil')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
BasicPlayer = require('org.allbinary.media.audio.BasicPlayer')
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
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
local java_super_init
java_super_init = (base, self, ...) ->
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  typed = (self, ...) ->
    if test == nil or test(...)
      return override(self, ...)
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return override(self, ...)
    return inherited(self, ...)
  class_jm[mangled] = typed
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
local java_super
java_super = (class_jm, name, count) ->
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method != nil
      return method
    method = rawget(current, name)
    if method != nil and method != rawget(current, name .. '__jdispatcher')
      return method
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  return class_jm[name]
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
AndroidMediaPlayerWrapper.__index = AndroidMediaPlayerWrapper
AndroidMediaPlayerWrapper.className = 'AndroidMediaPlayerWrapper'
AndroidMediaPlayerWrapper.javaClassName = 'org.allbinary.media.audio.AndroidMediaPlayerWrapper'
setmetatable(AndroidMediaPlayerWrapper, {__index: BasicPlayer})
AndroidMediaPlayerWrapper._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.mediaPlayer = NullAndroidCanvas.NULL_MEDIA_PLAYER
  return
AndroidMediaPlayerWrapper.createPlayerWrapper = ->
  jm_fn_4 = ->
    do
      return '__jreturn', AndroidMediaPlayerWrapper.new(StringUtil.getInstance().EMPTY_STRING)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error(require('java.lang.RuntimeException').new(), 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
AndroidMediaPlayerWrapper._jinit = (self, resource) ->
  java_super_init(BasicPlayer, self)
  AndroidMediaPlayerWrapper._init_fields(self)
  jm_fn_5 = ->
    if rawequal(resource, StringUtil.getInstance().EMPTY_STRING)
      nil
    else
      resourceUtil = ResourceUtil.getInstance()
      mediaPlayer = MediaPlayer.create(resourceUtil\getContext(), require('allbinary_java').number_value(resourceUtil\getResourceId(resource), 'intValue'))
      if rawequal(mediaPlayer, nil)
        error(require('java.lang.Exception').new(tostring(StringMaker.new()\append('Failed to create media player for: ')\append(resource)\append(' with id: ')\append(tostring(resourceUtil\getResourceId(resource))))), 0)
      self\setMediaPlayer(mediaPlayer)
      self.mediaPlayer\setLooping(false)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(require('allbinary_java').to_string(self.commonStrings.EXCEPTION_LABEL) .. require('allbinary_java').to_string(resource), self, self.commonStrings.CONSTRUCTOR, e)
    error(e, 0)
  return self
AndroidMediaPlayerWrapper.new = (...) ->
  self = setmetatable({}, AndroidMediaPlayerWrapper)
  AndroidMediaPlayerWrapper._jinit(self, ...)
  return self
AndroidMediaPlayerWrapper.setLoopCount = (count) =>
  java_super(BasicPlayer, 'setLoopCount', 1)(self, count)
  if (not rawequal(self.mediaPlayer, NullAndroidCanvas.NULL_MEDIA_PLAYER)) and (not rawequal(self.mediaPlayer, nil))
    if rawequal(count, 0)
      self.mediaPlayer\setLooping(false)
    else
      nil
  return
do
  jm_fn_6 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AndroidMediaPlayerWrapper, 'setLoopCount', 1, jm_fn_6)
AndroidMediaPlayerWrapper.addPlayerListener = (playerListener) =>
  java_super(BasicPlayer, 'addPlayerListener', 1)(self, playerListener)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PlayerListener'))
  java_overload(AndroidMediaPlayerWrapper, 'addPlayerListener', 1, jm_fn_7)
AndroidMediaPlayerWrapper.removePlayerListener = (playerListener) =>
  java_super(BasicPlayer, 'removePlayerListener', 1)(self, playerListener)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PlayerListener'))
  java_overload(AndroidMediaPlayerWrapper, 'removePlayerListener', 1, jm_fn_8)
AndroidMediaPlayerWrapper.getState = =>
  if self.mediaPlayer\isPlaying()
    return Player.STARTED
  else
    return Player.PREFETCHED
  return
java_overload(AndroidMediaPlayerWrapper, 'getState', 0)
AndroidMediaPlayerWrapper.close = =>
  jm_fn_9 = ->
    self.mediaPlayer\release()
    self.mediaPlayer = NullAndroidCanvas.NULL_MEDIA_PLAYER
    return
  try_ok, try_error, try_value = pcall(jm_fn_9)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.CLOSE, e)
  return
java_overload(AndroidMediaPlayerWrapper, 'close', 0)
AndroidMediaPlayerWrapper.start = =>
  jm_fn_10 = ->
    if self.mediaPlayer\isPlaying()
      self.mediaPlayer\pause()
      self.mediaPlayer\seekTo(0)
    self.mediaPlayer\start()
    java_super(BasicPlayer, 'start', 0)(self)
    return
  try_ok, try_error, try_value = pcall(jm_fn_10)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.START_METHOD_NAME, e)
  return
java_overload(AndroidMediaPlayerWrapper, 'start', 0)
AndroidMediaPlayerWrapper.stop = =>
  jm_fn_11 = ->
    self.mediaPlayer\stop()
    self.mediaPlayer\prepare()
    java_super(BasicPlayer, 'stop', 0)(self)
    return
  try_ok, try_error, try_value = pcall(jm_fn_11)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'stop', e)
  return
java_overload(AndroidMediaPlayerWrapper, 'stop', 0)
AndroidMediaPlayerWrapper.update = (event) =>
  self.logUtil\putF(require('allbinary_java').to_string('LineEvent: ') .. require('allbinary_java').to_string(event), self, self.commonStrings.UPDATE)
  size = self.listenersList\size()
  for index = 0, size - 1
    listener = self.listenersList.objectArray[index + 1]
    listener\playerUpdate(self, event, NullUtil.getInstance().NULL_OBJECT)
  return
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(AndroidMediaPlayerWrapper, 'update', 1, jm_fn_12)
AndroidMediaPlayerWrapper.setVolume = (leftVolume, rightVolume) =>
  self.mediaPlayer\setVolume(((leftVolume + 0.0)) / 100.0, ((rightVolume + 0.0)) / 100.0)
  return
do
  jm_fn_13 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(AndroidMediaPlayerWrapper, 'setVolume', 2, jm_fn_13)
AndroidMediaPlayerWrapper.getDuration = =>
  return java_int(self.mediaPlayer\getDuration())
java_overload(AndroidMediaPlayerWrapper, 'getDuration', 0)
AndroidMediaPlayerWrapper.setMediaPlayer = (mediaPlayer) =>
  self.mediaPlayer = mediaPlayer
  return
do
  jm_fn_14 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MediaPlayer'))
  java_overload(AndroidMediaPlayerWrapper, 'setMediaPlayer', 1, jm_fn_14)
AndroidMediaPlayerWrapper.getMediaPlayer = =>
  return self.mediaPlayer
java_overload(AndroidMediaPlayerWrapper, 'getMediaPlayer', 0)
AndroidMediaPlayerWrapper.NULL_ANDROID_MEDIA_PLAYER_WRAPPER = AndroidMediaPlayerWrapper.createPlayerWrapper()
return AndroidMediaPlayerWrapper

