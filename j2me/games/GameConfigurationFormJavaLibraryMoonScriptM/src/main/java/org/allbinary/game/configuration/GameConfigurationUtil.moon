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
GameConfigurationUtil = {}
package.loaded['org.allbinary.game.configuration.GameConfigurationUtil'] = GameConfigurationUtil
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
Item = java_lazy('javax.microedition.lcdui.Item')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
SmallIntegerSingletonFactory = java_lazy('org.allbinary.logic.math.SmallIntegerSingletonFactory')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
GameConfiguration = java_lazy('org.allbinary.game.configuration.GameConfiguration')
GameConfigurationCentral = java_lazy('org.allbinary.game.configuration.GameConfigurationCentral')
GameConfigurationGauge = java_lazy('org.allbinary.game.configuration.GameConfigurationGauge')
GameConfigurationSingleton = java_lazy('org.allbinary.game.configuration.GameConfigurationSingleton')
GameOptionsForm = java_lazy('org.allbinary.game.configuration.GameOptionsForm')
local java_instanceof
java_instanceof = (object, class_jm) ->
  class_jm = java_real(class_jm)
  metatable = getmetatable(object)
  while metatable
    if metatable == class_jm
      return true
    parent = getmetatable(metatable)
    metatable = parent and parent.__index
  return false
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
GameConfigurationUtil.__index = GameConfigurationUtil
GameConfigurationUtil.className = 'GameConfigurationUtil'
GameConfigurationUtil.javaClassName = 'org.allbinary.game.configuration.GameConfigurationUtil'
GameConfigurationUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.GAUGE_UPDATE = 'Gauge Update: '
  self.FROM = ' from: '
  self.TO = ' to: '
  self.COMPETITION_VALUE = 1
  return
GameConfigurationUtil._jinit = (self) ->
  GameConfigurationUtil._init_fields(self)
  return self
GameConfigurationUtil.new = ->
  return GameConfigurationUtil._jinit(setmetatable({}, GameConfigurationUtil))
GameConfigurationUtil.getInstance = ->
  return GameConfigurationUtil.instance_f
GameConfigurationUtil.change = (gameOptionsForm, gauge) =>
  self\update(gauge)
  gameConfigurationSingleton = GameConfigurationSingleton.getInstance()
  gameConfiguration = gameConfigurationSingleton\getInstanceByName(gauge\getLabel())
  self\updateChallange(gameOptionsForm, gameConfiguration)
  return
GameConfigurationUtil.update = (gauge) =>
  gameConfigurationSingleton = GameConfigurationSingleton.getInstance()
  gameConfiguration = gameConfigurationSingleton\getInstanceByName(gauge\getLabel())
  smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
  value = smallIntegerSingletonFactory\getAt(gauge\getValue() + require('allbinary_java').number_value(gameConfiguration\getMinValue(), 'intValue'))
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.GAUGE_UPDATE)
  stringBuffer\append(gameConfiguration\getName())
  stringBuffer\append(self.FROM)
  stringBuffer\appendint(java_int(require('allbinary_java').number_value(gameConfiguration\getValue(), 'intValue')))
  stringBuffer\append(self.TO)
  stringBuffer\appendint(java_int(require('allbinary_java').number_value(value, 'intValue')))
  self.logUtil\putF(tostring(stringBuffer), self, self.commonStrings.UPDATE)
  gameConfiguration\setValue(value)
  return
GameConfigurationUtil.setDefault = (gauge) =>
  gameConfigurationSingleton = GameConfigurationSingleton.getInstance()
  gameConfiguration = gameConfigurationSingleton\getInstanceByName(gauge\getLabel())
  stringBuffer = StringMaker.new()
  stringBuffer\append('Gauge Default: ')
  stringBuffer\append(gameConfiguration\getName())
  stringBuffer\append(self.TO)
  stringBuffer\appendint(java_int(require('allbinary_java').number_value(gameConfiguration\getDefaultValue(), 'intValue')))
  self.logUtil\putF(tostring(stringBuffer), self, 'setDefault')
  gauge\setValue(require('allbinary_java').number_value(gameConfiguration\getDefaultValue(), 'intValue') - require('allbinary_java').number_value(gameConfiguration\getMinValue(), 'intValue'))
  gameConfiguration\setValue(gameConfiguration\getDefaultValue())
  return
GameConfigurationUtil.updateChallange = (gameOptionsForm, gameConfiguration) =>
  gameConfigurationSingleton = GameConfigurationSingleton.getInstance()
  gameConfigurationCentral = GameConfigurationCentral.getInstance()
  if rawequal(gameConfiguration, gameConfigurationCentral.CHALLENGE_LEVEL)
    self.logUtil\putF(self.commonStrings.START, self, 'updateChallange')
    gameConfigurationCentral.COLLIDE_DAMAGE\setValue(gameConfiguration\getValue())
    gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL\setValue(gameConfiguration\getValue())
    gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL\setValue(gameConfiguration\getValue())
    gameConfigurationCentral.SPEED_CHALLENGE_LEVEL\setValue(gameConfiguration\getValue())
    size = gameOptionsForm\size()
    for index = 0, size - 1
      item = gameOptionsForm\get(index)
      if java_instanceof(item, GameConfigurationGauge)
        gauge = item
        name = item\getLabel()
        nextGameConfiguration = gameConfigurationSingleton\getInstanceByName(name)
        if rawequal(nextGameConfiguration, gameConfigurationCentral.COLLIDE_DAMAGE)
          gauge\setValue(require('allbinary_java').number_value(gameConfigurationCentral.COLLIDE_DAMAGE\getValue(), 'intValue') - require('allbinary_java').number_value(gameConfiguration\getMinValue(), 'intValue'))
        elseif rawequal(nextGameConfiguration, gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL)
          gauge\setValue(require('allbinary_java').number_value(gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL\getValue(), 'intValue') - require('allbinary_java').number_value(gameConfiguration\getMinValue(), 'intValue'))
        elseif rawequal(nextGameConfiguration, gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL)
          gauge\setValue(require('allbinary_java').number_value(gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL\getValue(), 'intValue') - require('allbinary_java').number_value(gameConfiguration\getMinValue(), 'intValue'))
        elseif rawequal(nextGameConfiguration, gameConfigurationCentral.SPEED_CHALLENGE_LEVEL)
          gauge\setValue(require('allbinary_java').number_value(gameConfigurationCentral.SPEED_CHALLENGE_LEVEL\getValue(), 'intValue') - require('allbinary_java').number_value(gameConfiguration\getMinValue(), 'intValue'))
  return
GameConfigurationUtil.updateCompetitionValue = =>
  self.logUtil\putF(self.commonStrings.START, self, 'updateCompetitionValue')
  gameConfigurationCentral = GameConfigurationCentral.getInstance()
  self.COMPETITION_VALUE = require('allbinary_java').number_value(gameConfigurationCentral.COLLIDE_DAMAGE\getValue(), 'intValue') + require('allbinary_java').number_value(gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL\getValue(), 'intValue') + require('allbinary_java').number_value(gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL\getValue(), 'intValue') + require('allbinary_java').number_value(gameConfigurationCentral.SPEED_CHALLENGE_LEVEL\getValue(), 'intValue')
  self.COMPETITION_VALUE = (((self.COMPETITION_VALUE) // (1 << (2))))
  return
GameConfigurationUtil.getCompetitionValue = =>
  return self.COMPETITION_VALUE
GameConfigurationUtil.instance_f = GameConfigurationUtil.new()
return GameConfigurationUtil

