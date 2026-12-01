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
-- package org.allbinary.game.configuration
GameConfigurationCentral = {}
package.loaded['org.allbinary.game.configuration.GameConfigurationCentral'] = GameConfigurationCentral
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
GameConfigurationPersistanceSingleton = java_lazy('org.allbinary.game.configuration.persistance.GameConfigurationPersistanceSingleton')
KeyValuePersistance = java_lazy('org.allbinary.game.configuration.persistance.KeyValuePersistance')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
SmallIntegerSingletonFactory = java_lazy('org.allbinary.logic.math.SmallIntegerSingletonFactory')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
GameConfiguration = java_lazy('org.allbinary.game.configuration.GameConfiguration')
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
GameConfigurationCentral.__index = GameConfigurationCentral
GameConfigurationCentral.className = 'GameConfigurationCentral'
GameConfigurationCentral.javaClassName = 'org.allbinary.game.configuration.GameConfigurationCentral'
GameConfigurationCentral._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.SCALE == nil
    self.SCALE = nil
  if self.ORIENTATION == nil
    self.ORIENTATION = nil
  if self.SENSOR_UPDATE_RATE == nil
    self.SENSOR_UPDATE_RATE = nil
  if self.VIBRATION == nil
    self.VIBRATION = nil
  if self.CHALLENGE_LEVEL == nil
    self.CHALLENGE_LEVEL = nil
  if self.COLLIDE_DAMAGE == nil
    self.COLLIDE_DAMAGE = nil
  if self.DURABILITY_CHALLENGE_LEVEL == nil
    self.DURABILITY_CHALLENGE_LEVEL = nil
  if self.SPEED_CHALLENGE_LEVEL == nil
    self.SPEED_CHALLENGE_LEVEL = nil
  if self.ATTACK_CHALLENGE_LEVEL == nil
    self.ATTACK_CHALLENGE_LEVEL = nil
  if self.CONTROL_LEVEL == nil
    self.CONTROL_LEVEL = nil
  if self.PLAYER_INPUT_WAIT == nil
    self.PLAYER_INPUT_WAIT = nil
  if self.SPEED == nil
    self.SPEED = nil
  if self.SOUND_VOLUME == nil
    self.SOUND_VOLUME = nil
  if self.MAX_GAME_OBJECTS == nil
    self.MAX_GAME_OBJECTS = nil
  if self.MAX_LAYERS == nil
    self.MAX_LAYERS = nil
  self.gameControlFidelity = 36
  return
GameConfigurationCentral.getInstance = ->
  if rawequal(GameConfigurationCentral.SINGLETON, NullUtil.getInstance().NULL_OBJECT)
    GameConfigurationCentral.SINGLETON = GameConfigurationCentral.new()
  return GameConfigurationCentral.SINGLETON
