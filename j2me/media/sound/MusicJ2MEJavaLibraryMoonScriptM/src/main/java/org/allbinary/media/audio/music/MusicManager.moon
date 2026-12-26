-- Generated Code Do Not Modify
-- package org.allbinary.media.audio.music
MusicManager = {}
package.loaded['org.allbinary.media.audio.music.MusicManager'] = MusicManager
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
Player = java_lazy('javax.microedition.media.Player')
PlayerListener = java_lazy('javax.microedition.media.PlayerListener')
AvianUtil = java_lazy('org.allbinary.AvianUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
NoSound = java_lazy('org.allbinary.media.audio.NoSound')
PlayerStateUtil = java_lazy('org.allbinary.media.audio.PlayerStateUtil')
Sound = java_lazy('org.allbinary.media.audio.Sound')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
GameTickTimeDelayHelper = java_lazy('org.allbinary.time.GameTickTimeDelayHelper')
GameTickTimeDelayHelperFactory = java_lazy('org.allbinary.time.GameTickTimeDelayHelperFactory')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListUtil = java_lazy('org.allbinary.util.BasicArrayListUtil')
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
MusicManager.__index = MusicManager
MusicManager.className = 'MusicManager'
MusicManager.javaClassName = 'org.allbinary.media.audio.music.MusicManager'
MusicManagerPlayerListener = {}
MusicManagerPlayerListener.__index = MusicManagerPlayerListener
MusicManagerPlayerListener.className = 'MusicManagerPlayerListener'
MusicManagerPlayerListener.javaClassName = 'org.allbinary.media.audio.music.MusicManager$MusicManagerPlayerListener'
MusicManagerPlayerListener.java_implements = ' PlayerListener '
MusicManagerPlayerListener.java_interfaces = ->
  return {PlayerListener}
MusicManager.MusicManagerPlayerListener = MusicManagerPlayerListener
MusicManagerPlayerListener._init_fields = =>
  if self.musicManager_pMusicManagerPlayerListener == nil
    self.musicManager_pMusicManagerPlayerListener = nil
  return
MusicManagerPlayerListener._jinit = (self, musicManager) ->
  MusicManagerPlayerListener._init_fields(self)
  self.musicManager_pMusicManagerPlayerListener = musicManager
  return self
MusicManagerPlayerListener.new = (...) ->
  self = setmetatable({}, MusicManagerPlayerListener)
  MusicManagerPlayerListener._jinit(self, ...)
  return self
MusicManagerPlayerListener.newEnclosed = (outer, ...) ->
  self = setmetatable({__javaOuter: outer}, MusicManagerPlayerListener)
  MusicManagerPlayerListener._jinit(self, ...)
  return self
MusicManagerPlayerListener.playerUpdate = (player, event, eventData) =>
  PreLogUtil.put(event, self, self.musicManager_pMusicManagerPlayerListener.commonStrings_pMusicManager.PROCESS)
  if rawequal(event, PlayerListener.END_OF_MEDIA) or rawequal(event, PlayerListener.STOPPED) or rawequal(event, PlayerListener.CLOSED)
    self.musicManager_pMusicManagerPlayerListener\reset()
  return
MusicManager._init_fields = =>
  self.commonStrings_pMusicManager = CommonStrings.getInstance()
  self.commonSeps_pMusicManager = CommonSeps.getInstance()
  self.basicArrayListUtil_pMusicManager = BasicArrayListUtil.getInstance()
  self.gameTickTimeDelayHelper_pMusicManager = GameTickTimeDelayHelperFactory.getInstance()
  self.playerStateUtil_pMusicManager = PlayerStateUtil.getInstance()
  self.timeDelayHelper_pMusicManager = TimeDelayHelper.new(0)
  self.playerListener_pMusicManager = MusicManagerPlayerListener.newEnclosed(self, self)
  self.PLAY_pMusicManager = 'Play '
  self.SONG_pMusicManager = ' for: '
  self.NEXT_SONG_pMusicManager = require('allbinary_java').to_string(CommonLabels.getInstance().NEXT) .. ' Song: '
  self.STOPPING_pMusicManager = 'Stopping Current Song: '
  self.ENDING_pMusicManager = 'Ending Current Song: '
  self.WAITING_FOR_MEDIA_TO_END_pMusicManager = 'Waiting for media to end'
  self.ALREADY_PLAYING_pMusicManager = 'Already Playing: '
  self.ALREADY_ENDED_pMusicManager = 'Last Song already ended: '
  if self.songList_pMusicManager == nil
    self.songList_pMusicManager = nil
  self.currentSongSound_pMusicManager = NoSound.getInstance()
  self.nextSongSound_pMusicManager = NoSound.getInstance()
  if self.reset_f_pMusicManager == nil
    self.reset_f_pMusicManager = false
  if self.noDuration_pMusicManager == nil
    self.noDuration_pMusicManager = false
  self.stopped_pMusicManager = true
  return
MusicManager._jinit = (self, musicServiceClass, songList) ->
  MusicManager._init_fields(self)
  self.songList_pMusicManager = songList
  return self
MusicManager.new = (...) ->
  self = setmetatable({}, MusicManager)
  MusicManager._jinit(self, ...)
  return self
MusicManager.startNewSong = =>
  if rawequal(self.nextSongSound_pMusicManager, NoSound.getInstance())
    randomSongSound = self.basicArrayListUtil_pMusicManager\getRandom(self.songList_pMusicManager)
    self\nextSong(randomSongSound, 0, 0)
  self\process()
  return
MusicManager.nextSong = (nextSongSound, leftVolume, rightVolume) =>
  PreLogUtil.put(require('allbinary_java').to_string(StringMaker.new()\append(self.NEXT_SONG_pMusicManager)\append(nextSongSound\getResource())), self, self.commonStrings_pMusicManager.PROCESS)
  self.nextSongSound_pMusicManager = nextSongSound
  self\reset()
  self.stopped_pMusicManager = false
  return
MusicManager.reset = =>
  self.reset_f_pMusicManager = true
  return
MusicManager.process = =>
  jm_fn_3 = ->
    if self.stopped_pMusicManager
      do
        return '__jreturn'
    if rawequal(self.songList_pMusicManager\size(), 0)
      do
        return '__jreturn'
    if (self.timeDelayHelper_pMusicManager\isTime(self.gameTickTimeDelayHelper_pMusicManager.startTime) and (not (self.noDuration_pMusicManager))) or self.reset_f_pMusicManager
      self.reset_f_pMusicManager = false
      self.noDuration_pMusicManager = false
      endingCurrentSongSound = self.currentSongSound_pMusicManager
      nextSongSound = self.nextSongSound_pMusicManager
      self.nextSongSound_pMusicManager = NoSound.getInstance()
      if rawequal(nextSongSound, NoSound.getInstance())
        self.currentSongSound_pMusicManager = BasicArrayListUtil.getInstance()\getRandom(self.songList_pMusicManager)
      else
        self.currentSongSound_pMusicManager = nextSongSound
      startingCurrentSongSound = self.currentSongSound_pMusicManager
      duration = self.currentSongSound_pMusicManager\getDuration()
      self.timeDelayHelper_pMusicManager.delay = (((duration) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      self.timeDelayHelper_pMusicManager\setStartTime(self.gameTickTimeDelayHelper_pMusicManager.startTime)
      if duration <= 0
        NO_DURATION_FOR = 'No Duration for: '
        PreLogUtil.put(require('allbinary_java').to_string(StringMaker.new()\append(NO_DURATION_FOR)\append(self.currentSongSound_pMusicManager\getResource())), self, self.commonStrings_pMusicManager.PROCESS)
        self.currentSongSound_pMusicManager\getPlayerP()\addPlayerListener(self.playerListener_pMusicManager)
        self.noDuration_pMusicManager = true
      if not rawequal(endingCurrentSongSound, NoSound.getInstance())
        if rawequal(endingCurrentSongSound, startingCurrentSongSound) and rawequal(endingCurrentSongSound\getPlayerP()\getState(), Player.STARTED)
          PreLogUtil.put(require('allbinary_java').to_string(StringMaker.new()\append(self.ALREADY_PLAYING_pMusicManager)\append(endingCurrentSongSound\getResource())), self, self.commonStrings_pMusicManager.PROCESS)
          PreLogUtil.put(require('allbinary_java').to_string(StringMaker.new()\append(self.STOPPING_pMusicManager)\append(endingCurrentSongSound\getResource())\append(self.SONG_pMusicManager)\appendlong(duration)), self, self.commonStrings_pMusicManager.PROCESS)
          endingCurrentSongSound\getPlayerP()\stop()
          self\waitForStateChange(endingCurrentSongSound, startingCurrentSongSound)
        else
          if rawequal(endingCurrentSongSound\getPlayerP()\getState(), Player.STARTED)
            PreLogUtil.put(require('allbinary_java').to_string(StringMaker.new()\append(self.STOPPING_pMusicManager)\append(endingCurrentSongSound\getResource())\append(self.SONG_pMusicManager)\appendlong(duration)), self, self.commonStrings_pMusicManager.PROCESS)
            endingCurrentSongSound\getPlayerP()\stop()
            self\waitForStateChange(endingCurrentSongSound, startingCurrentSongSound)
          else
            PreLogUtil.put(require('allbinary_java').to_string(StringMaker.new()\append(self.ALREADY_ENDED_pMusicManager)\append(self.PLAY_pMusicManager)\append(startingCurrentSongSound\getResource())), self, self.commonStrings_pMusicManager.PROCESS)
            if AvianUtil.isAvian()
              endingCurrentSongSound\getPlayerP()\stop()
              startingCurrentSongSound\getPlayerP()\stop()
            startingCurrentSongSound\getPlayerP()\start()
      else
        PreLogUtil.put(require('allbinary_java').to_string(StringMaker.new()\append(self.PLAY_pMusicManager)\append(self.currentSongSound_pMusicManager\getResource())\append(self.SONG_pMusicManager)\appendlong(duration)), self, self.commonStrings_pMusicManager.PROCESS)
        self.currentSongSound_pMusicManager\getPlayerP()\start()
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      resource = StringUtil.getInstance().EMPTY_STRING
      if not rawequal(self.currentSongSound_pMusicManager, NoSound.getInstance())
        resource = self.currentSongSound_pMusicManager\getResource()
      PreLogUtil.putOE(require('allbinary_java').to_string(self.commonStrings_pMusicManager.EXCEPTION_LABEL) .. require('allbinary_java').to_string(resource), self, self.commonStrings_pMusicManager.PROCESS, e)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
MusicManager.waitForStateChange = (endingCurrentSongSound, startingCurrentSongSound) =>
  while rawequal(endingCurrentSongSound\getPlayerP()\getState(), Player.STARTED)
    PreLogUtil.put(self.WAITING_FOR_MEDIA_TO_END_pMusicManager, self, self.commonStrings_pMusicManager.PROCESS)
    require('java.lang.Thread').sleep(100)
  PreLogUtil.put(require('allbinary_java').to_string(StringMaker.new()\append(self.playerStateUtil_pMusicManager\convert(endingCurrentSongSound\getPlayerP()\getState()))\append(self.commonSeps_pMusicManager.SPACE)\append(self.PLAY_pMusicManager)\append(startingCurrentSongSound\getResource())), self, self.commonStrings_pMusicManager.PROCESS)
  startingCurrentSongSound\getPlayerP()\start()
  return
MusicManager.stop = =>
  jm_fn_4 = ->
    currentSongSound = self.currentSongSound_pMusicManager
    if not rawequal(currentSongSound, NoSound.getInstance())
      self.stopped_pMusicManager = true
      PreLogUtil.put(require('allbinary_java').to_string(StringMaker.new()\append(self.ENDING_pMusicManager)\append(currentSongSound\getResource())), self, self.commonStrings_pMusicManager.PROCESS)
      currentSongSound\getPlayerP()\stop()
    self.timeDelayHelper_pMusicManager\setStartTime(0)
    PreLogUtil.put(require('allbinary_java').to_string(StringMaker.new()\append(self.commonStrings_pMusicManager.END)\append(StringUtil.getInstance()\toString(currentSongSound))), self, self.commonStrings_pMusicManager.END)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      resource = StringUtil.getInstance().EMPTY_STRING
      if not rawequal(self.currentSongSound_pMusicManager, NoSound.getInstance())
        resource = self.currentSongSound_pMusicManager\getResource()
      PreLogUtil.putOE(require('allbinary_java').to_string(self.commonStrings_pMusicManager.EXCEPTION_LABEL) .. require('allbinary_java').to_string(resource), self, self.commonStrings_pMusicManager.END, e)
  if not try_ok
    error(try_error, 0)
  return
return MusicManager

