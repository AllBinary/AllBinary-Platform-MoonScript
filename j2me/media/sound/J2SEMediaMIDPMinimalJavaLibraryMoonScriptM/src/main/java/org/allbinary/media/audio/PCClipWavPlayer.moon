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
PCClipWavPlayer = {}
package.loaded['org.allbinary.media.audio.PCClipWavPlayer'] = PCClipWavPlayer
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
ARunnable = java_lazy('org.allbinary.thread.ARunnable')
ByteArrayInputStream = java_lazy('java.io.ByteArrayInputStream')
InputStream = java_lazy('java.io.InputStream')
Control = java_lazy('javax.microedition.media.Control')
MediaException = java_lazy('javax.microedition.media.MediaException')
PlayerListener = java_lazy('javax.microedition.media.PlayerListener')
AudioInputStream = java_lazy('javax.sound.sampled.AudioInputStream')
AudioSystem = java_lazy('javax.sound.sampled.AudioSystem')
Clip = java_lazy('javax.sound.sampled.Clip')
FloatControl = java_lazy('javax.sound.sampled.FloatControl')
LineEvent = java_lazy('javax.sound.sampled.LineEvent')
LineListener = java_lazy('javax.sound.sampled.LineListener')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
MusicThreadPool = java_lazy('org.allbinary.thread.MusicThreadPool')
BasicPlayer = require('org.allbinary.media.audio.BasicPlayer')
NullAudioFormat = java_lazy('org.allbinary.media.audio.NullAudioFormat')
NullClip = java_lazy('org.allbinary.media.audio.NullClip')
NullControl = java_lazy('org.allbinary.media.audio.NullControl')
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
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
PCClipWavPlayer.__index = PCClipWavPlayer
PCClipWavPlayer.className = 'PCClipWavPlayer'
PCClipWavPlayer.javaClassName = 'org.allbinary.media.audio.PCClipWavPlayer'
setmetatable(PCClipWavPlayer, {__index: BasicPlayer})
PCClipWavPlayer.java_implements = ' LineListener '
PCClipWavPlayer.java_interfaces = ->
  return {LineListener}
PCClipWavPlayer._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.audioInputStream == nil
    self.audioInputStream = nil
  if self.clip == nil
    self.clip = nil
  return
PCClipWavPlayer._jinit = (self, inputStream) ->
  java_super_init(BasicPlayer, self)
  PCClipWavPlayer._init_fields(self)
  audioInputStream = AudioInputStream.new(ByteArrayInputStream.new(NullUtil.getInstance().NULL_BYTE_ARRAY), NullAudioFormat.NULL_AUDIO_FORMAT, 0)
  clip = NullClip.new()
  jm_fn_4 = ->
    audioInputStream = AudioSystem.getAudioInputStream(inputStream)
    clip = self\create(audioInputStream)
    if rawequal(clip, nil)
      self.logUtil\put('Clip was null', self, self.commonStrings.CONSTRUCTOR, require('java.lang.Exception').new())
      error(require('java.lang.RuntimeException').new(), 0)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
  self.audioInputStream = audioInputStream
  self.clip = clip
  return self
PCClipWavPlayer.new = (...) ->
  self = setmetatable({}, PCClipWavPlayer)
  PCClipWavPlayer._jinit(self, ...)
  return self
