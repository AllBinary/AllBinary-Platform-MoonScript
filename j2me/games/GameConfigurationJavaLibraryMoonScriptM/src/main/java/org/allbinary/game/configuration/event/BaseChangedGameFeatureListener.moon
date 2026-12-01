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
-- package org.allbinary.game.configuration.event
BaseChangedGameFeatureListener = {}
package.loaded['org.allbinary.game.configuration.event.BaseChangedGameFeatureListener'] = BaseChangedGameFeatureListener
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
Feature = java_lazy('org.allbinary.game.configuration.feature.Feature')
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
GameFeatureUtil = java_lazy('org.allbinary.game.configuration.feature.GameFeatureUtil')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
GameFeatureListenerInterface = require('org.allbinary.game.configuration.event.GameFeatureListenerInterface')
GameFeatureEvent = java_lazy('org.allbinary.game.configuration.event.GameFeatureEvent')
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
BaseChangedGameFeatureListener.__index = BaseChangedGameFeatureListener
BaseChangedGameFeatureListener.className = 'BaseChangedGameFeatureListener'
BaseChangedGameFeatureListener.javaClassName = 'org.allbinary.game.configuration.event.BaseChangedGameFeatureListener'
BaseChangedGameFeatureListener.java_implements = ' GameFeatureListenerInterface '
BaseChangedGameFeatureListener.java_interfaces = ->
  return {GameFeatureListenerInterface}
BaseChangedGameFeatureListener._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.gameFeatureUtil = GameFeatureUtil.getInstance()
  self.list = BasicArrayListD.new()
  self.changed = true
  return
BaseChangedGameFeatureListener._jinit = (self) ->
  BaseChangedGameFeatureListener._init_fields(self)
  return self
BaseChangedGameFeatureListener.new = ->
  return BaseChangedGameFeatureListener._jinit(setmetatable({}, BaseChangedGameFeatureListener))
BaseChangedGameFeatureListener.onEvent = (eventObject) =>
  ForcedLogUtil.log(CommonStrings.getInstance().NOT_IMPLEMENTED, self)
  return
BaseChangedGameFeatureListener.onGameFeatureChange = (gameFeatureEvent) =>
  self.logUtil\putF(tostring(StringMaker.new()\append(self.gameFeatureUtil.GAME_FEATURE_CHANGED)\append(gameFeatureEvent\getWhatChanged())), self, self.gameFeatureUtil.ON_GAME_FEATURE_CHANGE)
  self.list\add(gameFeatureEvent\getGameOption())
  self\setChanged(true)
  return
BaseChangedGameFeatureListener.add = (gameFeature) =>
  self.list\add(gameFeature)
  return
BaseChangedGameFeatureListener.remove = (gameFeature) =>
  self.list\remove(gameFeature)
  return
BaseChangedGameFeatureListener.setChanged = (initialized) =>
  self.changed = initialized
  if not (self\isChanged())
    self.list\clear()
  return
BaseChangedGameFeatureListener.isChangedFeature = (gameFeature) =>
  isChanged = self.list\contains(gameFeature)
  stringBuffer = StringMaker.new()
  stringBuffer\append('GameFeature: ')
  stringBuffer\append(StringUtil.getInstance()\toString(gameFeature))
  stringBuffer\append(' isFeature: ')
  stringBuffer\appendboolean(Features.getInstance()\isFeature(gameFeature))
  stringBuffer\append(' isChanged: ')
  stringBuffer\appendboolean(isChanged)
  self.logUtil\putF(tostring(stringBuffer), self, 'isChanged')
  return isChanged
BaseChangedGameFeatureListener.isChanged = =>
  return self.changed
return BaseChangedGameFeatureListener

