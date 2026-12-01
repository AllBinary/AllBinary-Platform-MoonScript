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
-- package org.allbinary.game.ag.ai.tactical
BasicRandomAIFactory = {}
package.loaded['org.allbinary.game.ag.ai.tactical.BasicRandomAIFactory'] = BasicRandomAIFactory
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
BasicAI = java_lazy('org.allbinary.game.ai.BasicAI')
InputProbability = java_lazy('org.allbinary.game.ag.ai.InputProbability')
GameInput = java_lazy('org.allbinary.game.input.GameInput')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
Visitor = java_lazy('org.allbinary.logic.util.visitor.Visitor')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
BasicRandomAI = java_lazy('org.allbinary.game.ag.ai.tactical.BasicRandomAI')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
BasicRandomAIFactory.__index = BasicRandomAIFactory
BasicRandomAIFactory.className = 'BasicRandomAIFactory'
BasicRandomAIFactory.javaClassName = 'org.allbinary.game.ag.ai.tactical.BasicRandomAIFactory'
BasicRandomAIFactory.java_implements = ' ArtificialIntelligenceInterfaceFactoryInterface '
BasicRandomAIFactory.java_interfaces = ->
  return {ArtificialIntelligenceInterfaceFactoryInterface}
BasicRandomAIFactory._jinit = (self) ->
  return self
BasicRandomAIFactory.new = ->
  return BasicRandomAIFactory._jinit(setmetatable({}, BasicRandomAIFactory))
BasicRandomAIFactory.getInstance = (hashtable, ownerLayerInterface, gameInput) =>
  visitor = hashtable\get(BasicAI.AI_VISITOR)
  if rawequal(visitor, nil)
    error(require('java.lang.Exception').new('No Visitor Provided'), 0)
  inputProbability = hashtable\get(InputProbability.INPUT_PROBABILITY)
  return BasicRandomAI.new(ownerLayerInterface, gameInput, inputProbability, visitor)
return BasicRandomAIFactory

