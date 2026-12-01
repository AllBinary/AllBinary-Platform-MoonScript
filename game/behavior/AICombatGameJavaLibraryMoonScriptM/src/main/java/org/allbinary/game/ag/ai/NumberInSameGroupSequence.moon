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
NumberInSameGroupSequence = {}
package.loaded['org.allbinary.game.ag.ai.NumberInSameGroupSequence'] = NumberInSameGroupSequence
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
SmallIntegerSingletonFactory = java_lazy('org.allbinary.logic.math.SmallIntegerSingletonFactory')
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
NumberInSameGroupSequence.__index = NumberInSameGroupSequence
NumberInSameGroupSequence.className = 'NumberInSameGroupSequence'
NumberInSameGroupSequence.javaClassName = 'org.allbinary.game.ag.ai.NumberInSameGroupSequence'
NumberInSameGroupSequence._init_fields = =>
  if self.NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO == nil
    self.NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO = nil
  if self.NUMBER_ON_SAME_TEAM_SEQUENCE_ONE == nil
    self.NUMBER_ON_SAME_TEAM_SEQUENCE_ONE = nil
  if self.NUMBER_ON_SAME_TEAM_SEQUENCE_TWO == nil
    self.NUMBER_ON_SAME_TEAM_SEQUENCE_TWO = nil
  if self.NUMBER_ON_SAME_TEAM_SEQUENCE_THREE == nil
    self.NUMBER_ON_SAME_TEAM_SEQUENCE_THREE = nil
  if self.NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR == nil
    self.NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR = nil
  if self.NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE == nil
    self.NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE = nil
  if self.NUMBER_ON_SAME_TEAM_SEQUENCE_SIX == nil
    self.NUMBER_ON_SAME_TEAM_SEQUENCE_SIX = nil
  if self.NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN == nil
    self.NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN = nil
  if self.NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT == nil
    self.NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT = nil
  if self.NUMBER_ON_SAME_TEAM_SEQUENCE_NINE == nil
    self.NUMBER_ON_SAME_TEAM_SEQUENCE_NINE = nil
  if self.NUMBER_ON_SAME_TEAM_SEQUENCE == nil
    self.NUMBER_ON_SAME_TEAM_SEQUENCE = nil
  return
NumberInSameGroupSequence.getInstance = ->
  return NumberInSameGroupSequence.new()
NumberInSameGroupSequence._jinit = (self) ->
  NumberInSameGroupSequence._init_fields(self)
  smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
  self.NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO = smallIntegerSingletonFactory\getAt(100)
  self.NUMBER_ON_SAME_TEAM_SEQUENCE_ONE = smallIntegerSingletonFactory\getAt(101)
  self.NUMBER_ON_SAME_TEAM_SEQUENCE_TWO = smallIntegerSingletonFactory\getAt(102)
  self.NUMBER_ON_SAME_TEAM_SEQUENCE_THREE = smallIntegerSingletonFactory\getAt(103)
  self.NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR = smallIntegerSingletonFactory\getAt(104)
  self.NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE = smallIntegerSingletonFactory\getAt(105)
  self.NUMBER_ON_SAME_TEAM_SEQUENCE_SIX = smallIntegerSingletonFactory\getAt(106)
  self.NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN = smallIntegerSingletonFactory\getAt(107)
  self.NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT = smallIntegerSingletonFactory\getAt(108)
  self.NUMBER_ON_SAME_TEAM_SEQUENCE_NINE = smallIntegerSingletonFactory\getAt(109)
  self.NUMBER_ON_SAME_TEAM_SEQUENCE = {self.NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO, self.NUMBER_ON_SAME_TEAM_SEQUENCE_ONE, self.NUMBER_ON_SAME_TEAM_SEQUENCE_THREE, self.NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR, self.NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE, self.NUMBER_ON_SAME_TEAM_SEQUENCE_SIX, self.NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN, self.NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT, self.NUMBER_ON_SAME_TEAM_SEQUENCE_NINE}
  return self
NumberInSameGroupSequence.new = (...) ->
  self = setmetatable({}, NumberInSameGroupSequence)
  NumberInSameGroupSequence._jinit(self, ...)
  return self
return NumberInSameGroupSequence

