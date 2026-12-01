-- Generated Code Do Not Modify
-- package org.allbinary.media.audio.music
MusicManager = {}
package.loaded['org.allbinary.media.audio.music.MusicManager'] = MusicManager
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
  if self.musicManager == nil
    self.musicManager = nil
  return
MusicManagerPlayerListener._jinit = (self, musicManager) ->
  MusicManagerPlayerListener._init_fields(self)
  self.musicManager = musicManager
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
  PreLogUtil.put(event, self, self.musicManager.commonStrings.PROCESS)
  if rawequal(event, PlayerListener.END_OF_MEDIA) or rawequal(event, PlayerListener.STOPPED) or rawequal(event, PlayerListener.CLOSED)
    self.musicManager\reset()
  return
MusicManager._init_fields = =>
  self.commonStrings = CommonStrings.getInstance()
  self.commonSeps = CommonSeps.getInstance()
  self.basicArrayListUtil = BasicArrayListUtil.getInstance()
  self.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
  self.playerStateUtil = PlayerStateUtil.getInstance()
  self.timeDelayHelper = TimeDelayHelper.new(0)
  self.playerListener = MusicManagerPlayerListener.newEnclosed(self, self)
  self.PLAY = 'Play '
  self.SONG = ' for: '
  self.NEXT_SONG = require('allbinary_java').to_string(CommonLabels.getInstance().NEXT) .. require('allbinary_java').to_string(' Song: ')
  self.STOPPING = 'Stopping Current Song: '
  self.ENDING = 'Ending Current Song: '
  self.WAITING_FOR_MEDIA_TO_END = 'Waiting for media to end'
  self.ALREADY_PLAYING = 'Already Playing: '
  self.ALREADY_ENDED = 'Last Song already ended: '
  if self.songList == nil
    self.songList = nil
  self.currentSongSound = NoSound.getInstance()
  self.nextSongSound = NoSound.getInstance()
  if self.reset_f == nil
    self.reset_f = false
  if self.noDuration == nil
    self.noDuration = false
  self.stopped = true
  return
MusicManager._jinit = (self, musicServiceClass, songList) ->
  MusicManager._init_fields(self)
  self.songList = songList
  return self
MusicManager.new = (...) ->
  self = setmetatable({}, MusicManager)
  MusicManager._jinit(self, ...)
  return self
MusicManager.startNewSong = =>
  if rawequal(self.nextSongSound, NoSound.getInstance())
    randomSongSound = self.basicArrayListUtil\getRandom(self.songList)
    self\nextSong(randomSongSound, 0, 0)
  self\process()
  return
MusicManager.nextSong = (nextSongSound, leftVolume, rightVolume) =>
  PreLogUtil.put(tostring(StringMaker.new()\append(self.NEXT_SONG)\append(nextSongSound\getResource())), self, self.commonStrings.PROCESS)
  self.nextSongSound = nextSongSound
  self\reset()
  self.stopped = false
  return
MusicManager.reset = =>
  self.reset_f = true
  return
