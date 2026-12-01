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
GameFeatureEvent = java_lazy('org.allbinary.game.configuration.event.GameFeatureEvent')
GameFeatureEventHandler = java_lazy('org.allbinary.game.configuration.event.GameFeatureEventHandler')
BooleanFactory = java_lazy('org.allbinary.logic.java.bool.BooleanFactory')
SmallIntegerSingletonFactory = java_lazy('org.allbinary.logic.math.SmallIntegerSingletonFactory')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
GameConfigurationSingleton = java_lazy('org.allbinary.game.configuration.GameConfigurationSingleton')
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
GameConfiguration.__index = GameConfiguration
GameConfiguration.className = 'GameConfiguration'
GameConfiguration.javaClassName = 'org.allbinary.game.configuration.GameConfiguration'
GameConfiguration._init_fields = =>
  self.name_f = StringUtil.getInstance().EMPTY_STRING
  self.defaultValue = SmallIntegerSingletonFactory.getInstance()\getAt(0)
  self.value = GameConfiguration.MIN_VALUE
  self.minValue = self.defaultValue
  self.maxValue = self.defaultValue
  self.modifiable = BooleanFactory.getInstance().TRUE
  return
GameConfiguration._jinit = (self, name, defaultValue, minValue, maxValue) ->
  GameConfiguration._init_fields(self)
  self\setName(name)
  self\setDefaultValue(defaultValue)
  self.value = self\getDefaultValue()
  self\setMinValue(minValue)
  self\setMaxValue(maxValue)
  GameConfigurationSingleton.getInstance()\getHashtable()\put(self\getName(), self)
  return self
GameConfiguration.new = (...) ->
  self = setmetatable({}, GameConfiguration)
  GameConfiguration._jinit(self, ...)
  return self
GameConfiguration.setValue = (value) =>
  if not rawequal(self.value, value)
    oldValue = self.value
    self.value = value
    GameFeatureEventHandler.getInstance()\fireEvent(GameFeatureEvent.new(self, tostring(StringMaker.new()\append(self.name_f)\append(' value: from: ')\appendint(java_int(require('allbinary_java').number_value(oldValue, 'intValue')))\append(' to ')\appendint(java_int(require('allbinary_java').number_value(self.value, 'intValue'))))))
  return
GameConfiguration.getValue = =>
  return self.value
GameConfiguration.setMaxValue = (maxValue) =>
  self.maxValue = maxValue
  return
GameConfiguration.getMaxValue = =>
  return self.maxValue
GameConfiguration.setMinValue = (minValue) =>
  self.minValue = minValue
  return
GameConfiguration.getMinValue = =>
  return self.minValue
GameConfiguration.setName = (name) =>
  self.name_f = name
  return
GameConfiguration.getName = =>
  return self.name_f
GameConfiguration.setDefaultValue = (defaultValue) =>
  self.defaultValue = defaultValue
  return
GameConfiguration.getDefaultValue = =>
  return self.defaultValue
GameConfiguration.setDefault = =>
  self\setValue(self\getDefaultValue())
  return
GameConfiguration.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append('Name: ')
  stringBuffer\append(self.name_f)
  stringBuffer\append(' Min: ')
  stringBuffer\appendint(java_int(require('allbinary_java').number_value(self\getMinValue(), 'intValue')))
  stringBuffer\append(' Max: ')
  stringBuffer\appendint(java_int(require('allbinary_java').number_value(self\getMaxValue(), 'intValue')))
  stringBuffer\append(' Value: ')
  stringBuffer\appendint(java_int(require('allbinary_java').number_value(self\getValue(), 'intValue')))
  stringBuffer\append(' Default: ')
  stringBuffer\appendint(java_int(require('allbinary_java').number_value(self\getDefaultValue(), 'intValue')))
  stringBuffer\append(' Modifiable: ')
  stringBuffer\appendboolean(self\isModifiable())
  return tostring(stringBuffer)
GameConfiguration.__tostring = (self) ->
  return self\toString()
GameConfiguration.setModifiable = (modifiable) =>
  self.modifiable = modifiable
  return
GameConfiguration.isModifiable = =>
  return self.modifiable
GameConfiguration.MIN_VALUE = require('java.lang.Integer').MIN_VALUE
return GameConfiguration

