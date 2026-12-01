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
-- package org.allbinary.ai
ArtificialIntelligence = {}
package.loaded['org.allbinary.ai.ArtificialIntelligence'] = ArtificialIntelligence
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
AllBinaryLayerManager = java_lazy('org.allbinary.layer.AllBinaryLayerManager')
ArtificialIntelligenceInterface = require('org.allbinary.ai.ArtificialIntelligenceInterface')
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
ArtificialIntelligence.__index = ArtificialIntelligence
ArtificialIntelligence.className = 'ArtificialIntelligence'
ArtificialIntelligence.javaClassName = 'org.allbinary.ai.ArtificialIntelligence'
ArtificialIntelligence.java_implements = ' ArtificialIntelligenceInterface '
ArtificialIntelligence.java_interfaces = ->
  return {ArtificialIntelligenceInterface}
ArtificialIntelligence.getInstance = ->
  return ArtificialIntelligence.instance_f
ArtificialIntelligence._jinit = (self) ->
  return self
ArtificialIntelligence.new = (...) ->
  self = setmetatable({}, ArtificialIntelligence)
  ArtificialIntelligence._jinit(self, ...)
  return self
ArtificialIntelligence.processAI = (layerManager) =>
  return
ArtificialIntelligence.getId = =>
  return 1
ArtificialIntelligence.AI_ID = 2
ArtificialIntelligence.instance_f = ArtificialIntelligence.new()
return ArtificialIntelligence