MusicManager.process = =>
  jm_fn_3 = ->
    if self.stopped
      do
        return '__jreturn'
    if rawequal(self.songList\size(), 0)
      do
        return '__jreturn'
    if (self.timeDelayHelper\isTime(self.gameTickTimeDelayHelper.startTime) and (not (self.noDuration))) or self.reset_f
      self.reset_f = false
      self.noDuration = false
      endingCurrentSongSound = self.currentSongSound
      nextSongSound = self.nextSongSound
      self.nextSongSound = NoSound.getInstance()
      if rawequal(nextSongSound, NoSound.getInstance())
        self.currentSongSound = BasicArrayListUtil.getInstance()\getRandom(self.songList)
      else
        self.currentSongSound = nextSongSound
      startingCurrentSongSound = self.currentSongSound
      duration = java_int(self.currentSongSound\getDuration())
      self.timeDelayHelper.delay = duration
      if duration <= 0
        NO_DURATION_FOR = 'No Duration for: '
        PreLogUtil.put(tostring(StringMaker.new()\append(NO_DURATION_FOR)\append(self.currentSongSound\getResource())), self, self.commonStrings.PROCESS)
        self.currentSongSound\getPlayerP()\addPlayerListener(self.playerListener)
        self.noDuration = true
      if not rawequal(endingCurrentSongSound, NoSound.getInstance())
        if rawequal(endingCurrentSongSound, startingCurrentSongSound) and rawequal(endingCurrentSongSound\getPlayerP()\getState(), Player.STARTED)
          PreLogUtil.put(tostring(StringMaker.new()\append(self.ALREADY_PLAYING)\append(endingCurrentSongSound\getResource())), self, self.commonStrings.PROCESS)
          PreLogUtil.put(tostring(StringMaker.new()\append(self.STOPPING)\append(endingCurrentSongSound\getResource())\append(self.SONG)\appendlong(duration)), self, self.commonStrings.PROCESS)
          endingCurrentSongSound\getPlayerP()\stop()
          self\waitForStateChange(endingCurrentSongSound, startingCurrentSongSound)
        else
          if rawequal(endingCurrentSongSound\getPlayerP()\getState(), Player.STARTED)
            PreLogUtil.put(tostring(StringMaker.new()\append(self.STOPPING)\append(endingCurrentSongSound\getResource())\append(self.SONG)\appendlong(duration)), self, self.commonStrings.PROCESS)
            endingCurrentSongSound\getPlayerP()\stop()
            self\waitForStateChange(endingCurrentSongSound, startingCurrentSongSound)
          else
            PreLogUtil.put(tostring(StringMaker.new()\append(self.ALREADY_ENDED)\append(self.PLAY)\append(startingCurrentSongSound\getResource())), self, self.commonStrings.PROCESS)
            if AvianUtil.isAvian()
              endingCurrentSongSound\getPlayerP()\stop()
              startingCurrentSongSound\getPlayerP()\stop()
            startingCurrentSongSound\getPlayerP()\start()
      else
        PreLogUtil.put(tostring(StringMaker.new()\append(self.PLAY)\append(self.currentSongSound\getResource())\append(self.SONG)\appendlong(duration)), self, self.commonStrings.PROCESS)
        self.currentSongSound\getPlayerP()\start()
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    resource = StringUtil.getInstance().EMPTY_STRING
    if not rawequal(self.currentSongSound, NoSound.getInstance())
      resource = self.currentSongSound\getResource()
    PreLogUtil.putOE(require('allbinary_java').to_string(self.commonStrings.EXCEPTION_LABEL) .. require('allbinary_java').to_string(resource), self, self.commonStrings.PROCESS, e)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
MusicManager.waitForStateChange = (endingCurrentSongSound, startingCurrentSongSound) =>
  while rawequal(endingCurrentSongSound\getPlayerP()\getState(), Player.STARTED)
    PreLogUtil.put(self.WAITING_FOR_MEDIA_TO_END, self, self.commonStrings.PROCESS)
    require('java.lang.Thread').sleep(100)
  PreLogUtil.put(tostring(StringMaker.new()\append(self.playerStateUtil\convert(endingCurrentSongSound\getPlayerP()\getState()))\append(self.commonSeps.SPACE)\append(self.PLAY)\append(startingCurrentSongSound\getResource())), self, self.commonStrings.PROCESS)
  startingCurrentSongSound\getPlayerP()\start()
  return
MusicManager.stop = =>
  jm_fn_4 = ->
    currentSongSound = self.currentSongSound
    if not rawequal(currentSongSound, NoSound.getInstance())
      self.stopped = true
      PreLogUtil.put(tostring(StringMaker.new()\append(self.ENDING)\append(currentSongSound\getResource())), self, self.commonStrings.PROCESS)
      currentSongSound\getPlayerP()\stop()
    self.timeDelayHelper\setStartTime(0)
    PreLogUtil.put(tostring(StringMaker.new()\append(self.commonStrings.END)\append(StringUtil.getInstance()\toString(currentSongSound))), self, self.commonStrings.END)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    resource = StringUtil.getInstance().EMPTY_STRING
    if not rawequal(self.currentSongSound, NoSound.getInstance())
      resource = self.currentSongSound\getResource()
    PreLogUtil.putOE(require('allbinary_java').to_string(self.commonStrings.EXCEPTION_LABEL) .. require('allbinary_java').to_string(resource), self, self.commonStrings.END, e)
  return
return MusicManager

