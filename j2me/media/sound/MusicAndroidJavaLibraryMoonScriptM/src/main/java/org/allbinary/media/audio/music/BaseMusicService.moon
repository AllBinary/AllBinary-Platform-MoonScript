-- Generated Code Do Not Modify
-- package org.allbinary.media.audio.music
BaseMusicService = {}
package.loaded['org.allbinary.media.audio.music.BaseMusicService'] = BaseMusicService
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
Service = require('android.app.Service')
Intent = java_lazy('android.content.Intent')
MediaPlayer = java_lazy('android.media.MediaPlayer')
IBinder = java_lazy('android.os.IBinder')
NullAndroidCanvas = java_lazy('org.allbinary.android.NullAndroidCanvas')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonStateStrings = java_lazy('org.allbinary.string.CommonStateStrings')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
ARunnable = require('org.allbinary.thread.ARunnable')
MusicStrings = java_lazy('org.allbinary.media.audio.music.MusicStrings')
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
BaseMusicService.__index = BaseMusicService
BaseMusicService.className = 'BaseMusicService'
BaseMusicService.javaClassName = 'org.allbinary.media.audio.music.BaseMusicService'
setmetatable(BaseMusicService, {__index: Service})
MusicRunnable = {}
MusicRunnable.__index = MusicRunnable
MusicRunnable.className = 'MusicRunnable'
MusicRunnable.javaClassName = 'org.allbinary.media.audio.music.BaseMusicService$MusicRunnable'
setmetatable(MusicRunnable, {__index: ARunnable})
BaseMusicService.MusicRunnable = MusicRunnable
MusicRunnable._init_fields = =>
  if self.baseMusicService == nil
    self.baseMusicService = nil
  if self.player == nil
    self.player = nil
  if self.intent == nil
    self.intent = nil
  return
MusicRunnable._jinit = (self, baseMusicService, player, intent) ->
  java_super_init(ARunnable, self)
  MusicRunnable._init_fields(self)
  self.baseMusicService = baseMusicService
  self.player = player
  self.intent = intent
  return self
MusicRunnable.new = (...) ->
  self = setmetatable({}, MusicRunnable)
  MusicRunnable._jinit(self, ...)
  return self
MusicRunnable.run = =>
  logUtil = LogUtil.getInstance()
  commonStrings = CommonStrings.getInstance()
  commonStateStrings = CommonStateStrings.getInstance()
  jm_fn_4 = ->
    while self.player\isPlaying()
      logUtil\putF(self.baseMusicService.WAITING_FOR_MUSIC_TO_END, self, commonStateStrings.ON_START_COMMAND)
      require('java.lang.Thread').sleep(1200)
    self.baseMusicService\onStartCommandIntent(self.intent)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    logUtil\put(commonStrings.EXCEPTION, self, commonStateStrings.ON_START_COMMAND, e)
  return
java_overload(MusicRunnable, 'run', 0)
BaseMusicService._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.commonStateStrings = CommonStateStrings.getInstance()
  self.ALREADY_PLAYING = 'This is one song per music service'
  self.WAITING_FOR_MUSIC_TO_END = 'Waiting for music to end'
  self.player = NullAndroidCanvas.NULL_MEDIA_PLAYER
  self.songId = -1
  self.leftVolume = -1
  self.rightVolume = -1
  return
BaseMusicService._jinit = (self) ->
  java_super_init(Service, self)
  BaseMusicService._init_fields(self)
  return self
BaseMusicService.new = ->
  return BaseMusicService._jinit(setmetatable({}, BaseMusicService))
BaseMusicService.onBind = (intent) =>
  self.logUtil\putF(self.commonStrings.START, self, self.commonStateStrings.BIND)
  return nil
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Intent'))
  java_overload(BaseMusicService, 'onBind', 1, jm_fn_5)
BaseMusicService.onCreate = =>
  self.logUtil\putF(self.commonStrings.START, self, self.commonStateStrings.CREATE)
  return
