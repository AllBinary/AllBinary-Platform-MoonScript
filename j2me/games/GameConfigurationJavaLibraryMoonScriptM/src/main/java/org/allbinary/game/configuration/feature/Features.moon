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
Features.__index = Features
Features.className = 'Features'
Features.javaClassName = 'org.allbinary.game.configuration.feature.Features'
Features._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pFeatures = CommonStrings.getInstance()
  if self.list_pFeatures == nil
    self.list_pFeatures = nil
  if self.defaultList_pFeatures == nil
    self.defaultList_pFeatures = nil
  return
Features.getInstance = ->
  if rawequal(Features.SINGLETON, NullUtil.getInstance().NULL_OBJECT)
    Features.SINGLETON = Features.new()
  return Features.SINGLETON
Features._jinit = (self) ->
  Features._init_fields(self)
  self.list_pFeatures = BasicArrayListD.new()
  self.defaultList_pFeatures = BasicArrayListD.new()
  self\init()
  return self
Features.new = (...) ->
  self = setmetatable({}, Features)
  Features._jinit(self, ...)
  return self
Features.addDefault = (gameFeature) =>
  self\add(gameFeature)
  if not (self.defaultList_pFeatures\contains(gameFeature))
    self.defaultList_pFeatures\add(gameFeature)
  return
Features.add = (gameFeature) =>
  if not (self.list_pFeatures\contains(gameFeature))
    self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(CommonLabels.getInstance().START_LABEL)\append(require('allbinary_java').to_string(gameFeature))), self, self.commonStrings_pFeatures.ADD)
    self.list_pFeatures\add(gameFeature)
    GameFeatureEventHandler.getInstance()\fireEvent(GameFeatureEvent.new(gameFeature, require('allbinary_java').to_string(gameFeature)))
  return
Features.removeDefault = (gameFeature) =>
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(CommonLabels.getInstance().START_LABEL)\append(require('allbinary_java').to_string(gameFeature))), self, 'removeDefault')
  self\remove(gameFeature)
  self.defaultList_pFeatures\remove(gameFeature)
  return
Features.remove = (gameFeature) =>
  if self.list_pFeatures\contains(gameFeature)
    self.logUtil\putF(self.commonStrings_pFeatures.START, self, self.commonStrings_pFeatures.REMOVE)
    self.list_pFeatures\remove(gameFeature)
    GameFeatureEventHandler.getInstance()\fireEvent(GameFeatureEvent.new(gameFeature, require('allbinary_java').to_string(gameFeature)))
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
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      PreLogUtil.putOE(self.commonStrings_pFeatures.EXCEPTION, self, self.commonStrings_pFeatures.INIT, e)
  if not try_ok
    error(try_error, 0)
  return
Features.isDefault = (gameFeature) =>
  return self.defaultList_pFeatures\contains(gameFeature)
Features.isFeature = (gameFeature) =>
  return self.list_pFeatures\contains(gameFeature)
Features.toggle = (gameFeature) =>
  if self\isFeature(gameFeature)
    self\remove(gameFeature)
  else
    self\add(gameFeature)
  return
Features.SINGLETON = NullUtil.getInstance().NULL_OBJECT
return Features

