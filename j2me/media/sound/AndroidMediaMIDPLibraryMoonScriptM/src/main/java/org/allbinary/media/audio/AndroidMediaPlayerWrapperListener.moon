-- Generated Code Do Not Modify
-- package org.allbinary.media.audio
AndroidMediaPlayerWrapperListener = {}
package.loaded['org.allbinary.media.audio.AndroidMediaPlayerWrapperListener'] = AndroidMediaPlayerWrapperListener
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
PlayerListener = java_lazy('javax.microedition.media.PlayerListener')
MediaPlayer = java_lazy('android.media.MediaPlayer')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
AndroidMediaPlayerWrapper = java_lazy('org.allbinary.media.audio.AndroidMediaPlayerWrapper')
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
AndroidMediaPlayerWrapperListener.__index = AndroidMediaPlayerWrapperListener
AndroidMediaPlayerWrapperListener.className = 'AndroidMediaPlayerWrapperListener'
AndroidMediaPlayerWrapperListener.javaClassName = 'org.allbinary.media.audio.AndroidMediaPlayerWrapperListener'
MediaPlayerOnBufferingUpdateListener = {}
MediaPlayerOnBufferingUpdateListener.__index = MediaPlayerOnBufferingUpdateListener
MediaPlayerOnBufferingUpdateListener.className = 'MediaPlayerOnBufferingUpdateListener'
MediaPlayerOnBufferingUpdateListener.javaClassName = 'org.allbinary.media.audio.AndroidMediaPlayerWrapperListener$MediaPlayerOnBufferingUpdateListener'
MediaPlayerOnBufferingUpdateListener.java_implements = ' OnBufferingUpdateListener '
MediaPlayerOnBufferingUpdateListener.java_interfaces = ->
  return {OnBufferingUpdateListener}
AndroidMediaPlayerWrapperListener.MediaPlayerOnBufferingUpdateListener = MediaPlayerOnBufferingUpdateListener
MediaPlayerOnBufferingUpdateListener._jinit = (self) ->
  return self
MediaPlayerOnBufferingUpdateListener.new = ->
  return MediaPlayerOnBufferingUpdateListener._jinit(setmetatable({}, MediaPlayerOnBufferingUpdateListener))
MediaPlayerOnBufferingUpdateListener.newEnclosed = (outer) ->
  return MediaPlayerOnBufferingUpdateListener._jinit(setmetatable({__javaOuter: outer}, MediaPlayerOnBufferingUpdateListener))
MediaPlayerOnBufferingUpdateListener.onBufferingUpdate = (mediaPlayer, i) =>
  return
MediaPlayerOnPreparedListener = {}
MediaPlayerOnPreparedListener.__index = MediaPlayerOnPreparedListener
MediaPlayerOnPreparedListener.className = 'MediaPlayerOnPreparedListener'
MediaPlayerOnPreparedListener.javaClassName = 'org.allbinary.media.audio.AndroidMediaPlayerWrapperListener$MediaPlayerOnPreparedListener'
MediaPlayerOnPreparedListener.java_implements = ' OnPreparedListener '
MediaPlayerOnPreparedListener.java_interfaces = ->
  return {OnPreparedListener}
AndroidMediaPlayerWrapperListener.MediaPlayerOnPreparedListener = MediaPlayerOnPreparedListener
MediaPlayerOnPreparedListener._jinit = (self) ->
  return self
MediaPlayerOnPreparedListener.new = ->
  return MediaPlayerOnPreparedListener._jinit(setmetatable({}, MediaPlayerOnPreparedListener))
MediaPlayerOnPreparedListener.newEnclosed = (outer) ->
  return MediaPlayerOnPreparedListener._jinit(setmetatable({__javaOuter: outer}, MediaPlayerOnPreparedListener))
MediaPlayerOnPreparedListener.onPrepared = (mp) =>
  return
MediaPlayerOnErrorListener = {}
MediaPlayerOnErrorListener.__index = MediaPlayerOnErrorListener
MediaPlayerOnErrorListener.className = 'MediaPlayerOnErrorListener'
MediaPlayerOnErrorListener.javaClassName = 'org.allbinary.media.audio.AndroidMediaPlayerWrapperListener$MediaPlayerOnErrorListener'
MediaPlayerOnErrorListener.java_implements = ' OnErrorListener '
MediaPlayerOnErrorListener.java_interfaces = ->
  return {OnErrorListener}
