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
-- package org.allbinary.game.ag.ai
DiveAndDirectionalTrackingAIFactory = {}
package.loaded['org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAIFactory'] = DiveAndDirectionalTrackingAIFactory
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
BasicRandomAIFactory = java_lazy('org.allbinary.game.ag.ai.tactical.BasicRandomAIFactory')
ArtificialIntelligenceInterfaceFactoryInterface = java_lazy('org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterface')
BasicAI = java_lazy('org.allbinary.game.ai.BasicAI')
GameInput = java_lazy('org.allbinary.game.input.GameInput')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
Visitor = java_lazy('org.allbinary.logic.util.visitor.Visitor')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
BasicProbabilityAIDataFactory = java_lazy('org.allbinary.game.ag.ai.BasicProbabilityAIDataFactory')
DiveAndDirectionalTrackingAI = java_lazy('org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAI')
LastKeyAIVisitorFactory = java_lazy('org.allbinary.game.ag.ai.LastKeyAIVisitorFactory')
ThrustAIVisitorFactory = java_lazy('org.allbinary.game.ag.ai.ThrustAIVisitorFactory')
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
DiveAndDirectionalTrackingAIFactory.__index = DiveAndDirectionalTrackingAIFactory
DiveAndDirectionalTrackingAIFactory.className = 'DiveAndDirectionalTrackingAIFactory'
DiveAndDirectionalTrackingAIFactory.javaClassName = 'org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAIFactory'
DiveAndDirectionalTrackingAIFactory.java_implements = ' ArtificialIntelligenceInterfaceFactoryInterface '
DiveAndDirectionalTrackingAIFactory.java_interfaces = ->
  return {ArtificialIntelligenceInterfaceFactoryInterface}
DiveAndDirectionalTrackingAIFactory._jinit = (self) ->
  return self
DiveAndDirectionalTrackingAIFactory.new = ->
  return DiveAndDirectionalTrackingAIFactory._jinit(setmetatable({}, DiveAndDirectionalTrackingAIFactory))
DiveAndDirectionalTrackingAIFactory.getInstance = (hashtable, ownerLayerInterface, gameInput) =>
  visitorCanBeNull = hashtable\get(BasicAI.AI_VISITOR)
  if rawequal(visitorCanBeNull, nil)
    visitorCanBeNull = ThrustAIVisitorFactory.getInstance()
  hashtable2 = BasicProbabilityAIDataFactory.new()\getInstance()
  hashtable2\put(BasicAI.AI_VISITOR, LastKeyAIVisitorFactory.getInstance())
  artificialIntelligenceInterface = BasicRandomAIFactory.new()\getInstance(hashtable2, ownerLayerInterface, gameInput)
  return DiveAndDirectionalTrackingAI.new(ownerLayerInterface, artificialIntelligenceInterface, gameInput, visitorCanBeNull)
return DiveAndDirectionalTrackingAIFactory

