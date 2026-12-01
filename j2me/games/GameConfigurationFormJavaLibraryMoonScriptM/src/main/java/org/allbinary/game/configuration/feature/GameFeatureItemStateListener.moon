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
GameFeatureItemStateListener.__index = GameFeatureItemStateListener
GameFeatureItemStateListener.className = 'GameFeatureItemStateListener'
GameFeatureItemStateListener.javaClassName = 'org.allbinary.game.configuration.feature.GameFeatureItemStateListener'
GameFeatureItemStateListener.java_implements = ' ItemStateListener '
GameFeatureItemStateListener.java_interfaces = ->
  return {ItemStateListener}
GameFeatureItemStateListener._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.gameOptionsForm == nil
    self.gameOptionsForm = nil
  return
GameFeatureItemStateListener._jinit = (self, gameOptionsForm) ->
  GameFeatureItemStateListener._init_fields(self)
  self.gameOptionsForm = gameOptionsForm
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
    self.logUtil\putF(tostring(StringMaker.new()\append(CommonLabels.getInstance().ITEM_LABEL)\append(itemLabel)), self, 'itemStateChanged')
    if java_instanceof(item, GameConfigurationGauge)
      GameConfigurationUtil.getInstance()\change(self.gameOptionsForm, item)
    elseif java_instanceof(item, ChoiceGroup)
      gameFeatureUtil = GameFeatureUtil.getInstance()
      if gameFeatureUtil\isExclusive(itemLabel)
        gameFeatureUtil\updateExclusiveForChoiceGroup(item)
      else
        gameFeatureUtil\updateMultiple(item)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    self.logUtil\put(commonStrings.EXCEPTION, self, 'itemStateChanged', e)
  return
GameFeatureItemStateListener.toggleList = BasicArrayListD.new()
return GameFeatureItemStateListener