java_overload(BaseMusicService, 'onCreate', 0)
BaseMusicService.onDestroy = =>
  self.logUtil\putF(self.commonStrings.START, self, self.commonStateStrings.DESTROY)
  if not rawequal(self.player, NullAndroidCanvas.NULL_MEDIA_PLAYER)
    self.logUtil\putF(self.commonStrings.START, self, self.commonStateStrings.PAUSE)
    self.player\stop()
    self.player\reset()
    self.player\release()
  return
java_overload(BaseMusicService, 'onDestroy', 0)
BaseMusicService.pause = =>
  if not rawequal(self.player, NullAndroidCanvas.NULL_MEDIA_PLAYER)
    self.logUtil\putF(self.commonStrings.START, self, self.commonStateStrings.PAUSE)
    self.player\pause()
  return
java_overload(BaseMusicService, 'pause', 0)
BaseMusicService.resume = =>
  if (not rawequal(self.player, NullAndroidCanvas.NULL_MEDIA_PLAYER)) and (not (self.player\isPlaying()))
    self.logUtil\putF(self.commonStrings.START, self, self.commonStateStrings.RESUME)
    self.player\start()
  return
java_overload(BaseMusicService, 'resume', 0)
BaseMusicService.start = =>
  self.player = MediaPlayer.create(self, self.songId)
  self.player\setVolume(((self.leftVolume + 0.0)) / 100.0, ((self.rightVolume + 0.0)) / 100.0)
  self.player\setLooping(false)
  self.player\start()
  return
java_overload(BaseMusicService, 'start', 0)
BaseMusicService.onStart = (intent, startid) =>
  self\onStartCommandIntent(intent)
  self.logUtil\putF(self.commonStrings.START, self, self.commonStateStrings.START)
  return
do
  jm_fn_6 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Intent')) and type(java_a2) == 'number'
  java_overload(BaseMusicService, 'onStart', 2, jm_fn_6)
BaseMusicService.onStartCommand = (intent, flags, startId) =>
  self\onStartCommandIntent(intent)
  return Service.START_STICKY
do
  jm_fn_7 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Intent')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(BaseMusicService, 'onStartCommand', 3, jm_fn_7)
BaseMusicService.onStartCommandIntent = (intent) =>
  self.logUtil\putF(self.commonStrings.START, self, self.commonStateStrings.ON_START_COMMAND)
  musicStrings = MusicStrings.getInstance()
  if not rawequal(intent, nil)
    command = intent\getIntExtra(self.commonStateStrings.ON_START_COMMAND, -1)
    self.logUtil\putF(CommonLabels.getInstance().COMMAND_LABEL + command, self, self.commonStateStrings.ON_START_COMMAND)
    if rawequal(command, 1)
      self\pause()
      return
    elseif rawequal(command, 2)
      self\resume()
      return
    else
      self.songId = intent\getIntExtra(musicStrings.SONG_EXTRA, -1)
      self.leftVolume = intent\getIntExtra(musicStrings.LEFT_VOLUME, -1)
      self.rightVolume = intent\getIntExtra(musicStrings.RIGHT_VOLUME, -1)
  else
    error(require('java.lang.RuntimeException').new('Started service without intent'), 0)
  if not rawequal(self.songId, -1)
    collectgarbage()
    if (not rawequal(self.player, NullAndroidCanvas.NULL_MEDIA_PLAYER)) and self.player\isPlaying()
      player = self.player
      self.logUtil\putF(self.ALREADY_PLAYING, self, self.commonStateStrings.ON_START_COMMAND)
      runnable = MusicRunnable.new(self, player, intent)
      thread = require('java.lang.Thread').new(runnable)
      thread\start()
      return
    self\start()
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Intent'))
  java_overload(BaseMusicService, 'onStartCommandIntent', 1, jm_fn_8)
return BaseMusicService