AndroidMediaPlayerWrapperListener.MediaPlayerOnErrorListener = MediaPlayerOnErrorListener
MediaPlayerOnErrorListener._jinit = (self) ->
  return self
MediaPlayerOnErrorListener.new = ->
  return MediaPlayerOnErrorListener._jinit(setmetatable({}, MediaPlayerOnErrorListener))
MediaPlayerOnErrorListener.newEnclosed = (outer) ->
  return MediaPlayerOnErrorListener._jinit(setmetatable({__javaOuter: outer}, MediaPlayerOnErrorListener))
MediaPlayerOnErrorListener.onError = (mp, what, extra) =>
  return false
MediaPlayerOnCompletionListener = {}
MediaPlayerOnCompletionListener.__index = MediaPlayerOnCompletionListener
MediaPlayerOnCompletionListener.className = 'MediaPlayerOnCompletionListener'
MediaPlayerOnCompletionListener.javaClassName = 'org.allbinary.media.audio.AndroidMediaPlayerWrapperListener$MediaPlayerOnCompletionListener'
MediaPlayerOnCompletionListener.java_implements = ' OnCompletionListener '
MediaPlayerOnCompletionListener.java_interfaces = ->
  return {OnCompletionListener}
AndroidMediaPlayerWrapperListener.MediaPlayerOnCompletionListener = MediaPlayerOnCompletionListener
MediaPlayerOnCompletionListener._jinit = (self) ->
  return self
MediaPlayerOnCompletionListener.new = ->
  return MediaPlayerOnCompletionListener._jinit(setmetatable({}, MediaPlayerOnCompletionListener))
MediaPlayerOnCompletionListener.newEnclosed = (outer) ->
  return MediaPlayerOnCompletionListener._jinit(setmetatable({__javaOuter: outer}, MediaPlayerOnCompletionListener))
MediaPlayerOnCompletionListener.onCompletion = (mp) =>
  return
AndroidMediaPlayerOnBufferingUpdateListener = {}
AndroidMediaPlayerOnBufferingUpdateListener.__index = AndroidMediaPlayerOnBufferingUpdateListener
AndroidMediaPlayerOnBufferingUpdateListener.className = 'AndroidMediaPlayerOnBufferingUpdateListener'
AndroidMediaPlayerOnBufferingUpdateListener.javaClassName = 'org.allbinary.media.audio.AndroidMediaPlayerWrapperListener$AndroidMediaPlayerOnBufferingUpdateListener'
setmetatable(AndroidMediaPlayerOnBufferingUpdateListener, {__index: MediaPlayerOnBufferingUpdateListener})
AndroidMediaPlayerWrapperListener.AndroidMediaPlayerOnBufferingUpdateListener = AndroidMediaPlayerOnBufferingUpdateListener
AndroidMediaPlayerOnBufferingUpdateListener._init_fields = =>
  self.ON_BUFFERING_UPDATE = 'onBufferingUpdate()'
  if self.androidMediaPlayerWrapperListener == nil
    self.androidMediaPlayerWrapperListener = nil
  return
AndroidMediaPlayerOnBufferingUpdateListener._jinit = (self, androidMediaPlayerWrapperListener) ->
  java_super_init(MediaPlayerOnBufferingUpdateListener, self)
  AndroidMediaPlayerOnBufferingUpdateListener._init_fields(self)
  self.androidMediaPlayerWrapperListener = androidMediaPlayerWrapperListener
  return self
AndroidMediaPlayerOnBufferingUpdateListener.new = (...) ->
  self = setmetatable({}, AndroidMediaPlayerOnBufferingUpdateListener)
  AndroidMediaPlayerOnBufferingUpdateListener._jinit(self, ...)
  return self
AndroidMediaPlayerOnBufferingUpdateListener.newEnclosed = (outer, ...) ->
  self = setmetatable({__javaOuter: outer}, AndroidMediaPlayerOnBufferingUpdateListener)
  AndroidMediaPlayerOnBufferingUpdateListener._jinit(self, ...)
  return self
AndroidMediaPlayerOnBufferingUpdateListener.onBufferingUpdate = (mediaPlayer, i) =>
  logUtil = LogUtil.getInstance()
  logUtil\putF(tostring(StringMaker.new()\append('Update buffer: ')\appendint(i)\append('%')), self, self.ON_BUFFERING_UPDATE)
  self.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper\update(PlayerListener.DEVICE_UNAVAILABLE)
  return
