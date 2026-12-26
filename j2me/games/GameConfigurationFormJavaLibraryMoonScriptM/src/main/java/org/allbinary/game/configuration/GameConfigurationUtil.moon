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
local java_instanceof_interface
java_instanceof_interface = (interface, wanted, depth) ->
  interface = java_real(interface)
  if interface == wanted
    return true
  if type(interface) != 'table' or depth > 32
    return false
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_instanceof_interface(each, wanted, depth + 1)
        return true
  return false
local java_instanceof
java_instanceof = (object, class_jm) ->
  class_jm = java_real(class_jm)
  metatable = getmetatable(object)
  while metatable
    if metatable == class_jm
      return true
    interfaces = rawget(metatable, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_instanceof_interface(each, class_jm, 0)
          return true
    parent = getmetatable(metatable)
    metatable = parent and java_real(parent.__index)
  return false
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
GameConfigurationUtil.__index = GameConfigurationUtil
GameConfigurationUtil.className = 'GameConfigurationUtil'
GameConfigurationUtil.javaClassName = 'org.allbinary.game.configuration.GameConfigurationUtil'
GameConfigurationUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pGameConfigurationUtil = CommonStrings.getInstance()
  self.GAUGE_UPDATE_pGameConfigurationUtil = 'Gauge Update: '
  self.FROM_pGameConfigurationUtil = ' from: '
  self.TO_pGameConfigurationUtil = ' to: '
  self.COMPETITION_VALUE_pGameConfigurationUtil = 1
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
  value = smallIntegerSingletonFactory\getAt((((gauge\getValue() + require('allbinary_java').number_value(gameConfiguration\getMinValue(), 'intValue')) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.GAUGE_UPDATE_pGameConfigurationUtil)
  stringBuffer\append(gameConfiguration\getName())
  stringBuffer\append(self.FROM_pGameConfigurationUtil)
  stringBuffer\appendint(require('allbinary_java').number_value(gameConfiguration\getValue(), 'intValue'))
  stringBuffer\append(self.TO_pGameConfigurationUtil)
  stringBuffer\appendint(require('allbinary_java').number_value(value, 'intValue'))
  self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, self.commonStrings_pGameConfigurationUtil.UPDATE)
  gameConfiguration\setValue(value)
  return
GameConfigurationUtil.setDefault = (gauge) =>
  gameConfigurationSingleton = GameConfigurationSingleton.getInstance()
  gameConfiguration = gameConfigurationSingleton\getInstanceByName(gauge\getLabel())
  stringBuffer = StringMaker.new()
  stringBuffer\append('Gauge Default: ')
  stringBuffer\append(gameConfiguration\getName())
  stringBuffer\append(self.TO_pGameConfigurationUtil)
  stringBuffer\appendint(require('allbinary_java').number_value(gameConfiguration\getDefaultValue(), 'intValue'))
  self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'setDefault')
  gauge\setValue((((require('allbinary_java').number_value(gameConfiguration\getDefaultValue(), 'intValue') - require('allbinary_java').number_value(gameConfiguration\getMinValue(), 'intValue')) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  gameConfiguration\setValue(gameConfiguration\getDefaultValue())
  return
GameConfigurationUtil.updateChallange = (gameOptionsForm, gameConfiguration) =>
  gameConfigurationSingleton = GameConfigurationSingleton.getInstance()
  gameConfigurationCentral = GameConfigurationCentral.getInstance()
  if rawequal(gameConfiguration, gameConfigurationCentral.CHALLENGE_LEVEL)
    self.logUtil\putF(self.commonStrings_pGameConfigurationUtil.START, self, 'updateChallange')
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
          gauge\setValue((((require('allbinary_java').number_value(gameConfigurationCentral.COLLIDE_DAMAGE\getValue(), 'intValue') - require('allbinary_java').number_value(gameConfiguration\getMinValue(), 'intValue')) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        elseif rawequal(nextGameConfiguration, gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL)
          gauge\setValue((((require('allbinary_java').number_value(gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL\getValue(), 'intValue') - require('allbinary_java').number_value(gameConfiguration\getMinValue(), 'intValue')) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        elseif rawequal(nextGameConfiguration, gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL)
          gauge\setValue((((require('allbinary_java').number_value(gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL\getValue(), 'intValue') - require('allbinary_java').number_value(gameConfiguration\getMinValue(), 'intValue')) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        elseif rawequal(nextGameConfiguration, gameConfigurationCentral.SPEED_CHALLENGE_LEVEL)
          gauge\setValue((((require('allbinary_java').number_value(gameConfigurationCentral.SPEED_CHALLENGE_LEVEL\getValue(), 'intValue') - require('allbinary_java').number_value(gameConfiguration\getMinValue(), 'intValue')) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  return
GameConfigurationUtil.updateCompetitionValue = =>
  self.logUtil\putF(self.commonStrings_pGameConfigurationUtil.START, self, 'updateCompetitionValue')
  gameConfigurationCentral = GameConfigurationCentral.getInstance()
  self.COMPETITION_VALUE_pGameConfigurationUtil = (((require('allbinary_java').number_value(gameConfigurationCentral.COLLIDE_DAMAGE\getValue(), 'intValue') + require('allbinary_java').number_value(gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL\getValue(), 'intValue') + require('allbinary_java').number_value(gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL\getValue(), 'intValue') + require('allbinary_java').number_value(gameConfigurationCentral.SPEED_CHALLENGE_LEVEL\getValue(), 'intValue')) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.COMPETITION_VALUE_pGameConfigurationUtil = (((self.COMPETITION_VALUE_pGameConfigurationUtil) // (1 << ((2) & 31))))
  return
GameConfigurationUtil.getCompetitionValue = =>
  return self.COMPETITION_VALUE_pGameConfigurationUtil
GameConfigurationUtil.instance_f = GameConfigurationUtil.new()
return GameConfigurationUtil

