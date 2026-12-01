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
-- package org.allbinary.game.ai
ArtificialIntelligenceInterfaceFactoryInterfaceFactory = {}
package.loaded['org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterfaceFactory'] = ArtificialIntelligenceInterfaceFactoryInterfaceFactory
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
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
BasicArrayListUtil = java_lazy('org.allbinary.util.BasicArrayListUtil')
ArtificialIntelligenceInterfaceFactoryInterface = java_lazy('org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterface')
BasicAI = java_lazy('org.allbinary.game.ai.BasicAI')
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
ArtificialIntelligenceInterfaceFactoryInterfaceFactory.__index = ArtificialIntelligenceInterfaceFactoryInterfaceFactory
ArtificialIntelligenceInterfaceFactoryInterfaceFactory.className = 'ArtificialIntelligenceInterfaceFactoryInterfaceFactory'
ArtificialIntelligenceInterfaceFactoryInterfaceFactory.javaClassName = 'org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterfaceFactory'
ArtificialIntelligenceInterfaceFactoryInterfaceFactory._init_fields = =>
  self.list = BasicArrayListUtil.getInstance()\getImmutableInstance()
  return
ArtificialIntelligenceInterfaceFactoryInterfaceFactory._jinit = (self) ->
  ArtificialIntelligenceInterfaceFactoryInterfaceFactory._init_fields(self)
  return self
ArtificialIntelligenceInterfaceFactoryInterfaceFactory.new = ->
  return ArtificialIntelligenceInterfaceFactoryInterfaceFactory._jinit(setmetatable({}, ArtificialIntelligenceInterfaceFactoryInterfaceFactory))
ArtificialIntelligenceInterfaceFactoryInterfaceFactory.clear = =>
  self.list = BasicArrayListD.new()
  return
ArtificialIntelligenceInterfaceFactoryInterfaceFactory.getInstance = ->
  return ArtificialIntelligenceInterfaceFactoryInterfaceFactory.SINGLETON
ArtificialIntelligenceInterfaceFactoryInterfaceFactory.getInstanceFromCollection = (hashtable) =>
  typeInteger = hashtable\get(BasicAI.ID)
  type = require('allbinary_java').number_value(typeInteger, 'intValue')
  artificialIntelligenceInterfaceFactoryInterface = self.list.objectArray[type - 1 + 1]
  return artificialIntelligenceInterfaceFactoryInterface
ArtificialIntelligenceInterfaceFactoryInterfaceFactory.add = (artificialIntelligenceInterfaceFactoryInterface) =>
  self.list\add(artificialIntelligenceInterfaceFactoryInterface)
  return
ArtificialIntelligenceInterfaceFactoryInterfaceFactory.SINGLETON = ArtificialIntelligenceInterfaceFactoryInterfaceFactory.new()
return ArtificialIntelligenceInterfaceFactoryInterfaceFactory

