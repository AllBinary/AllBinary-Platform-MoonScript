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
-- package org.allbinary.game.ag.ai.scroller
TerrainPatrolAIFactory = {}
package.loaded['org.allbinary.game.ag.ai.scroller.TerrainPatrolAIFactory'] = TerrainPatrolAIFactory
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
ArtificialIntelligenceInterface = java_lazy('org.allbinary.ai.ArtificialIntelligenceInterface')
ArtificialIntelligenceInterfaceFactoryInterface = java_lazy('org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterface')
GameInput = java_lazy('org.allbinary.game.input.GameInput')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
SmallIntegerSingletonFactory = java_lazy('org.allbinary.logic.math.SmallIntegerSingletonFactory')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
BasePatrolAI = java_lazy('org.allbinary.game.ag.ai.scroller.BasePatrolAI')
TerrainPatrolAI = java_lazy('org.allbinary.game.ag.ai.scroller.TerrainPatrolAI')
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
TerrainPatrolAIFactory.__index = TerrainPatrolAIFactory
TerrainPatrolAIFactory.className = 'TerrainPatrolAIFactory'
TerrainPatrolAIFactory.javaClassName = 'org.allbinary.game.ag.ai.scroller.TerrainPatrolAIFactory'
TerrainPatrolAIFactory.java_implements = ' ArtificialIntelligenceInterfaceFactoryInterface '
TerrainPatrolAIFactory.java_interfaces = ->
  return {ArtificialIntelligenceInterfaceFactoryInterface}
TerrainPatrolAIFactory._jinit = (self) ->
  return self
TerrainPatrolAIFactory.new = ->
  return TerrainPatrolAIFactory._jinit(setmetatable({}, TerrainPatrolAIFactory))
TerrainPatrolAIFactory.getInstance = (hashtable, ownerLayerInterface, gameInput) =>
  hashtable\put(BasePatrolAI.MAX_DISTANCE, SmallIntegerSingletonFactory.getInstance()\getAt(220))
  return TerrainPatrolAI.new(hashtable, ownerLayerInterface, gameInput)
return TerrainPatrolAIFactory

