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
KeyPressesAIFactory = {}
package.loaded['org.allbinary.game.ag.ai.KeyPressesAIFactory'] = KeyPressesAIFactory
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
InputFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.InputFeatureFactory')
GameInput = java_lazy('org.allbinary.game.input.GameInput')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
KeyPressesAI = java_lazy('org.allbinary.game.ag.ai.KeyPressesAI')
MultiKeyPressesAI = java_lazy('org.allbinary.game.ag.ai.MultiKeyPressesAI')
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
KeyPressesAIFactory.__index = KeyPressesAIFactory
KeyPressesAIFactory.className = 'KeyPressesAIFactory'
KeyPressesAIFactory.javaClassName = 'org.allbinary.game.ag.ai.KeyPressesAIFactory'
KeyPressesAIFactory.java_implements = ' ArtificialIntelligenceInterfaceFactoryInterface '
KeyPressesAIFactory.java_interfaces = ->
  return {ArtificialIntelligenceInterfaceFactoryInterface}
KeyPressesAIFactory._jinit = (self) ->
  return self
KeyPressesAIFactory.new = ->
  return KeyPressesAIFactory._jinit(setmetatable({}, KeyPressesAIFactory))
KeyPressesAIFactory.getInstance = (hashtable, ownerLayerInterface, gameInput) =>
  isSingleKeyProcessing = InputFeatureFactory.getInstance()\isSingleKeyProcessing()
  if isSingleKeyProcessing
    return KeyPressesAI.new(hashtable, ownerLayerInterface, gameInput)
  else
    return MultiKeyPressesAI.new(hashtable, ownerLayerInterface, gameInput)
  return
return KeyPressesAIFactory

