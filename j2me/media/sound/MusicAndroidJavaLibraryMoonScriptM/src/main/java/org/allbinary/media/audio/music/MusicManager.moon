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
Activity = java_lazy('android.app.Activity')
Context = java_lazy('android.content.Context')
Intent = java_lazy('android.content.Intent')
AndroidServicesUtil = java_lazy('org.allbinary.android.AndroidServicesUtil')
ResourceUtil = java_lazy('org.allbinary.data.resource.ResourceUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
NoSound = java_lazy('org.allbinary.media.audio.NoSound')
Sound = java_lazy('org.allbinary.media.audio.Sound')
CommonStateStrings = java_lazy('org.allbinary.string.CommonStateStrings')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
GameTickTimeDelayHelper = java_lazy('org.allbinary.time.GameTickTimeDelayHelper')
GameTickTimeDelayHelperFactory = java_lazy('org.allbinary.time.GameTickTimeDelayHelperFactory')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListUtil = java_lazy('org.allbinary.util.BasicArrayListUtil')
MusicStrings = java_lazy('org.allbinary.media.audio.music.MusicStrings')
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
MusicManager.__index = MusicManager
MusicManager.className = 'MusicManager'
MusicManager.javaClassName = 'org.allbinary.media.audio.music.MusicManager'
MusicManager._init_fields = =>
  self.PLAY_pMusicManager = 'Play '
  self.FOR_pMusicManager = ' for: '
  self.commonStrings_pMusicManager = CommonStrings.getInstance()
  self.musicStrings_pMusicManager = MusicStrings.getInstance()
  self.commonStateStrings_pMusicManager = CommonStateStrings.getInstance()
  self.basicArrayListUtil_pMusicManager = BasicArrayListUtil.getInstance()
  self.resourceUtil_pMusicManager = ResourceUtil.getInstance()
  self.androidServicesUtil_pMusicManager = AndroidServicesUtil.getInstance()
  self.gameTickTimeDelayHelper_pMusicManager = GameTickTimeDelayHelperFactory.getInstance()
  self.timeDelayHelper_pMusicManager = TimeDelayHelper.new(0)
  self.timeDelayHelper2_pMusicManager = TimeDelayHelper.new(1200)
  if self.songList_pMusicManager == nil
    self.songList_pMusicManager = nil
  self.currentSongSound_pMusicManager = NoSound.getInstance()
  self.nextSongSound_pMusicManager = NoSound.getInstance()
  self.leftVolume_pMusicManager = 100
  self.rightVolume_pMusicManager = 100
  if self.musicServiceClass_pMusicManager == nil
    self.musicServiceClass_pMusicManager = nil
  if self.currentIntent_pMusicManager == nil
    self.currentIntent_pMusicManager = nil
  return
MusicManager._jinit = (self, musicServiceClass, songList) ->
  MusicManager._init_fields(self)
  PreLogUtil.put(self.commonStateStrings_pMusicManager.CONTEXT + self.resourceUtil_pMusicManager\getContext(), self, self.commonStrings_pMusicManager.CONSTRUCTOR)
  self.musicServiceClass_pMusicManager = musicServiceClass
  self.currentIntent_pMusicManager = Intent.new(self.resourceUtil_pMusicManager\getContext(), musicServiceClass)
  self.songList_pMusicManager = songList
  return self
MusicManager.new = (...) ->
  self = setmetatable({}, MusicManager)
  MusicManager._jinit(self, ...)
  return self
MusicManager.nextSong = (nextSongSound, leftVolume, rightVolume) =>
  if rawequal(nextSongSound, nil)
    nextSongSound = NoSound.getInstance()
  self.nextSongSound_pMusicManager = nextSongSound
  self.leftVolume_pMusicManager = leftVolume
  self.rightVolume_pMusicManager = rightVolume
  self\reset()
  return
MusicManager.reset = =>
  self.timeDelayHelper_pMusicManager.delay = 0
  return
MusicManager.process = =>
  if rawequal(self.songList_pMusicManager\size(), 0)
    return
  if self.timeDelayHelper_pMusicManager\isTime(self.gameTickTimeDelayHelper_pMusicManager.startTime)
    self\startNewSong()
    return
  if self.timeDelayHelper2_pMusicManager\isTime(self.gameTickTimeDelayHelper_pMusicManager.startTime)
    if self.androidServicesUtil_pMusicManager\isServiceRunning((self.musicServiceClass_pMusicManager.javaClassName or self.musicServiceClass_pMusicManager.className))
      nil
    else
      self\startNewSong()
  return
MusicManager.show = =>
  do
    index = self.songList_pMusicManager\size()
    jm_fn_3 = ->
      java_v = (((index - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      index = java_v
      return java_v
    while (jm_fn_3)() >= 0
      sound = self.songList_pMusicManager\get(index)
      duration = sound\getDuration()
      PreLogUtil.put(require('allbinary_java').to_string(StringMaker.new()\append(self.PLAY_pMusicManager)\append(sound\getResource())\append(self.FOR_pMusicManager)\appendlong(duration)), self, self.commonStrings_pMusicManager.PROCESS)
  return
MusicManager.startNewSong = =>
  jm_fn_4 = ->
    self.resourceUtil_pMusicManager\getContext()\stopService(self.currentIntent_pMusicManager)
    if rawequal(self.nextSongSound_pMusicManager, NoSound.getInstance())
      self.currentSongSound_pMusicManager = self.basicArrayListUtil_pMusicManager\getRandom(self.songList_pMusicManager)
    else
      self.currentSongSound_pMusicManager = self.nextSongSound_pMusicManager
      self.nextSongSound_pMusicManager = NoSound.getInstance()
    duration = self.currentSongSound_pMusicManager\getDuration()
    PreLogUtil.put(require('allbinary_java').to_string(StringMaker.new()\append(self.PLAY_pMusicManager)\append(self.currentSongSound_pMusicManager\getResource())\append(self.FOR_pMusicManager)\appendlong(duration)), self, self.commonStrings_pMusicManager.PROCESS)
    self.timeDelayHelper_pMusicManager.delay = (((duration) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    self.currentIntent_pMusicManager\putExtra(self.musicStrings_pMusicManager.SONG_EXTRA, require('allbinary_java').number_value(self.resourceUtil_pMusicManager\getResourceId(self.currentSongSound_pMusicManager\getResource()), 'intValue'))
    self.currentIntent_pMusicManager\putExtra(self.musicStrings_pMusicManager.LEFT_VOLUME, self.leftVolume_pMusicManager)
    self.currentIntent_pMusicManager\putExtra(self.musicStrings_pMusicManager.RIGHT_VOLUME, self.rightVolume_pMusicManager)
    self.resourceUtil_pMusicManager\getContext()\startService(self.currentIntent_pMusicManager)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      resource = StringUtil.getInstance().EMPTY_STRING
      if not rawequal(self.currentSongSound_pMusicManager, nil)
        resource = self.currentSongSound_pMusicManager\getResource()
      PreLogUtil.putOE(require('allbinary_java').to_string(self.commonStrings_pMusicManager.EXCEPTION_LABEL) .. require('allbinary_java').to_string(resource), self, self.commonStrings_pMusicManager.PROCESS, e)
  if not try_ok
    error(try_error, 0)
  return
MusicManager.stop = =>
  self.resourceUtil_pMusicManager\getContext()\stopService(self.currentIntent_pMusicManager)
  return
MusicManager.pause = (activity, musicServiceClass) ->
  commonStateStrings = CommonStateStrings.getInstance()
  musicPauseIntent = Intent.new(activity, musicServiceClass)
  musicPauseIntent\putExtra(commonStateStrings.ON_START_COMMAND, 1)
  activity\startService(musicPauseIntent)
  return
MusicManager.resume = (activity, musicServiceClass) ->
  if AndroidServicesUtil.getInstance()\isServiceRunning((musicServiceClass.javaClassName or musicServiceClass.className))
    commonStateStrings = CommonStateStrings.getInstance()
    musicResumeIntent = Intent.new(activity, musicServiceClass)
    musicResumeIntent\putExtra(commonStateStrings.ON_START_COMMAND, 2)
    activity\startService(musicResumeIntent)
  return
return MusicManager

