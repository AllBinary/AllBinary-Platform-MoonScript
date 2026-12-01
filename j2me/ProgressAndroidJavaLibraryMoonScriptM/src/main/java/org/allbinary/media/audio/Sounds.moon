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
Sounds = {}
package.loaded['org.allbinary.media.audio.Sounds'] = Sounds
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
Player = java_lazy('javax.microedition.media.Player')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
ProgressCanvas = java_lazy('org.allbinary.graphics.canvas.transition.progress.ProgressCanvas')
ProgressCanvasFactory = java_lazy('org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
SmallIntegerSingletonFactory = java_lazy('org.allbinary.logic.math.SmallIntegerSingletonFactory')
Sound = java_lazy('org.allbinary.media.audio.Sound')
SoundStrings = java_lazy('org.allbinary.media.audio.SoundStrings')
SoundsFactoryInterface = java_lazy('org.allbinary.media.audio.SoundsFactoryInterface')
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
Sounds.__index = Sounds
Sounds.className = 'Sounds'
Sounds.javaClassName = 'org.allbinary.media.audio.Sounds'
Sounds._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.soundStrings = SoundStrings.getInstance()
  if self.soundsFactoryInterface == nil
    self.soundsFactoryInterface = nil
  return
Sounds._jinit = (self, soundsFactoryInterface) ->
  Sounds._init_fields(self)
  self.soundsFactoryInterface = soundsFactoryInterface
  return self
Sounds.new = (...) ->
  self = setmetatable({}, Sounds)
  Sounds._jinit(self, ...)
  return self
Sounds.init = =>
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.INIT)
  commonLabels = CommonLabels.getInstance()
  progressCanvas = ProgressCanvasFactory.getInstance()
  self.soundsFactoryInterface\init()
  soundInterfaceArray = self.soundsFactoryInterface\getSoundInterfaceArray()
  smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
  indexInteger = nil
  indexString = nil
  stringBuffer = StringMaker.new()
  for i = 0, (soundInterfaceArray.n or (#soundInterfaceArray)) - 1
    soundInterfaceCanBeNull = soundInterfaceArray[i + 1]
    if not rawequal(soundInterfaceCanBeNull, nil)
      indexInteger = smallIntegerSingletonFactory\getAt(i)
      indexString = tostring(indexInteger)
      stringBuffer\delete(0, stringBuffer\length())
      stringBuffer\append(commonLabels.INDEX_LABEL)
      stringBuffer\append(indexString)
      stringBuffer\append(self.soundStrings.SOUND)
      stringBuffer\append((getmetatable(soundInterfaceCanBeNull).javaClassName or getmetatable(soundInterfaceCanBeNull).className))
      self.logUtil\putF(tostring(stringBuffer), self, self.commonStrings.INIT)
      soundInterfaceCanBeNull\init()
      progressCanvas\addNormalPortion(100, tostring(StringMaker.new()\append(self.soundStrings.INIT_SOUND)\append(indexString)))
  self.soundsFactoryInterface\setInitialized(true)
  self.logUtil\putF(self.commonStrings.END, self, self.commonStrings.INIT)
  return
Sounds.stopAll = =>
  self.logUtil\putF(self.commonStrings.START, self, self.soundStrings.STOP_ALL)
  soundInterfaceArray = self.soundsFactoryInterface\getSoundInterfaceArray()
  progressCanvas = ProgressCanvasFactory.getInstance()
  player = nil
  for index = 0, (soundInterfaceArray.n or (#soundInterfaceArray)) - 1
    if not rawequal(soundInterfaceArray[index + 1], nil)
      player = soundInterfaceArray[index + 1]\getPlayerP()
      if not rawequal(player, nil)
        player\stop()
        progressCanvas\addPortion(100, self.soundStrings.STOPPING_SOUND, index)
  return
Sounds.closeAll = =>
  self.logUtil\putF(self.commonStrings.START, self, self.soundStrings.CLOSE_ALL)
  soundInterfaceArray = self.soundsFactoryInterface\getSoundInterfaceArray()
  progressCanvas = ProgressCanvasFactory.getInstance()
  player = nil
  for index = 0, (soundInterfaceArray.n or (#soundInterfaceArray)) - 1
    if not rawequal(soundInterfaceArray[index + 1], nil)
      player = soundInterfaceArray[index + 1]\getPlayerP()
      if not rawequal(player, nil)
        player\close()
        progressCanvas\addPortion(100, self.soundStrings.CLOSING_SOUND, index)
  return
return Sounds

