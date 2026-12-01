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
RandomPatrolFlockingFiringAIFactory = {}
package.loaded['org.allbinary.game.ag.ai.scroller.RandomPatrolFlockingFiringAIFactory'] = RandomPatrolFlockingFiringAIFactory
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
ArrayAI = java_lazy('org.allbinary.game.ag.ai.ArrayAI')
ArtificialIntelligenceInterfaceFactoryInterface = java_lazy('org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterface')
GameInput = java_lazy('org.allbinary.game.input.GameInput')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
RandomPatrolAI = java_lazy('org.allbinary.game.ag.ai.scroller.RandomPatrolAI')
TimedFireAI = java_lazy('org.allbinary.game.ag.ai.scroller.TimedFireAI')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
RandomPatrolFlockingFiringAIFactory.__index = RandomPatrolFlockingFiringAIFactory
RandomPatrolFlockingFiringAIFactory.className = 'RandomPatrolFlockingFiringAIFactory'
RandomPatrolFlockingFiringAIFactory.javaClassName = 'org.allbinary.game.ag.ai.scroller.RandomPatrolFlockingFiringAIFactory'
RandomPatrolFlockingFiringAIFactory.java_implements = ' ArtificialIntelligenceInterfaceFactoryInterface '
RandomPatrolFlockingFiringAIFactory.java_interfaces = ->
  return {ArtificialIntelligenceInterfaceFactoryInterface}
RandomPatrolFlockingFiringAIFactory._jinit = (self) ->
  return self
RandomPatrolFlockingFiringAIFactory.new = ->
  return RandomPatrolFlockingFiringAIFactory._jinit(setmetatable({}, RandomPatrolFlockingFiringAIFactory))
RandomPatrolFlockingFiringAIFactory.getInstance = (hashtable, ownerLayerInterface, gameInput) =>
  artificialIntelligenceInterface = java_new_array(nil, 2)
  artificialIntelligenceInterface[1] = RandomPatrolAI.new(hashtable, ownerLayerInterface, gameInput)
  artificialIntelligenceInterface[2] = TimedFireAI.new(1800, ownerLayerInterface, gameInput)
  return ArrayAI.new(artificialIntelligenceInterface, ownerLayerInterface, gameInput)
return RandomPatrolFlockingFiringAIFactory