GameConfigurationCentral._jinit = (self) ->
  GameConfigurationCentral._init_fields(self)
  smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
  self.SCALE = GameConfiguration.new('Scale', smallIntegerSingletonFactory\getAt(2), smallIntegerSingletonFactory\getAt(2), smallIntegerSingletonFactory\getAt(3))
  self.ORIENTATION = GameConfiguration.new('Orientation', smallIntegerSingletonFactory\getAt(0), smallIntegerSingletonFactory\getAt(0), smallIntegerSingletonFactory\getAt(8))
  self.SENSOR_UPDATE_RATE = GameConfiguration.new('Sensor Update Rate', smallIntegerSingletonFactory\getAt(0), smallIntegerSingletonFactory\getAt(0), smallIntegerSingletonFactory\getAt(3))
  self.VIBRATION = GameConfiguration.new('Vibration', smallIntegerSingletonFactory\getAt(0), smallIntegerSingletonFactory\getAt(0), smallIntegerSingletonFactory\getAt(3))
  self.CHALLENGE_LEVEL = GameConfiguration.new('Global Challenge Level', smallIntegerSingletonFactory\getAt(3), smallIntegerSingletonFactory\getAt(1), smallIntegerSingletonFactory\getAt(10))
  self.COLLIDE_DAMAGE = GameConfiguration.new('Collide Damage Challenge Level', smallIntegerSingletonFactory\getAt(3), smallIntegerSingletonFactory\getAt(1), smallIntegerSingletonFactory\getAt(10))
  self.DURABILITY_CHALLENGE_LEVEL = GameConfiguration.new('Enemy Durability Challenge Level', smallIntegerSingletonFactory\getAt(3), smallIntegerSingletonFactory\getAt(1), smallIntegerSingletonFactory\getAt(10))
  self.SPEED_CHALLENGE_LEVEL = GameConfiguration.new('Enemy Speed Challenge Level', smallIntegerSingletonFactory\getAt(3), smallIntegerSingletonFactory\getAt(1), smallIntegerSingletonFactory\getAt(10))
  self.ATTACK_CHALLENGE_LEVEL = GameConfiguration.new('Enemy Attack Challenge Level', smallIntegerSingletonFactory\getAt(3), smallIntegerSingletonFactory\getAt(1), smallIntegerSingletonFactory\getAt(10))
  self.CONTROL_LEVEL = GameConfiguration.new('Control Fidelity', smallIntegerSingletonFactory\getAt(5), smallIntegerSingletonFactory\getAt(1), smallIntegerSingletonFactory\getAt(10))
  self.PLAYER_INPUT_WAIT = GameConfiguration.new('Input Wait', smallIntegerSingletonFactory\getAt(5), smallIntegerSingletonFactory\getAt(1), smallIntegerSingletonFactory\getAt(10))
  self.SPEED = GameConfiguration.new('Game Speed (Device Specific)', smallIntegerSingletonFactory\getAt(5), smallIntegerSingletonFactory\getAt(1), smallIntegerSingletonFactory\getAt(10))
  self.SOUND_VOLUME = GameConfiguration.new('Sound Volume', smallIntegerSingletonFactory\getAt(6), smallIntegerSingletonFactory\getAt(0), smallIntegerSingletonFactory\getAt(10))
  self.MAX_GAME_OBJECTS = GameConfiguration.new('Max Game Objects', smallIntegerSingletonFactory\getAt(20), smallIntegerSingletonFactory\getAt(1), smallIntegerSingletonFactory\getAt(50))
  self.MAX_LAYERS = GameConfiguration.new('Max Layers', smallIntegerSingletonFactory\getAt(20), smallIntegerSingletonFactory\getAt(1), smallIntegerSingletonFactory\getAt(50))
  return self
GameConfigurationCentral.new = (...) ->
  self = setmetatable({}, GameConfigurationCentral)
  GameConfigurationCentral._jinit(self, ...)
  return self
GameConfigurationCentral.load = (abeClientInformation) =>
  commonStrings = CommonStrings.getInstance()
  jm_fn_3 = ->
    smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
    keyValuePersistance = GameConfigurationPersistanceSingleton.getInstance()
    keyValuePersistance\clear()
    keyValuePersistance\loadAll(abeClientInformation)
    list = keyValuePersistance\getIds()
    if list\size() > 0
      hashtable = keyValuePersistance\get(0)
      anyType = self.SCALE\getName()
      value = hashtable\get(anyType)
      self.SCALE\setValue(smallIntegerSingletonFactory\getAt(require('allbinary_java').number_value(tostring(value), 'intValue')))
    else
      self.logUtil\putF('No Game Configuration To Load', self, commonStrings.LOAD)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.LOAD, e)
  return
GameConfigurationCentral.setGameControlFidelity = (gameControlFidelity) =>
  self.gameControlFidelity = gameControlFidelity
  return
GameConfigurationCentral.getGameControlFidelity = =>
  return self.gameControlFidelity
