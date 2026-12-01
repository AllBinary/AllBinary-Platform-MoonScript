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
NumberOnOwnGroupSequenceAIFactory = {}
package.loaded['org.allbinary.game.ag.ai.NumberOnOwnGroupSequenceAIFactory'] = NumberOnOwnGroupSequenceAIFactory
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
GameInput = java_lazy('org.allbinary.game.input.GameInput')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
NumberInSameGroupSequence = java_lazy('org.allbinary.game.ag.ai.NumberInSameGroupSequence')
NumberOnOwnGroupSequenceAI = java_lazy('org.allbinary.game.ag.ai.NumberOnOwnGroupSequenceAI')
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
NumberOnOwnGroupSequenceAIFactory.__index = NumberOnOwnGroupSequenceAIFactory
NumberOnOwnGroupSequenceAIFactory.className = 'NumberOnOwnGroupSequenceAIFactory'
NumberOnOwnGroupSequenceAIFactory.javaClassName = 'org.allbinary.game.ag.ai.NumberOnOwnGroupSequenceAIFactory'
NumberOnOwnGroupSequenceAIFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
NumberOnOwnGroupSequenceAIFactory._jinit = (self) ->
  NumberOnOwnGroupSequenceAIFactory._init_fields(self)
  return self
NumberOnOwnGroupSequenceAIFactory.new = ->
  return NumberOnOwnGroupSequenceAIFactory._jinit(setmetatable({}, NumberOnOwnGroupSequenceAIFactory))
NumberOnOwnGroupSequenceAIFactory.getInstance = (hashtable, artificialIntelligenceInterface, ownerLayerInterface, gameInput) =>
  integerArray = NumberInSameGroupSequence.getInstance().NUMBER_ON_SAME_TEAM_SEQUENCE
  list = BasicArrayListD.new()
  for index = 0, (integerArray.n or (#integerArray)) - 1
    integerCanBeNull = hashtable\get(integerArray[index + 1])
    if rawequal(integerCanBeNull, nil)
      break
    list\add(integerCanBeNull)
  stringBuffer = StringMaker.new()
  stringBuffer\append('Total AI Properties: ')
  stringBuffer\appendint(list\size())
  stringBuffer\append(' == Total AI: ')
  stringBuffer\appendint((artificialIntelligenceInterface.n or (#artificialIntelligenceInterface)))
  stringBuffer\append(' + 1')
  commonStrings = CommonStrings.getInstance()
  self.logUtil\putF(tostring(stringBuffer), self, commonStrings.GET_INSTANCE)
  if (artificialIntelligenceInterface.n or (#artificialIntelligenceInterface)) - 1 > list\size()
    error(require('java.lang.Exception').new('Not enough AI properties.'), 0)
  if (artificialIntelligenceInterface.n or (#artificialIntelligenceInterface)) - 1 < list\size()
    error(require('java.lang.Exception').new('Too Many AI properties.'), 0)
  numberOnSameTeam = java_new_array(nil, list\size())
  for index = 0, (numberOnSameTeam.n or (#numberOnSameTeam)) - 1
    numberOnSameTeam[index + 1] = list.objectArray[index + 1]
  return NumberOnOwnGroupSequenceAI.new(numberOnSameTeam, artificialIntelligenceInterface, ownerLayerInterface, gameInput)
return NumberOnOwnGroupSequenceAIFactory

