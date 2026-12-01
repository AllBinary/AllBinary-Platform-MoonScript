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
GameFeatureFactory = {}
package.loaded['org.allbinary.game.configuration.feature.GameFeatureFactory'] = GameFeatureFactory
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
GameFeature = java_lazy('org.allbinary.game.configuration.feature.GameFeature')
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
GameFeatureFactory.__index = GameFeatureFactory
GameFeatureFactory.className = 'GameFeatureFactory'
GameFeatureFactory.javaClassName = 'org.allbinary.game.configuration.feature.GameFeatureFactory'
GameFeatureFactory._init_fields = =>
  self.SOUND = GameFeature.new('Sound')
  self.MUSIC = GameFeature.new('Music')
  self.SCREEN_SHAKE = Feature.new('Screen Shake')
  self.POST_IMAGE_LOADING_MODIFICATION = Feature.new('Post Image Loading Modification (Scaling, Rotation, or Other)')
  self.HEALTH_BARS = GameFeature.new('Health Bars')
  self.DAMAGE_FLOATERS = GameFeature.new('Damage Floaters')
  self.GAME_INPUT_LAYER_PROCESSOR = GameFeature.new('Game Input Layer Processor')
  self.ARTIFICIAL_INTELLEGENCE_PROCESSOR = GameFeature.new('Artificial Intelligence Layer Processor')
  self.COLLIDABLE_INTERFACE_LAYER_PROCESSOR = GameFeature.new('Collidable Interface Layer Processor')
  self.TICKABLE_LAYER_PROCESSOR = GameFeature.new('Tickable Layer Processor')
  self.CHEATING = GameFeature.new('Cheating')
  self.DROPPED_ITEMS = GameFeature.new('Drops')
  self.DROPPED_ITEMS_FROM_DEATH = GameFeature.new('Drops from Dead')
  self.TEST_DESTROYED_LAYER_PROCESSOR = GameFeature.new('Destroyed Layer Processor')
  self.COLLISIONS_WITH_SOURCE = GameFeature.new('Allow Collisions With Source')
  self.COLLISIONS_FORCED_TWO_DIMENSIONAL = GameFeature.new('Collisions Forced Two Dimensional')
  return
GameFeatureFactory.getInstance = ->
  return GameFeatureFactory.instance_f
GameFeatureFactory._jinit = (self) ->
  GameFeatureFactory._init_fields(self)
  return self
GameFeatureFactory.new = (...) ->
  self = setmetatable({}, GameFeatureFactory)
  GameFeatureFactory._jinit(self, ...)
  return self
GameFeatureFactory.instance_f = GameFeatureFactory.new()
return GameFeatureFactory

