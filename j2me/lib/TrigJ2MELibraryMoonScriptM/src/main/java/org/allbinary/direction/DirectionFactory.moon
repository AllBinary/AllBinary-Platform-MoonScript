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
-- package org.allbinary.direction
DirectionFactory = {}
package.loaded['org.allbinary.direction.DirectionFactory'] = DirectionFactory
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
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonPhoneStrings = java_lazy('org.allbinary.string.CommonPhoneStrings')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
Direction = java_lazy('org.allbinary.direction.Direction')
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
DirectionFactory.__index = DirectionFactory
DirectionFactory.className = 'DirectionFactory'
DirectionFactory.javaClassName = 'org.allbinary.direction.DirectionFactory'
DirectionFactory._init_fields = =>
  self.NAME = 'DIRECTION'
  self.LEFT = Direction.new(CommonPhoneStrings.getInstance().LEFT, 'WEST', 0, 1)
  self.RIGHT = Direction.new(CommonPhoneStrings.getInstance().RIGHT, 'EAST', 1, 0)
  self.DOWN = Direction.new(CommonPhoneStrings.getInstance().DOWN, 'SOUTH', 2, 0)
  self.UP = Direction.new(CommonPhoneStrings.getInstance().UP, 'NORTH', 3, 0)
  if self.UP_LEFT == nil
    self.UP_LEFT = nil
  if self.UP_RIGHT == nil
    self.UP_RIGHT = nil
  if self.DOWN_LEFT == nil
    self.DOWN_LEFT = nil
  if self.DOWN_RIGHT == nil
    self.DOWN_RIGHT = nil
  self.NOT_BORDERED_WITH = Direction.new('NOT_BORDERED_WITH', 'NOT_BORDERED_WITH', 8, 0)
  self.NO_DIRECTION = Direction.new('NO_DIRECTION', 'NO_DIRECTION', 9, 0)
  self.TOP = Direction.new('TOP', 'TOP', 10, 0)
  self.BOTTOM = Direction.new('BOTTOM', 'BOTTOM', 11, 0)
  self.ALL_DIRECTION = Direction.new('ALL_DIRECTION', 'ALL_DIRECTION', 12, 0)
  return
DirectionFactory.getInstance = ->
  return DirectionFactory.instance_f
DirectionFactory._jinit = (self) ->
  DirectionFactory._init_fields(self)
  stringBuffer = StringMaker.new()
  commonSeps = CommonSeps.getInstance()
  self.UP_LEFT = Direction.new('UP LEFT', require('allbinary_java').to_string(stringBuffer\append(self.UP\getOtherName())\append(commonSeps.SPACE)\append(self.LEFT\getOtherName())), 4, 0)
  stringBuffer\delete(0, stringBuffer\length())
  self.UP_RIGHT = Direction.new('UP RIGHT', require('allbinary_java').to_string(stringBuffer\append(self.UP\getOtherName())\append(commonSeps.SPACE)\append(self.RIGHT\getOtherName())), 5, 0)
  stringBuffer\delete(0, stringBuffer\length())
  self.DOWN_LEFT = Direction.new('DOWN LEFT', require('allbinary_java').to_string(stringBuffer\append(self.DOWN\getOtherName())\append(commonSeps.SPACE)\append(self.LEFT\getOtherName())), 6, 0)
  stringBuffer\delete(0, stringBuffer\length())
  self.DOWN_RIGHT = Direction.new('DOWN RIGHT', require('allbinary_java').to_string(stringBuffer\append(self.DOWN\getOtherName())\append(commonSeps.SPACE)\append(self.RIGHT\getOtherName())), 7, 0)
  return self
DirectionFactory.new = (...) ->
  self = setmetatable({}, DirectionFactory)
  DirectionFactory._jinit(self, ...)
  return self
DirectionFactory.instance_f = DirectionFactory.new()
return DirectionFactory

