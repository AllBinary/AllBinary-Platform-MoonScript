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
-- package org.allbinary.game.configuration.feature
Features = {}
package.loaded['org.allbinary.game.configuration.feature.Features'] = Features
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
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
GenericOperatingSystem = java_lazy('org.allbinary.logic.system.os.GenericOperatingSystem')
OperatingSystemFactory = java_lazy('org.allbinary.logic.system.os.OperatingSystemFactory')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
Feature = java_lazy('org.allbinary.game.configuration.feature.Feature')
GameFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.GameFeatureFactory')
InputFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.InputFeatureFactory')
MainFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.MainFeatureFactory')
SensorFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.SensorFeatureFactory')
TouchFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.TouchFeatureFactory')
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
Features.__index = Features
Features.className = 'Features'
Features.javaClassName = 'org.allbinary.game.configuration.feature.Features'
Features._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.list == nil
    self.list = nil
  if self.defaultList == nil
    self.defaultList = nil
  return
Features.getInstance = ->
  if rawequal(Features.SINGLETON, NullUtil.getInstance().NULL_OBJECT)
    Features.SINGLETON = Features.new()
  return Features.SINGLETON
Features._jinit = (self) ->
  Features._init_fields(self)
  self.list = BasicArrayListD.new()
  self.defaultList = BasicArrayListD.new()
  self\init()
  return self
Features.new = (...) ->
  self = setmetatable({}, Features)
  Features._jinit(self, ...)
  return self
Features.addDefault = (gameFeature) =>
  self\add(gameFeature)
  if not (self.defaultList\contains(gameFeature))
    self.defaultList\add(gameFeature)
  return
Features.add = (gameFeature) =>
  if not (self.list\contains(gameFeature))
    self.logUtil\putF(tostring(StringMaker.new()\append(CommonLabels.getInstance().START_LABEL)\append(tostring(gameFeature))), self, self.commonStrings.ADD)
    self.list\add(gameFeature)
    GameFeatureEventHandler.getInstance()\fireEvent(GameFeatureEvent.new(gameFeature, tostring(gameFeature)))
  return
Features.removeDefault = (gameFeature) =>
  self.logUtil\putF(tostring(StringMaker.new()\append(CommonLabels.getInstance().START_LABEL)\append(tostring(gameFeature))), self, 'removeDefault')
  self\remove(gameFeature)
  self.defaultList\remove(gameFeature)
  return
Features.remove = (gameFeature) =>
  if self.list\contains(gameFeature)
    self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.REMOVE)
    self.list\remove(gameFeature)
    GameFeatureEventHandler.getInstance()\fireEvent(GameFeatureEvent.new(gameFeature, tostring(gameFeature)))
  return
Features.init = =>
  jm_fn_3 = ->
    gameFeatureFactory = GameFeatureFactory.getInstance()
    inputFeatureFactory = InputFeatureFactory.getInstance()
    sensorFeatureFactory = SensorFeatureFactory.getInstance()
    touchFeatureFactory = TouchFeatureFactory.getInstance()
    self\addDefault(gameFeatureFactory.ARTIFICIAL_INTELLEGENCE_PROCESSOR)
    self\addDefault(gameFeatureFactory.COLLIDABLE_INTERFACE_LAYER_PROCESSOR)
    self\addDefault(gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR)
    self\addDefault(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR)
    self\addDefault(inputFeatureFactory.MULTI_KEY_PRESS)
    self\addDefault(inputFeatureFactory.REMOVE_DUPLICATE_KEY_PRESSES)
    self\addDefault(gameFeatureFactory.SCREEN_SHAKE)
    self\addDefault(gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)
    operatingSystemInterface = OperatingSystemFactory.getInstance()\getOperatingSystemInstance()
    if operatingSystemInterface\isOverScan()
      self\addDefault(sensorFeatureFactory.NO_ORIENTATION)
      self\addDefault(touchFeatureFactory.HIDE_SCREEN_BUTTONS)
    else
      self\addDefault(sensorFeatureFactory.ORIENTATION_SENSORS)
      self\addDefault(touchFeatureFactory.AUTO_HIDE_SHOW_SCREEN_BUTTONS)
    self\addDefault(touchFeatureFactory.TOUCH_ENABLED)
    self\addDefault(MainFeatureFactory.getInstance().FULL_SCREEN)
    self\addDefault(MainFeatureFactory.getInstance().LOAD_ONDEMAND)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    PreLogUtil.putOE(self.commonStrings.EXCEPTION, self, self.commonStrings.INIT, e)
  return
Features.isDefault = (gameFeature) =>
  return self.defaultList\contains(gameFeature)
Features.isFeature = (gameFeature) =>
  return self.list\contains(gameFeature)
Features.toggle = (gameFeature) =>
  if self\isFeature(gameFeature)
    self\remove(gameFeature)
  else
    self\add(gameFeature)
  return
Features.SINGLETON = NullUtil.getInstance().NULL_OBJECT
return Features

