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
Sounds.__index = Sounds
Sounds.className = 'Sounds'
Sounds.javaClassName = 'org.allbinary.media.audio.Sounds'
Sounds._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pSounds = CommonStrings.getInstance()
  self.soundStrings_pSounds = SoundStrings.getInstance()
  if self.soundsFactoryInterface_pSounds == nil
    self.soundsFactoryInterface_pSounds = nil
  return
Sounds._jinit = (self, soundsFactoryInterface) ->
  Sounds._init_fields(self)
  self.soundsFactoryInterface_pSounds = soundsFactoryInterface
  return self
Sounds.new = (...) ->
  self = setmetatable({}, Sounds)
  Sounds._jinit(self, ...)
  return self
Sounds.init = =>
  self.logUtil\putF(self.commonStrings_pSounds.START, self, self.commonStrings_pSounds.INIT)
  commonLabels = CommonLabels.getInstance()
  progressCanvas = ProgressCanvasFactory.getInstance()
  self.soundsFactoryInterface_pSounds\init()
  soundInterfaceArray = self.soundsFactoryInterface_pSounds\getSoundInterfaceArray()
  smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
  indexInteger = nil
  indexString = nil
  stringBuffer = StringMaker.new()
  for i = 0, (soundInterfaceArray.n or (#soundInterfaceArray)) - 1
    soundInterfaceCanBeNull = soundInterfaceArray[i + 1]
    if not rawequal(soundInterfaceCanBeNull, nil)
      indexInteger = smallIntegerSingletonFactory\getAt(i)
      indexString = require('allbinary_java').to_string(indexInteger)
      stringBuffer\delete(0, stringBuffer\length())
      stringBuffer\append(commonLabels.INDEX_LABEL)
      stringBuffer\append(indexString)
      stringBuffer\append(self.soundStrings_pSounds.SOUND)
      stringBuffer\append((require('allbinary_java').get_class(soundInterfaceCanBeNull).javaClassName or require('allbinary_java').get_class(soundInterfaceCanBeNull).className))
      self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, self.commonStrings_pSounds.INIT)
      soundInterfaceCanBeNull\init()
      progressCanvas\addNormalPortion(100, require('allbinary_java').to_string(StringMaker.new()\append(self.soundStrings_pSounds.INIT_SOUND)\append(indexString)))
  self.soundsFactoryInterface_pSounds\setInitialized(true)
  self.logUtil\putF(self.commonStrings_pSounds.END, self, self.commonStrings_pSounds.INIT)
  return
Sounds.stopAll = =>
  self.logUtil\putF(self.commonStrings_pSounds.START, self, self.soundStrings_pSounds.STOP_ALL)
  soundInterfaceArray = self.soundsFactoryInterface_pSounds\getSoundInterfaceArray()
  progressCanvas = ProgressCanvasFactory.getInstance()
  player = nil
  for index = 0, (soundInterfaceArray.n or (#soundInterfaceArray)) - 1
    if not rawequal(soundInterfaceArray[index + 1], nil)
      player = soundInterfaceArray[index + 1]\getPlayerP()
      if not rawequal(player, nil)
        player\stop()
        progressCanvas\addPortion(100, self.soundStrings_pSounds.STOPPING_SOUND, index)
  return
Sounds.closeAll = =>
  self.logUtil\putF(self.commonStrings_pSounds.START, self, self.soundStrings_pSounds.CLOSE_ALL)
  soundInterfaceArray = self.soundsFactoryInterface_pSounds\getSoundInterfaceArray()
  progressCanvas = ProgressCanvasFactory.getInstance()
  player = nil
  for index = 0, (soundInterfaceArray.n or (#soundInterfaceArray)) - 1
    if not rawequal(soundInterfaceArray[index + 1], nil)
      player = soundInterfaceArray[index + 1]\getPlayerP()
      if not rawequal(player, nil)
        player\close()
        progressCanvas\addPortion(100, self.soundStrings_pSounds.CLOSING_SOUND, index)
  return
return Sounds

