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
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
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
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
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

