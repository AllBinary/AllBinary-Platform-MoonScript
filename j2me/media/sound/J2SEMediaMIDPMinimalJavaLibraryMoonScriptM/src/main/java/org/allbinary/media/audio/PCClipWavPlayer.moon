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
ARunnable = java_lazy('org.allbinary.thread.ARunnable')
ByteArrayInputStream = java_lazy('java.io.ByteArrayInputStream')
ByteArrayOutputStream = java_lazy('java.io.ByteArrayOutputStream')
InputStream = java_lazy('java.io.InputStream')
AudioFormat = java_lazy('javax.sound.sampled.AudioFormat')
RateControl = java_lazy('javax.microedition.media.control.RateControl')
Control = java_lazy('javax.microedition.media.Control')
MediaException = java_lazy('javax.microedition.media.MediaException')
Player = java_lazy('javax.microedition.media.Player')
PlayerListener = java_lazy('javax.microedition.media.PlayerListener')
AudioInputStream = java_lazy('javax.sound.sampled.AudioInputStream')
AudioSystem = java_lazy('javax.sound.sampled.AudioSystem')
Clip = java_lazy('javax.sound.sampled.Clip')
BooleanControl = java_lazy('javax.sound.sampled.BooleanControl')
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
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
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
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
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
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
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
java_super_found = setmetatable({}, {__mode: 'k'})
local java_super
java_super = (class_jm, name, count) ->
  byName = java_super_found[class_jm]
  byCount = byName and byName[name]
  found = byCount and byCount[count]
  if found != nil
    return found
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method == nil
      method = rawget(current, name)
      if method != nil and method == rawget(current, name .. '__jdispatcher')
        method = nil
    if method != nil
      found = method
      break
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  if found == nil
    return class_jm[name]
  if byName == nil
    byName = {}
    java_super_found[class_jm] = byName
  if byCount == nil
    byCount = {}
    byName[name] = byCount
  byCount[count] = found
  return found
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
local java_round_i
java_round_i = (value) ->
  value = value + 0.5
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  return (value // 1) | 0
local java_round_l
java_round_l = (value) ->
  value = value + 0.5
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  return (value // 1) | 0
local java_fmax
java_fmax = (a, b) ->
  if a != a
    return a
  if b != b
    return b
  if a == 0 and b == 0
    if 1 / a < 0
      return b
    return a
  if a >= b
    return a
  return b
local java_fmin
java_fmin = (a, b) ->
  if a != a
    return a
  if b != b
    return b
  if a == 0 and b == 0
    if 1 / b < 0
      return b
    return a
  if a <= b
    return a
  return b
PCClipWavPlayer.__index = PCClipWavPlayer
PCClipWavPlayer.className = 'PCClipWavPlayer'
PCClipWavPlayer.javaClassName = 'org.allbinary.media.audio.PCClipWavPlayer'
setmetatable(PCClipWavPlayer, {__index: BasicPlayer})
PCClipWavPlayer.java_implements = ' LineListener RateControl '
PCClipWavPlayer.java_interfaces = ->
  return {LineListener, RateControl}
PCClipWavPlayer._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.clip_pPCClipWavPlayer = NullClip.new()
  self.sourceFormat_pPCClipWavPlayer = NullAudioFormat.NULL_AUDIO_FORMAT
  self.samples_pPCClipWavPlayer = NullUtil.getInstance().NULL_BYTE_ARRAY
  self.rate_pPCClipWavPlayer = PCClipWavPlayer.NORMAL_RATE
  if self.nextStartMicros_pPCClipWavPlayer == nil
    self.nextStartMicros_pPCClipWavPlayer = 0
  if self.request_pPCClipWavPlayer == nil
    self.request_pPCClipWavPlayer = 0
  return
PCClipWavPlayer.getMediaTime = =>
  position = self.clip_pPCClipWavPlayer\getMicrosecondPosition()
  duration = self.clip_pPCClipWavPlayer\getMicrosecondLength()
  jm_fn_4 = ->
    if self\getLoopCount() < 0 and duration > 0
      return java_irem(position, duration)
    else
      return position
    return
  offset = (jm_fn_4)()
  return java_round_l((offset + 0.0) * (self.rate_pPCClipWavPlayer + 0.0) / (PCClipWavPlayer.NORMAL_RATE + 0.0))
java_overload(PCClipWavPlayer, 'getMediaTime', 0, nil, '')
PCClipWavPlayer.setMediaTime = (micros) =>
  position = math.max(0, math.min(java_round_l((micros + 0.0) * (PCClipWavPlayer.NORMAL_RATE + 0.0) / (self.rate_pPCClipWavPlayer + 0.0)), self.clip_pPCClipWavPlayer\getMicrosecondLength()))
  self.clip_pPCClipWavPlayer\setMicrosecondPosition(position)
  if not (self.clip_pPCClipWavPlayer\isRunning())
    self.nextStartMicros_pPCClipWavPlayer = position
  return self\getMediaTime()
do
  jm_fn_5 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(PCClipWavPlayer, 'setMediaTime', 1, jm_fn_5, 'LONG:')
PCClipWavPlayer._jinit = (self, inputStream) ->
  java_super_init(BasicPlayer, self)
  PCClipWavPlayer._init_fields(self)
  jm_fn_6 = ->
    audio = AudioSystem.getAudioInputStream(inputStream)
    jm_fn_7 = ->
      self.sourceFormat_pPCClipWavPlayer = audio\getFormat()
      bytes = require('java.io.ByteArrayOutputStream').new()
      buffer = java_typed_array('B', java_new_array(0, 8192))
      count = 0
      jm_fn_8 = ->
        java_v = audio\read(buffer)
        count = java_v
        return java_v
      while not rawequal(((jm_fn_8)()), -(1))
        bytes\write(buffer, 0, count)
      self.samples_pPCClipWavPlayer = bytes\toByteArray()
      self.clip_pPCClipWavPlayer = self\open(PCClipWavPlayer.NORMAL_RATE)
      return
    twr_ok_N67667, twr_error_N67667, twr_value_N67667 = pcall(jm_fn_7)
    if audio != nil
      if twr_ok_N67667
        audio\close()
      else
        jm_fn_9 = ->
          audio\close()
          return
        pcall(jm_fn_9)
    if not twr_ok_N67667
      error(twr_error_N67667, 0)
    if twr_error_N67667 != nil
      return twr_error_N67667, twr_value_N67667
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      failure = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, failure)
  if not try_ok
    error(try_error, 0)
  return self
PCClipWavPlayer.new = (...) ->
  self = setmetatable({}, PCClipWavPlayer)
  PCClipWavPlayer._jinit(self, ...)
  return self
PCClipWavPlayer.open = (newRate) =>
  frequency = (java_div(self.sourceFormat_pPCClipWavPlayer\getSampleRate() * newRate, PCClipWavPlayer.NORMAL_RATE) + 0.0)
  playback = AudioFormat.new(self.sourceFormat_pPCClipWavPlayer\getEncoding(), frequency, self.sourceFormat_pPCClipWavPlayer\getSampleSizeInBits(), self.sourceFormat_pPCClipWavPlayer\getChannels(), self.sourceFormat_pPCClipWavPlayer\getFrameSize(), frequency, self.sourceFormat_pPCClipWavPlayer\isBigEndian())
  raw = AudioInputStream.new(ByteArrayInputStream.new(self.samples_pPCClipWavPlayer), playback, java_div((self.samples_pPCClipWavPlayer.n or (#self.samples_pPCClipWavPlayer)), playback\getFrameSize()))
  jm_fn_10 = ->
    if rawequal(self.sourceFormat_pPCClipWavPlayer\getChannels(), 1) and rawequal(self.sourceFormat_pPCClipWavPlayer\getSampleSizeInBits(), 16)
      return AudioFormat.new(self.sourceFormat_pPCClipWavPlayer\getEncoding(), self.sourceFormat_pPCClipWavPlayer\getSampleRate(), 16, 2, 4, self.sourceFormat_pPCClipWavPlayer\getFrameRate(), self.sourceFormat_pPCClipWavPlayer\isBigEndian())
    else
      return self.sourceFormat_pPCClipWavPlayer
    return
  output = (jm_fn_10)()
  opened = AudioSystem.getClip()
  jm_fn_11 = ->
    jm_fn_12 = ->
      if rawequal(newRate, PCClipWavPlayer.NORMAL_RATE) and rawequal(output, self.sourceFormat_pPCClipWavPlayer)
        return raw
      else
        return AudioSystem.getAudioInputStream(output, raw)
      return
    stream = (jm_fn_12)()
    jm_fn_13 = ->
      opened\open(stream)
      if require('java.lang.Boolean').getBoolean('allbinary.test.mute')
        if not (opened\isControlSupported(BooleanControl.Type.MUTE))
          error(require('java.lang.IllegalStateException').new('The test requires a mute-capable mixer'), 0)
        (opened\getControl(BooleanControl.Type.MUTE))\setValue(true)
      opened\addLineListener(self)
      do
        return '__jreturn', opened
      return
    twr_ok_N68757, twr_error_N68757, twr_value_N68757 = pcall(jm_fn_13)
    if stream != nil
      if twr_ok_N68757
        stream\close()
      else
        jm_fn_14 = ->
          stream\close()
          return
        pcall(jm_fn_14)
    if not twr_ok_N68757
      error(twr_error_N68757, 0)
    if twr_error_N68757 != nil
      return twr_error_N68757, twr_value_N68757
    return
  try_ok, try_error, try_value = pcall(jm_fn_11)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      failure = try_error
      opened\close()
      error(failure, 0)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_15 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(PCClipWavPlayer, 'open', 1, jm_fn_15, 'INT:')
PCClipWavPlayer.getRate = =>
  return self.rate_pPCClipWavPlayer
java_overload(PCClipWavPlayer, 'getRate', 0, nil, '')
PCClipWavPlayer.getMinRate = =>
  return java_idiv(PCClipWavPlayer.NORMAL_RATE, 2)
java_overload(PCClipWavPlayer, 'getMinRate', 0, nil, '')
PCClipWavPlayer.getMaxRate = =>
  return (((PCClipWavPlayer.NORMAL_RATE * 4) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
java_overload(PCClipWavPlayer, 'getMaxRate', 0, nil, '')
PCClipWavPlayer.setRate = (requested) =>
  next = math.min(self\getMaxRate(), math.max(self\getMinRate(), requested))
  if rawequal(next, self.rate_pPCClipWavPlayer) or (not (self.clip_pPCClipWavPlayer\isOpen()))
    return self.rate_pPCClipWavPlayer
  jm_fn_16 = ->
    replacement = self\open(next)
    previous = self.clip_pPCClipWavPlayer
    volume = self\getVolume()
    active = previous\isRunning()
    position = self\getMediaTime()
    previous\removeLineListener(self)
    previous\stop()
    self.clip_pPCClipWavPlayer = replacement
    self.rate_pPCClipWavPlayer = next
    previous\close()
    self\setVolumeF(java_fmin(1.0, volume))
    self\setMediaTime(position)
    if active
      self.nextStartMicros_pPCClipWavPlayer = 0
      replacement\loop(self\clipRepeatCount())
      replacement\start()
    return
  try_ok, try_error, try_value = pcall(jm_fn_16)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      failure = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, failure)
  if not try_ok
    error(try_error, 0)
  return self.rate_pPCClipWavPlayer
do
  jm_fn_17 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(PCClipWavPlayer, 'setRate', 1, jm_fn_17, 'INT:')
PCClipWavPlayer.close = =>
  self.request_pPCClipWavPlayer = self.request_pPCClipWavPlayer + (1)
  self.clip_pPCClipWavPlayer\removeLineListener(self)
  self.clip_pPCClipWavPlayer\stop()
  self.clip_pPCClipWavPlayer\close()
  self.samples_pPCClipWavPlayer = NullUtil.getInstance().NULL_BYTE_ARRAY
  self\setState(Player.CLOSED)
  return
java_overload(PCClipWavPlayer, 'close', 0, nil, '')
PCClipWavPlayer.getContentType = =>
  return StringUtil.getInstance().EMPTY_STRING
java_overload(PCClipWavPlayer, 'getContentType', 0, nil, '')
PCClipWavPlayer.start = =>
  self\setState(Player.STARTED)
  jm_fn_18 = ->
    java_v = self.request_pPCClipWavPlayer + (1)
    self.request_pPCClipWavPlayer = java_v
    return java_v
  token = (jm_fn_18)()
  jm_fn_19 = ->
    java_outer_self = self
    o = ARunnable.new and ARunnable.new() or setmetatable({}, {__index: ARunnable})
    o.run = =>
      jm_fn_20 = ->
        java_outer_self\start2(token)
        return
      try_ok, try_error, try_value = pcall(jm_fn_20)
      if not try_ok
        try_error = require('allbinary_java').throwable(try_error)
        if require('allbinary_java').catches(try_error, 'Exception')
          try_ok = true
          e = try_error
          PreLogUtil.putOE(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
      if not try_ok
        error(try_error, 0)
      return
    java_overload(o, 'run', 0, nil, '')
    return o
  MusicThreadPool.getInstance()\runTask((jm_fn_19)())
  return
java_overload(PCClipWavPlayer, 'start', 0, nil, '')
PCClipWavPlayer.clipRepeatCount = =>
  count = self\getLoopCount()
  jm_fn_21 = ->
    if count < 0
      return Clip.LOOP_CONTINUOUSLY
    else
      return math.max(0, (((count - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
    return
  return (jm_fn_21)()
java_overload(PCClipWavPlayer, 'clipRepeatCount', 0, nil, '')
PCClipWavPlayer.start2 = (token) =>
  if (not rawequal(token, self.request_pPCClipWavPlayer)) or rawequal(self\getState(), Player.CLOSED)
    return
  self.clip_pPCClipWavPlayer\setMicrosecondPosition(self.nextStartMicros_pPCClipWavPlayer)
  self.nextStartMicros_pPCClipWavPlayer = 0
  self.clip_pPCClipWavPlayer\loop(self\clipRepeatCount())
  self.clip_pPCClipWavPlayer\start()
  java_super(BasicPlayer, 'start', 0)(self)
  return
do
  jm_fn_22 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(PCClipWavPlayer, 'start2', 1, jm_fn_22, 'LONG:')
PCClipWavPlayer.stop = =>
  self.request_pPCClipWavPlayer = self.request_pPCClipWavPlayer + (1)
  self.clip_pPCClipWavPlayer\stop()
  java_super(BasicPlayer, 'stop', 0)(self)
  return
java_overload(PCClipWavPlayer, 'stop', 0, nil, '')
PCClipWavPlayer.getControl = (controlType) =>
  if (('RateControl') == controlType) or (('javax.microedition.media.control.RateControl') == controlType)
    return self
  return NullControl.new()
do
  jm_fn_23 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(PCClipWavPlayer, 'getControl', 1, jm_fn_23, 'ClassOrInterfaceType:String')
PCClipWavPlayer.getControls = =>
  return {self}
java_overload(PCClipWavPlayer, 'getControls', 0, nil, '')
PCClipWavPlayer.setVolume = (leftVolume, rightVolume) =>
  louder = math.max(leftVolume, rightVolume)
  self\setVolumeF((louder + 0.0) / 100.0)
  if self.clip_pPCClipWavPlayer\isControlSupported(FloatControl.Type.BALANCE)
    balance = self.clip_pPCClipWavPlayer\getControl(FloatControl.Type.BALANCE)
    jm_fn_24 = ->
      if rawequal(louder, 0)
        return 0
      else
        return (((((rightVolume - leftVolume) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0.0) / (louder + 0.0)
      return
    balance\setValue((jm_fn_24)())
  return
do
  jm_fn_25 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(PCClipWavPlayer, 'setVolume', 2, jm_fn_25, 'INT:,INT:')
PCClipWavPlayer.getVolume = =>
  masterGainFloatControl = self.clip_pPCClipWavPlayer\getControl(FloatControl.Type.MASTER_GAIN)
  return ((10.0) ^ (masterGainFloatControl\getValue() / 20.0))
java_overload(PCClipWavPlayer, 'getVolume', 0, nil, '')
PCClipWavPlayer.setVolumeF = (volume) =>
  volume = volume + 0.0
  if volume < 0.0 or volume > 1.0
    error(require('java.lang.IllegalArgumentException').new('Volume: ' .. require('allbinary_java').float_to_string(volume)), 0)
  masterGainFloatControl = self.clip_pPCClipWavPlayer\getControl(FloatControl.Type.MASTER_GAIN)
  jm_fn_26 = ->
    if rawequal(volume, 0.0)
      return masterGainFloatControl\getMinimum()
    else
      return 20.0 * require('java.lang.Math').log10(volume)
    return
  gain = ((jm_fn_26)() + 0.0)
  masterGainFloatControl\setValue(math.max(masterGainFloatControl\getMinimum(), java_fmin(gain, masterGainFloatControl\getMaximum())))
  return
do
  jm_fn_27 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(PCClipWavPlayer, 'setVolumeF', 1, jm_fn_27, 'FLOAT:')
PCClipWavPlayer.getDuration = =>
  return java_div(self.clip_pPCClipWavPlayer\getMicrosecondLength(), 1000)
java_overload(PCClipWavPlayer, 'getDuration', 0, nil, '')
PCClipWavPlayer.update = (event) =>
  if (not rawequal(event\getLine(), self.clip_pPCClipWavPlayer)) or rawequal(self\getState(), Player.CLOSED)
    return
  if require('allbinary_java').equals(event\getType(), LineEvent.Type.STOP)
    if self.clip_pPCClipWavPlayer\isRunning() or self.clip_pPCClipWavPlayer\getFramePosition() < self.clip_pPCClipWavPlayer\getFrameLength()
      return
    self\setState(Player.PREFETCHED)
    size = self.listenersList\size()
    for index = 0, size - 1
      listener = self.listenersList\get(index)
      listener\playerUpdate(self, PlayerListener.END_OF_MEDIA, nil)
  return
do
  jm_fn_28 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'LineEvent'))
  java_overload(PCClipWavPlayer, 'update', 1, jm_fn_28, 'ClassOrInterfaceType:LineEvent')
PCClipWavPlayer.NORMAL_RATE = 100000
return PCClipWavPlayer

