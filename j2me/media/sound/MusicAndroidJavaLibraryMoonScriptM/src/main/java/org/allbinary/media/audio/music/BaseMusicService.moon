-- Generated Code Do Not Modify
-- package org.allbinary.media.audio.music
BaseMusicService = {}
package.loaded['org.allbinary.media.audio.music.BaseMusicService'] = BaseMusicService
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
  if self.baseMusicService_pMusicRunnable == nil
    self.baseMusicService_pMusicRunnable = nil
  if self.player_pMusicRunnable == nil
    self.player_pMusicRunnable = nil
  if self.intent_pMusicRunnable == nil
    self.intent_pMusicRunnable = nil
  return
MusicRunnable._jinit = (self, baseMusicService, player, intent) ->
  java_super_init(ARunnable, self)
  MusicRunnable._init_fields(self)
  self.baseMusicService_pMusicRunnable = baseMusicService
  self.player_pMusicRunnable = player
  self.intent_pMusicRunnable = intent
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
    while self.player_pMusicRunnable\isPlaying()
      logUtil\putF(self.baseMusicService_pMusicRunnable.WAITING_FOR_MUSIC_TO_END_pBaseMusicService, self, commonStateStrings.ON_START_COMMAND)
      require('java.lang.Thread').sleep(1200)
    self.baseMusicService_pMusicRunnable\onStartCommandIntent(self.intent_pMusicRunnable)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      logUtil\put(commonStrings.EXCEPTION, self, commonStateStrings.ON_START_COMMAND, e)
  if not try_ok
    error(try_error, 0)
  return
java_overload(MusicRunnable, 'run', 0, nil, '')
BaseMusicService._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pBaseMusicService = CommonStrings.getInstance()
  self.commonStateStrings_pBaseMusicService = CommonStateStrings.getInstance()
  self.ALREADY_PLAYING_pBaseMusicService = 'This is one song per music service'
  self.WAITING_FOR_MUSIC_TO_END_pBaseMusicService = 'Waiting for music to end'
  self.player_pBaseMusicService = NullAndroidCanvas.NULL_MEDIA_PLAYER
  self.songId_pBaseMusicService = -(1)
  self.leftVolume_pBaseMusicService = -(1)
  self.rightVolume_pBaseMusicService = -(1)
  return
BaseMusicService._jinit = (self) ->
  java_super_init(Service, self)
  BaseMusicService._init_fields(self)
  return self
BaseMusicService.new = ->
  return BaseMusicService._jinit(setmetatable({}, BaseMusicService))
BaseMusicService.onBind = (intent) =>
  self.logUtil\putF(self.commonStrings_pBaseMusicService.START, self, self.commonStateStrings_pBaseMusicService.BIND)
  return nil
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Intent'))
  java_overload(BaseMusicService, 'onBind', 1, jm_fn_5, 'ClassOrInterfaceType:Intent')
BaseMusicService.onCreate = =>
  self.logUtil\putF(self.commonStrings_pBaseMusicService.START, self, self.commonStateStrings_pBaseMusicService.CREATE)
  return
java_overload(BaseMusicService, 'onCreate', 0, nil, '')
BaseMusicService.onDestroy = =>
  self.logUtil\putF(self.commonStrings_pBaseMusicService.START, self, self.commonStateStrings_pBaseMusicService.DESTROY)
  if not rawequal(self.player_pBaseMusicService, NullAndroidCanvas.NULL_MEDIA_PLAYER)
    self.logUtil\putF(self.commonStrings_pBaseMusicService.START, self, self.commonStateStrings_pBaseMusicService.PAUSE)
    self.player_pBaseMusicService\stop()
    self.player_pBaseMusicService\reset()
    self.player_pBaseMusicService\release()
  return
java_overload(BaseMusicService, 'onDestroy', 0, nil, '')
BaseMusicService.pause = =>
  if not rawequal(self.player_pBaseMusicService, NullAndroidCanvas.NULL_MEDIA_PLAYER)
    self.logUtil\putF(self.commonStrings_pBaseMusicService.START, self, self.commonStateStrings_pBaseMusicService.PAUSE)
    self.player_pBaseMusicService\pause()
  return
