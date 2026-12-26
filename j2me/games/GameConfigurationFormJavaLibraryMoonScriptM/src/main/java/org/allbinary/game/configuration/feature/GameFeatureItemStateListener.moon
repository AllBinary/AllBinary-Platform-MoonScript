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
GameFeatureItemStateListener = {}
package.loaded['org.allbinary.game.configuration.feature.GameFeatureItemStateListener'] = GameFeatureItemStateListener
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
ChoiceGroup = java_lazy('javax.microedition.lcdui.ChoiceGroup')
Item = java_lazy('javax.microedition.lcdui.Item')
ItemStateListener = java_lazy('javax.microedition.lcdui.ItemStateListener')
GameConfigurationGauge = java_lazy('org.allbinary.game.configuration.GameConfigurationGauge')
GameConfigurationUtil = java_lazy('org.allbinary.game.configuration.GameConfigurationUtil')
GameOptionsForm = java_lazy('org.allbinary.game.configuration.GameOptionsForm')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
GameFeature = java_lazy('org.allbinary.game.configuration.feature.GameFeature')
GameFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.GameFeatureFactory')
GameFeatureUtil = java_lazy('org.allbinary.game.configuration.feature.GameFeatureUtil')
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
GameFeatureItemStateListener.__index = GameFeatureItemStateListener
GameFeatureItemStateListener.className = 'GameFeatureItemStateListener'
GameFeatureItemStateListener.javaClassName = 'org.allbinary.game.configuration.feature.GameFeatureItemStateListener'
GameFeatureItemStateListener.java_implements = ' ItemStateListener '
GameFeatureItemStateListener.java_interfaces = ->
  return {ItemStateListener}
GameFeatureItemStateListener._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.gameOptionsForm_pGameFeatureItemStateListener == nil
    self.gameOptionsForm_pGameFeatureItemStateListener = nil
  return
GameFeatureItemStateListener._jinit = (self, gameOptionsForm) ->
  GameFeatureItemStateListener._init_fields(self)
  self.gameOptionsForm_pGameFeatureItemStateListener = gameOptionsForm
  gameFeatureFactory = GameFeatureFactory.getInstance()
  GameFeatureItemStateListener.add(gameFeatureFactory.ARTIFICIAL_INTELLEGENCE_PROCESSOR)
  GameFeatureItemStateListener.add(gameFeatureFactory.COLLIDABLE_INTERFACE_LAYER_PROCESSOR)
  GameFeatureItemStateListener.add(gameFeatureFactory.DAMAGE_FLOATERS)
  GameFeatureItemStateListener.add(gameFeatureFactory.DROPPED_ITEMS)
  GameFeatureItemStateListener.add(gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR)
  GameFeatureItemStateListener.add(gameFeatureFactory.HEALTH_BARS)
  GameFeatureItemStateListener.add(gameFeatureFactory.SOUND)
  GameFeatureItemStateListener.add(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR)
  return self
GameFeatureItemStateListener.new = (...) ->
  self = setmetatable({}, GameFeatureItemStateListener)
  GameFeatureItemStateListener._jinit(self, ...)
  return self
GameFeatureItemStateListener.add = (gameFeature) ->
  if not (GameFeatureItemStateListener.toggleList\contains(gameFeature))
    GameFeatureItemStateListener.toggleList\add(gameFeature)
  return
GameFeatureItemStateListener.itemStateChanged = (item) =>
  jm_fn_3 = ->
    itemLabel = item\getLabel()
    self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(CommonLabels.getInstance().ITEM_LABEL)\append(itemLabel)), self, 'itemStateChanged')
    if java_instanceof(item, GameConfigurationGauge)
      GameConfigurationUtil.getInstance()\change(self.gameOptionsForm_pGameFeatureItemStateListener, item)
    elseif java_instanceof(item, ChoiceGroup)
      gameFeatureUtil = GameFeatureUtil.getInstance()
      if gameFeatureUtil\isExclusive(itemLabel)
        gameFeatureUtil\updateExclusiveForChoiceGroup(item)
      else
        gameFeatureUtil\updateMultiple(item)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      commonStrings = CommonStrings.getInstance()
      self.logUtil\put(commonStrings.EXCEPTION, self, 'itemStateChanged', e)
  if not try_ok
    error(try_error, 0)
  return
GameFeatureItemStateListener.toggleList = BasicArrayListD.new()
return GameFeatureItemStateListener

