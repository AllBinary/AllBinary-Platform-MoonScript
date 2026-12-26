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
GameConfiguration = {}
package.loaded['org.allbinary.game.configuration.GameConfiguration'] = GameConfiguration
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
GameFeatureEvent = java_lazy('org.allbinary.game.configuration.event.GameFeatureEvent')
GameFeatureEventHandler = java_lazy('org.allbinary.game.configuration.event.GameFeatureEventHandler')
BooleanFactory = java_lazy('org.allbinary.logic.java.bool.BooleanFactory')
SmallIntegerSingletonFactory = java_lazy('org.allbinary.logic.math.SmallIntegerSingletonFactory')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
GameConfigurationSingleton = java_lazy('org.allbinary.game.configuration.GameConfigurationSingleton')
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
GameConfiguration.__index = GameConfiguration
GameConfiguration.className = 'GameConfiguration'
GameConfiguration.javaClassName = 'org.allbinary.game.configuration.GameConfiguration'
GameConfiguration._init_fields = =>
  self.name_f_pGameConfiguration = StringUtil.getInstance().EMPTY_STRING
  self.defaultValue_pGameConfiguration = SmallIntegerSingletonFactory.getInstance()\getAt(0)
  self.value_pGameConfiguration = GameConfiguration.MIN_VALUE
  self.minValue_pGameConfiguration = self.defaultValue_pGameConfiguration
  self.maxValue_pGameConfiguration = self.defaultValue_pGameConfiguration
  self.modifiable_pGameConfiguration = BooleanFactory.getInstance().TRUE
  return
GameConfiguration._jinit = (self, name, defaultValue, minValue, maxValue) ->
  GameConfiguration._init_fields(self)
  self\setName(name)
  self\setDefaultValue(defaultValue)
  self.value_pGameConfiguration = self\getDefaultValue()
  self\setMinValue(minValue)
  self\setMaxValue(maxValue)
  GameConfigurationSingleton.getInstance()\getHashtable()\put(self\getName(), self)
  return self
GameConfiguration.new = (...) ->
  self = setmetatable({}, GameConfiguration)
  GameConfiguration._jinit(self, ...)
  return self
GameConfiguration.setValue = (value) =>
  if not rawequal(self.value_pGameConfiguration, value)
    oldValue = self.value_pGameConfiguration
    self.value_pGameConfiguration = value
    GameFeatureEventHandler.getInstance()\fireEvent(GameFeatureEvent.new(self, require('allbinary_java').to_string(StringMaker.new()\append(self.name_f_pGameConfiguration)\append(' value: from: ')\appendint(require('allbinary_java').number_value(oldValue, 'intValue'))\append(' to ')\appendint(require('allbinary_java').number_value(self.value_pGameConfiguration, 'intValue')))))
  return
GameConfiguration.getValue = =>
  return self.value_pGameConfiguration
GameConfiguration.setMaxValue = (maxValue) =>
  self.maxValue_pGameConfiguration = maxValue
  return
GameConfiguration.getMaxValue = =>
  return self.maxValue_pGameConfiguration
GameConfiguration.setMinValue = (minValue) =>
  self.minValue_pGameConfiguration = minValue
  return
GameConfiguration.getMinValue = =>
  return self.minValue_pGameConfiguration
GameConfiguration.setName = (name) =>
  self.name_f_pGameConfiguration = name
  return
GameConfiguration.getName = =>
  return self.name_f_pGameConfiguration
GameConfiguration.setDefaultValue = (defaultValue) =>
  self.defaultValue_pGameConfiguration = defaultValue
  return
GameConfiguration.getDefaultValue = =>
  return self.defaultValue_pGameConfiguration
GameConfiguration.setDefault = =>
  self\setValue(self\getDefaultValue())
  return
GameConfiguration.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append('Name: ')
  stringBuffer\append(self.name_f_pGameConfiguration)
  stringBuffer\append(' Min: ')
  stringBuffer\appendint(require('allbinary_java').number_value(self\getMinValue(), 'intValue'))
  stringBuffer\append(' Max: ')
  stringBuffer\appendint(require('allbinary_java').number_value(self\getMaxValue(), 'intValue'))
  stringBuffer\append(' Value: ')
  stringBuffer\appendint(require('allbinary_java').number_value(self\getValue(), 'intValue'))
  stringBuffer\append(' Default: ')
  stringBuffer\appendint(require('allbinary_java').number_value(self\getDefaultValue(), 'intValue'))
  stringBuffer\append(' Modifiable: ')
  stringBuffer\appendboolean(self\isModifiable())
  return require('allbinary_java').to_string(stringBuffer)
GameConfiguration.__tostring = (self) ->
  return self\toString()
GameConfiguration.setModifiable = (modifiable) =>
  self.modifiable_pGameConfiguration = modifiable
  return
GameConfiguration.isModifiable = =>
  return self.modifiable_pGameConfiguration
GameConfiguration.MIN_VALUE = require('java.lang.Integer').MIN_VALUE
return GameConfiguration