do
  jm_fn_3 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MediaPlayer')) and type(java_a2) == 'number'
  java_overload(AndroidMediaPlayerOnBufferingUpdateListener, 'onBufferingUpdate', 2, jm_fn_3)
AndroidMediaPlayerOnPreparedListener = {}
AndroidMediaPlayerOnPreparedListener.__index = AndroidMediaPlayerOnPreparedListener
AndroidMediaPlayerOnPreparedListener.className = 'AndroidMediaPlayerOnPreparedListener'
AndroidMediaPlayerOnPreparedListener.javaClassName = 'org.allbinary.media.audio.AndroidMediaPlayerWrapperListener$AndroidMediaPlayerOnPreparedListener'
setmetatable(AndroidMediaPlayerOnPreparedListener, {__index: MediaPlayerOnPreparedListener})
AndroidMediaPlayerWrapperListener.AndroidMediaPlayerOnPreparedListener = AndroidMediaPlayerOnPreparedListener
AndroidMediaPlayerOnPreparedListener._init_fields = =>
  self.ON_PREPARE = 'onPrepare()'
  if self.androidMediaPlayerWrapperListener == nil
    self.androidMediaPlayerWrapperListener = nil
  return
AndroidMediaPlayerOnPreparedListener._jinit = (self, androidMediaPlayerWrapperListener) ->
  java_super_init(MediaPlayerOnPreparedListener, self)
  AndroidMediaPlayerOnPreparedListener._init_fields(self)
  self.androidMediaPlayerWrapperListener = androidMediaPlayerWrapperListener
  return self
AndroidMediaPlayerOnPreparedListener.new = (...) ->
  self = setmetatable({}, AndroidMediaPlayerOnPreparedListener)
  AndroidMediaPlayerOnPreparedListener._jinit(self, ...)
  return self
AndroidMediaPlayerOnPreparedListener.newEnclosed = (outer, ...) ->
  self = setmetatable({__javaOuter: outer}, AndroidMediaPlayerOnPreparedListener)
  AndroidMediaPlayerOnPreparedListener._jinit(self, ...)
  return self
AndroidMediaPlayerOnPreparedListener.onPrepared = (mp) =>
  logUtil = LogUtil.getInstance()
  commonStrings = CommonStrings.getInstance()
  logUtil\putF(commonStrings.START, self, self.ON_PREPARE)
  self.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper\update(PlayerListener.DEVICE_AVAILABLE)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MediaPlayer'))
  java_overload(AndroidMediaPlayerOnPreparedListener, 'onPrepared', 1, jm_fn_4)
AndroidMediaPlayerOnErrorListener = {}
AndroidMediaPlayerOnErrorListener.__index = AndroidMediaPlayerOnErrorListener
AndroidMediaPlayerOnErrorListener.className = 'AndroidMediaPlayerOnErrorListener'
AndroidMediaPlayerOnErrorListener.javaClassName = 'org.allbinary.media.audio.AndroidMediaPlayerWrapperListener$AndroidMediaPlayerOnErrorListener'
setmetatable(AndroidMediaPlayerOnErrorListener, {__index: MediaPlayerOnErrorListener})
AndroidMediaPlayerWrapperListener.AndroidMediaPlayerOnErrorListener = AndroidMediaPlayerOnErrorListener
AndroidMediaPlayerOnErrorListener._init_fields = =>
  self.ON_ERROR = 'onError()'
  if self.androidMediaPlayerWrapperListener == nil
    self.androidMediaPlayerWrapperListener = nil
  return
AndroidMediaPlayerOnErrorListener._jinit = (self, androidMediaPlayerWrapperListener) ->
  java_super_init(MediaPlayerOnErrorListener, self)
  AndroidMediaPlayerOnErrorListener._init_fields(self)
  self.androidMediaPlayerWrapperListener = androidMediaPlayerWrapperListener
  return self
AndroidMediaPlayerOnErrorListener.new = (...) ->
  self = setmetatable({}, AndroidMediaPlayerOnErrorListener)
  AndroidMediaPlayerOnErrorListener._jinit(self, ...)
  return self
AndroidMediaPlayerOnErrorListener.newEnclosed = (outer, ...) ->
  self = setmetatable({__javaOuter: outer}, AndroidMediaPlayerOnErrorListener)
  AndroidMediaPlayerOnErrorListener._jinit(self, ...)
  return self