GameConfigurationCentral.toString = =>
  stringBuffer = StringMaker.new()
  commonStrings = CommonSeps.getInstance()
  stringBuffer\append(commonStrings.COMMA_SEP)
  stringBuffer\append(self.SCALE\getName())
  stringBuffer\append(commonStrings.EQUALS)
  stringBuffer\appendint(java_int(require('allbinary_java').number_value(self.SCALE\getValue(), 'intValue')))
  stringBuffer\append(commonStrings.COMMA_SEP)
  stringBuffer\append(self.ORIENTATION\getName())
  stringBuffer\append(commonStrings.EQUALS)
  stringBuffer\appendint(java_int(require('allbinary_java').number_value(self.ORIENTATION\getValue(), 'intValue')))
  stringBuffer\append(commonStrings.COMMA_SEP)
  stringBuffer\append(self.SENSOR_UPDATE_RATE\getName())
  stringBuffer\append(commonStrings.EQUALS)
  stringBuffer\appendint(java_int(require('allbinary_java').number_value(self.SENSOR_UPDATE_RATE\getValue(), 'intValue')))
  stringBuffer\append(commonStrings.COMMA_SEP)
  stringBuffer\append(self.VIBRATION\getName())
  stringBuffer\append(commonStrings.EQUALS)
  stringBuffer\appendint(java_int(require('allbinary_java').number_value(self.VIBRATION\getValue(), 'intValue')))
  stringBuffer\append(commonStrings.COMMA_SEP)
  stringBuffer\append(self.CHALLENGE_LEVEL\getName())
  stringBuffer\append(commonStrings.EQUALS)
  stringBuffer\appendint(java_int(require('allbinary_java').number_value(self.CHALLENGE_LEVEL\getValue(), 'intValue')))
  stringBuffer\append(commonStrings.COMMA_SEP)
  stringBuffer\append(self.COLLIDE_DAMAGE\getName())
  stringBuffer\append(commonStrings.EQUALS)
  stringBuffer\appendint(java_int(require('allbinary_java').number_value(self.COLLIDE_DAMAGE\getValue(), 'intValue')))
  stringBuffer\append(commonStrings.COMMA_SEP)
  stringBuffer\append(self.DURABILITY_CHALLENGE_LEVEL\getName())
  stringBuffer\append(commonStrings.EQUALS)
  stringBuffer\appendint(java_int(require('allbinary_java').number_value(self.DURABILITY_CHALLENGE_LEVEL\getValue(), 'intValue')))
  stringBuffer\append(commonStrings.COMMA_SEP)
  stringBuffer\append(self.SPEED_CHALLENGE_LEVEL\getName())
  stringBuffer\append(commonStrings.EQUALS)
  stringBuffer\appendint(java_int(require('allbinary_java').number_value(self.SPEED_CHALLENGE_LEVEL\getValue(), 'intValue')))
  stringBuffer\append(commonStrings.COMMA_SEP)
  stringBuffer\append(self.ATTACK_CHALLENGE_LEVEL\getName())
  stringBuffer\append(commonStrings.EQUALS)
  stringBuffer\appendint(java_int(require('allbinary_java').number_value(self.ATTACK_CHALLENGE_LEVEL\getValue(), 'intValue')))
  stringBuffer\append(commonStrings.COMMA_SEP)
  stringBuffer\append(self.CONTROL_LEVEL\getName())
  stringBuffer\append(commonStrings.EQUALS)
  stringBuffer\appendint(java_int(require('allbinary_java').number_value(self.CONTROL_LEVEL\getValue(), 'intValue')))
  stringBuffer\append(commonStrings.COMMA_SEP)
  stringBuffer\append(self.SPEED\getName())
  stringBuffer\append(commonStrings.EQUALS)
  stringBuffer\appendint(java_int(require('allbinary_java').number_value(self.SPEED\getValue(), 'intValue')))
  stringBuffer\append(commonStrings.COMMA_SEP)
  stringBuffer\append(self.MAX_GAME_OBJECTS\getName())
  stringBuffer\append(commonStrings.EQUALS)
  stringBuffer\appendint(java_int(require('allbinary_java').number_value(self.MAX_GAME_OBJECTS\getValue(), 'intValue')))
  stringBuffer\append(commonStrings.COMMA_SEP)
  stringBuffer\append(self.MAX_LAYERS\getName())
  stringBuffer\append(commonStrings.EQUALS)
  stringBuffer\appendint(java_int(require('allbinary_java').number_value(self.MAX_LAYERS\getValue(), 'intValue')))
  return tostring(stringBuffer)
GameConfigurationCentral.__tostring = (self) ->
  return self\toString()
GameConfigurationCentral.SINGLETON = NullUtil.getInstance().NULL_OBJECT
return GameConfigurationCentral

