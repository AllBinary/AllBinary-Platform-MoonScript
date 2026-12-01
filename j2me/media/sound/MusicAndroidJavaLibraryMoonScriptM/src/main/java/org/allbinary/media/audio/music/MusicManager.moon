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
MusicManager.__index = MusicManager
MusicManager.className = 'MusicManager'
MusicManager.javaClassName = 'org.allbinary.media.audio.music.MusicManager'
MusicManager._init_fields = =>
  self.PLAY = 'Play '
  self.FOR = ' for: '
  self.commonStrings = CommonStrings.getInstance()
  self.musicStrings = MusicStrings.getInstance()
  self.commonStateStrings = CommonStateStrings.getInstance()
  self.basicArrayListUtil = BasicArrayListUtil.getInstance()
  self.resourceUtil = ResourceUtil.getInstance()
  self.androidServicesUtil = AndroidServicesUtil.getInstance()
  self.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
  self.timeDelayHelper = TimeDelayHelper.new(0)
  self.timeDelayHelper2 = TimeDelayHelper.new(1200)
  if self.songList == nil
    self.songList = nil
  self.currentSongSound = NoSound.getInstance()
  self.nextSongSound = NoSound.getInstance()
  self.leftVolume = 100
  self.rightVolume = 100
  if self.musicServiceClass == nil
    self.musicServiceClass = nil
  if self.currentIntent == nil
    self.currentIntent = nil
  return
MusicManager._jinit = (self, musicServiceClass, songList) ->
  MusicManager._init_fields(self)
  PreLogUtil.put(self.commonStateStrings.CONTEXT + self.resourceUtil\getContext(), self, self.commonStrings.CONSTRUCTOR)
  self.musicServiceClass = musicServiceClass
  self.currentIntent = Intent.new(self.resourceUtil\getContext(), musicServiceClass)
  self.songList = songList
  return self
MusicManager.new = (...) ->
  self = setmetatable({}, MusicManager)
  MusicManager._jinit(self, ...)
  return self
MusicManager.nextSong = (nextSongSound, leftVolume, rightVolume) =>
  if rawequal(nextSongSound, nil)
    nextSongSound = NoSound.getInstance()
  self.nextSongSound = nextSongSound
  self.leftVolume = leftVolume
  self.rightVolume = rightVolume
  self\reset()
  return
MusicManager.reset = =>
  self.timeDelayHelper.delay = 0
  return
MusicManager.process = =>
  if rawequal(self.songList\size(), 0)
    return
  if self.timeDelayHelper\isTime(self.gameTickTimeDelayHelper.startTime)
    self\startNewSong()
    return
  if self.timeDelayHelper2\isTime(self.gameTickTimeDelayHelper.startTime)
    if self.androidServicesUtil\isServiceRunning((self.musicServiceClass.javaClassName or self.musicServiceClass.className))
      nil
    else
      self\startNewSong()
  return
MusicManager.show = =>
  do
    index = self.songList\size()
    jm_fn_3 = ->
      index = index - 1
      return index
    while (jm_fn_3)() >= 0
      sound = self.songList\get(index)
      duration = java_int(sound\getDuration())
      PreLogUtil.put(tostring(StringMaker.new()\append(self.PLAY)\append(sound\getResource())\append(self.FOR)\appendlong(duration)), self, self.commonStrings.PROCESS)
  return
MusicManager.startNewSong = =>
  jm_fn_4 = ->
    self.resourceUtil\getContext()\stopService(self.currentIntent)
    if rawequal(self.nextSongSound, NoSound.getInstance())
      self.currentSongSound = self.basicArrayListUtil\getRandom(self.songList)
    else
      self.currentSongSound = self.nextSongSound
      self.nextSongSound = NoSound.getInstance()
    duration = java_int(self.currentSongSound\getDuration())
    PreLogUtil.put(tostring(StringMaker.new()\append(self.PLAY)\append(self.currentSongSound\getResource())\append(self.FOR)\appendlong(duration)), self, self.commonStrings.PROCESS)
    self.timeDelayHelper.delay = duration
    self.currentIntent\putExtra(self.musicStrings.SONG_EXTRA, require('allbinary_java').number_value(self.resourceUtil\getResourceId(self.currentSongSound\getResource()), 'intValue'))
    self.currentIntent\putExtra(self.musicStrings.LEFT_VOLUME, self.leftVolume)
    self.currentIntent\putExtra(self.musicStrings.RIGHT_VOLUME, self.rightVolume)
    self.resourceUtil\getContext()\startService(self.currentIntent)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    resource = StringUtil.getInstance().EMPTY_STRING
    if not rawequal(self.currentSongSound, nil)
      resource = self.currentSongSound\getResource()
    PreLogUtil.putOE(require('allbinary_java').to_string(self.commonStrings.EXCEPTION_LABEL) .. require('allbinary_java').to_string(resource), self, self.commonStrings.PROCESS, e)
  return
MusicManager.stop = =>
  self.resourceUtil\getContext()\stopService(self.currentIntent)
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