AndroidMediaPlayerOnErrorListener.onError = (mp, what, extra) =>
  logUtil = LogUtil.getInstance()
  logUtil\putF(tostring(StringMaker.new()\append(CommonLabels.getInstance().START_LABEL)\append('What: ')\appendint(what)\append(' Extra: ')\appendint(extra)), self, self.ON_ERROR)
  self.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper\update(PlayerListener.ERROR)
  return true
do
  jm_fn_5 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MediaPlayer')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(AndroidMediaPlayerOnErrorListener, 'onError', 3, jm_fn_5)
AndroidMediaPlayerOnCompletionListener = {}
AndroidMediaPlayerOnCompletionListener.__index = AndroidMediaPlayerOnCompletionListener
AndroidMediaPlayerOnCompletionListener.className = 'AndroidMediaPlayerOnCompletionListener'
AndroidMediaPlayerOnCompletionListener.javaClassName = 'org.allbinary.media.audio.AndroidMediaPlayerWrapperListener$AndroidMediaPlayerOnCompletionListener'
setmetatable(AndroidMediaPlayerOnCompletionListener, {__index: MediaPlayerOnCompletionListener})
AndroidMediaPlayerWrapperListener.AndroidMediaPlayerOnCompletionListener = AndroidMediaPlayerOnCompletionListener
AndroidMediaPlayerOnCompletionListener._init_fields = =>
  self.ON_COMPLETE = 'onComplete()'
  if self.androidMediaPlayerWrapperListener == nil
    self.androidMediaPlayerWrapperListener = nil
  return
AndroidMediaPlayerOnCompletionListener._jinit = (self, androidMediaPlayerWrapperListener) ->
  java_super_init(MediaPlayerOnCompletionListener, self)
  AndroidMediaPlayerOnCompletionListener._init_fields(self)
  self.androidMediaPlayerWrapperListener = androidMediaPlayerWrapperListener
  return self
AndroidMediaPlayerOnCompletionListener.new = (...) ->
  self = setmetatable({}, AndroidMediaPlayerOnCompletionListener)
  AndroidMediaPlayerOnCompletionListener._jinit(self, ...)
  return self
AndroidMediaPlayerOnCompletionListener.newEnclosed = (outer, ...) ->
  self = setmetatable({__javaOuter: outer}, AndroidMediaPlayerOnCompletionListener)
  AndroidMediaPlayerOnCompletionListener._jinit(self, ...)
  return self
AndroidMediaPlayerOnCompletionListener.onCompletion = (mp) =>
  logUtil = LogUtil.getInstance()
  commonStrings = CommonStrings.getInstance()
  logUtil\putF(commonStrings.START, self, self.ON_COMPLETE)
  self.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper\update(PlayerListener.END_OF_MEDIA)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MediaPlayer'))
  java_overload(AndroidMediaPlayerOnCompletionListener, 'onCompletion', 1, jm_fn_6)
AndroidMediaPlayerWrapperListener._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.androidMediaPlayerWrapper = AndroidMediaPlayerWrapper.NULL_ANDROID_MEDIA_PLAYER_WRAPPER
  self.mOnBufferingUpdateListener = AndroidMediaPlayerOnBufferingUpdateListener.newEnclosed(self, self)
  self.mOnPreparedListener = AndroidMediaPlayerOnPreparedListener.newEnclosed(self, self)
  self.mOnErrorListener = AndroidMediaPlayerOnErrorListener.newEnclosed(self, self)
  self.mOnCompletionListener = AndroidMediaPlayerOnCompletionListener.newEnclosed(self, self)
  return
AndroidMediaPlayerWrapperListener._jinit = (self, androidMediaPlayerWrapper) ->
  AndroidMediaPlayerWrapperListener._init_fields(self)
  jm_fn_7 = ->
    self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
    self.androidMediaPlayerWrapper = androidMediaPlayerWrapper
    mediaPlayer = androidMediaPlayerWrapper\getMediaPlayer()
    mediaPlayer\setOnCompletionListener(self.mOnCompletionListener)
    mediaPlayer\setOnBufferingUpdateListener(self.mOnBufferingUpdateListener)
    mediaPlayer\setOnPreparedListener(self.mOnPreparedListener)
    mediaPlayer\setOnErrorListener(self.mOnErrorListener)
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
  return self
AndroidMediaPlayerWrapperListener.new = (...) ->
  self = setmetatable({}, AndroidMediaPlayerWrapperListener)
  AndroidMediaPlayerWrapperListener._jinit(self, ...)
  return self
return AndroidMediaPlayerWrapperListener

