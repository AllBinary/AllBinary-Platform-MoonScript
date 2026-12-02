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
-- package org.allbinary.game.ag.ai.sequence
SequenceAI = {}
package.loaded['org.allbinary.game.ag.ai.sequence.SequenceAI'] = SequenceAI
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
ArtificialIntelligence = java_lazy('org.allbinary.ai.ArtificialIntelligence')
ArtificialIntelligenceInterface = java_lazy('org.allbinary.ai.ArtificialIntelligenceInterface')
ArtificialIntelligenceTransitionInterface = java_lazy('org.allbinary.ai.ArtificialIntelligenceTransitionInterface')
ArrayAI = require('org.allbinary.game.ag.ai.ArrayAI')
GameInput = java_lazy('org.allbinary.game.input.GameInput')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
AllBinaryLayerManager = java_lazy('org.allbinary.layer.AllBinaryLayerManager')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
local java_super_init
java_super_init = (base, self, ...) ->
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  typed = (self, ...) ->
    if test == nil or test(...)
      return override(self, ...)
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return override(self, ...)
    return inherited(self, ...)
  class_jm[mangled] = typed
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
local java_super
java_super = (class_jm, name, count) ->
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method != nil
      return method
    method = rawget(current, name)
    if method != nil and method != rawget(current, name .. '__jdispatcher')
      return method
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  return class_jm[name]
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
SequenceAI.__index = SequenceAI
SequenceAI.className = 'SequenceAI'
SequenceAI.javaClassName = 'org.allbinary.game.ag.ai.sequence.SequenceAI'
setmetatable(SequenceAI, {__index: ArrayAI})
SequenceAI._init_fields = =>
  if self.index == nil
    self.index = 0
  return
SequenceAI._jinit = (self, artificialIntelligenceInterfaceArray, ownerLayerInterface, gameInput) ->
  java_super_init(ArrayAI, self, artificialIntelligenceInterfaceArray, ownerLayerInterface, gameInput)
  SequenceAI._init_fields(self)
  return self
SequenceAI.new = (...) ->
  self = setmetatable({}, SequenceAI)
  SequenceAI._jinit(self, ...)
  return self
SequenceAI.processAI = (allBinaryLayerManager) =>
  self\getArtificialIntelligenceInterface()[self.index + 1]\processAI(allBinaryLayerManager)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager'))
  java_overload(SequenceAI, 'processAI', 1, jm_fn_3)
SequenceAI.next = =>
  self.index = self.index + 1
  artificialIntelligenceInterface = self\getSelectedArtificialIntelligenceInterface()
  if rawequal(artificialIntelligenceInterface\getId(), ArtificialIntelligence.AI_ID)
    artificialIntelligenceTransitionInterface = artificialIntelligenceInterface
    artificialIntelligenceTransitionInterface\transition()
  return
java_overload(SequenceAI, 'next', 0)
SequenceAI.getIndex = =>
  return self.index
java_overload(SequenceAI, 'getIndex', 0)
SequenceAI.setIndex = (index) =>
  self.index = index
  return
do
  jm_fn_4 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(SequenceAI, 'setIndex', 1, jm_fn_4)
SequenceAI.getSelectedArtificialIntelligenceInterface = =>
  return self\getArtificialIntelligenceInterface()[self.index + 1]
java_overload(SequenceAI, 'getSelectedArtificialIntelligenceInterface', 0)
SequenceAI.getName = =>
  return SequenceAI.SEQUENCE_AI
java_overload(SequenceAI, 'getName', 0)
SequenceAI.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(tostring(ArrayAI))
  stringBuffer\append(' Selected AI: ')
  stringBuffer\append(StringUtil.getInstance()\toString(self\getSelectedArtificialIntelligenceInterface()))
  return tostring(stringBuffer)
java_overload(SequenceAI, 'toString', 0)
SequenceAI.__tostring = (self) ->
  return self\toString()
SequenceAI.SEQUENCE_AI = 'Sequence AI'
return SequenceAI