PCClipWavPlayer.close = =>
  jm_fn_5 = ->
    java_outer_self = self
    o = ARunnable.new and ARunnable.new() or setmetatable({}, {__index: ARunnable})
    o.run = =>
      jm_fn_6 = ->
        (self.close2 and self or java_outer_self)\close2()
        return
      try_ok, try_error, try_value = pcall(jm_fn_6)
      if not try_ok
        e = try_error
        if type(e) != 'table'
          e = require('java.lang.RuntimeException').new(tostring(e))
        PreLogUtil.putOE(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
      return
    java_overload(o, 'run', 0)
    return o
  MusicThreadPool.getInstance()\runTask((jm_fn_5)())
  return
java_overload(PCClipWavPlayer, 'close', 0)
PCClipWavPlayer.close2 = =>
  self.clip\drain()
  self.clip\flush()
  self.clip\close()
  return
java_overload(PCClipWavPlayer, 'close2', 0)
PCClipWavPlayer.getContentType = =>
  return StringUtil.getInstance().EMPTY_STRING
java_overload(PCClipWavPlayer, 'getContentType', 0)
PCClipWavPlayer.start = =>
  jm_fn_7 = ->
    java_outer_self = self
    o = ARunnable.new and ARunnable.new() or setmetatable({}, {__index: ARunnable})
    o.run = =>
      jm_fn_8 = ->
        (self.start2 and self or java_outer_self)\start2()
        return
      try_ok, try_error, try_value = pcall(jm_fn_8)
      if not try_ok
        e = try_error
        if type(e) != 'table'
          e = require('java.lang.RuntimeException').new(tostring(e))
        PreLogUtil.putOE(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
      return
    java_overload(o, 'run', 0)
    return o
  MusicThreadPool.getInstance()\runTask((jm_fn_7)())
  return
java_overload(PCClipWavPlayer, 'start', 0)
PCClipWavPlayer.start2 = =>
  self.clip\setFramePosition(0)
  self.clip\loop(self\getLoopCount())
  self.clip\start()
  java_super(BasicPlayer, 'start', 0)(self)
  return
java_overload(PCClipWavPlayer, 'start2', 0)
PCClipWavPlayer.create = (audioInputStream) =>
  clip = AudioSystem.getClip()
  clip\addLineListener(self)
  clip\open(audioInputStream)
  return clip
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AudioInputStream'))
  java_overload(PCClipWavPlayer, 'create', 1, jm_fn_9)
PCClipWavPlayer.stop = =>
  jm_fn_10 = ->
    java_outer_self = self
    o = ARunnable.new and ARunnable.new() or setmetatable({}, {__index: ARunnable})
    o.run = =>
      jm_fn_11 = ->
        (self.stop2 and self or java_outer_self)\stop2()
        return
      try_ok, try_error, try_value = pcall(jm_fn_11)
      if not try_ok
        e = try_error
        if type(e) != 'table'
          e = require('java.lang.RuntimeException').new(tostring(e))
        PreLogUtil.putOE(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
      return
    java_overload(o, 'run', 0)
    return o
  MusicThreadPool.getInstance()\runTask((jm_fn_10)())
  return
java_overload(PCClipWavPlayer, 'stop', 0)
PCClipWavPlayer.stop2 = =>
  self.clip\stop()
  java_super(BasicPlayer, 'stop', 0)(self)
  return
java_overload(PCClipWavPlayer, 'stop2', 0)
PCClipWavPlayer.getControl = (controlType) =>
  return NullControl.new()
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(PCClipWavPlayer, 'getControl', 1, jm_fn_12)
PCClipWavPlayer.getControls = =>
  return java_new_array(nil, 0)
java_overload(PCClipWavPlayer, 'getControls', 0)
PCClipWavPlayer.setVolume = (leftVolume, rightVolume) =>
  self\setVolumeF(((leftVolume + 0.0)) / 100.0)
  return
do
  jm_fn_13 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(PCClipWavPlayer, 'setVolume', 2, jm_fn_13)
PCClipWavPlayer.getVolume = =>
  masterGainFloatControl = self.clip\getControl(FloatControl.Type.MASTER_GAIN)
  return (((10.0) ^ (masterGainFloatControl\getValue() / 20.0)) + 0.0)
java_overload(PCClipWavPlayer, 'getVolume', 0)
PCClipWavPlayer.setVolumeF = (volume) =>
  if volume < 0.0 or volume > 1.0
    error(require('java.lang.IllegalArgumentException').new(require('allbinary_java').to_string('Volume: ') .. require('allbinary_java').to_string(volume)), 0)
  masterGainFloatControl = self.clip\getControl(FloatControl.Type.MASTER_GAIN)
  masterGainFloatControl\setValue(20.0 * (require('java.lang.Math').log10(volume) + 0.0))
  return
do
  jm_fn_14 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(PCClipWavPlayer, 'setVolumeF', 1, jm_fn_14)
PCClipWavPlayer.getDuration = =>
  return self.clip\getMicrosecondLength() / 1000
java_overload(PCClipWavPlayer, 'getDuration', 0)
PCClipWavPlayer.update = (event) =>
  if require('allbinary_java').equals(event\getType(), LineEvent.Type.STOP)
    size = self.listenersList\size()
    for index = 0, size - 1
      listener = self.listenersList\get(size)
      listener\playerUpdate(self, PlayerListener.END_OF_MEDIA, nil)
  return
do
  jm_fn_15 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'LineEvent'))
  java_overload(PCClipWavPlayer, 'update', 1, jm_fn_15)
return PCClipWavPlayer