java_overload(BaseMusicService, 'pause', 0, nil, '')
BaseMusicService.resume = =>
  if (not rawequal(self.player_pBaseMusicService, NullAndroidCanvas.NULL_MEDIA_PLAYER)) and (not (self.player_pBaseMusicService\isPlaying()))
    self.logUtil\putF(self.commonStrings_pBaseMusicService.START, self, self.commonStateStrings_pBaseMusicService.RESUME)
    self.player_pBaseMusicService\start()
  return
java_overload(BaseMusicService, 'resume', 0, nil, '')
BaseMusicService.start = =>
  self.player_pBaseMusicService = MediaPlayer.create(self, self.songId_pBaseMusicService)
  self.player_pBaseMusicService\setVolume(((self.leftVolume_pBaseMusicService + 0.0)) / 100.0, ((self.rightVolume_pBaseMusicService + 0.0)) / 100.0)
  self.player_pBaseMusicService\setLooping(false)
  self.player_pBaseMusicService\start()
  return
java_overload(BaseMusicService, 'start', 0, nil, '')
BaseMusicService.onStart = (intent, startid) =>
  self\onStartCommandIntent(intent)
  self.logUtil\putF(self.commonStrings_pBaseMusicService.START, self, self.commonStateStrings_pBaseMusicService.START)
  return
do
  jm_fn_6 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Intent')) and type(java_a2) == 'number'
  java_overload(BaseMusicService, 'onStart', 2, jm_fn_6, 'ClassOrInterfaceType:Intent,INT:')
BaseMusicService.onStartCommand = (intent, flags, startId) =>
  self\onStartCommandIntent(intent)
  return Service.START_STICKY
do
  jm_fn_7 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Intent')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(BaseMusicService, 'onStartCommand', 3, jm_fn_7, 'ClassOrInterfaceType:Intent,INT:,INT:')
BaseMusicService.onStartCommandIntent = (intent) =>
  self.logUtil\putF(self.commonStrings_pBaseMusicService.START, self, self.commonStateStrings_pBaseMusicService.ON_START_COMMAND)
  musicStrings = MusicStrings.getInstance()
  if not rawequal(intent, nil)
    command = intent\getIntExtra(self.commonStateStrings_pBaseMusicService.ON_START_COMMAND, -(1))
    self.logUtil\putF(CommonLabels.getInstance().COMMAND_LABEL + command, self, self.commonStateStrings_pBaseMusicService.ON_START_COMMAND)
    if rawequal(command, 1)
      self\pause()
      return
    elseif rawequal(command, 2)
      self\resume()
      return
    else
      self.songId_pBaseMusicService = intent\getIntExtra(musicStrings.SONG_EXTRA, -(1))
      self.leftVolume_pBaseMusicService = intent\getIntExtra(musicStrings.LEFT_VOLUME, -(1))
      self.rightVolume_pBaseMusicService = intent\getIntExtra(musicStrings.RIGHT_VOLUME, -(1))
  else
    error(require('java.lang.RuntimeException').new('Started service without intent'), 0)
  if not rawequal(self.songId_pBaseMusicService, -(1))
    collectgarbage()
    if (not rawequal(self.player_pBaseMusicService, NullAndroidCanvas.NULL_MEDIA_PLAYER)) and self.player_pBaseMusicService\isPlaying()
      player = self.player_pBaseMusicService
      self.logUtil\putF(self.ALREADY_PLAYING_pBaseMusicService, self, self.commonStateStrings_pBaseMusicService.ON_START_COMMAND)
      runnable = MusicRunnable.new(self, player, intent)
      thread = require('java.lang.Thread').new(runnable)
      thread\start()
      return
    self\start()
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Intent'))
  java_overload(BaseMusicService, 'onStartCommandIntent', 1, jm_fn_8, 'ClassOrInterfaceType:Intent')
return BaseMusicService

