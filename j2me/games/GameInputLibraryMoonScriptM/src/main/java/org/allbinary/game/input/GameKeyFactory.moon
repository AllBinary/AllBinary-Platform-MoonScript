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
-- package org.allbinary.game.input
GameKeyFactory = {}
package.loaded['org.allbinary.game.input.GameKeyFactory'] = GameKeyFactory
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
Canvas = java_lazy('javax.microedition.lcdui.Canvas')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
CommonPhoneStrings = java_lazy('org.allbinary.string.CommonPhoneStrings')
GameKey = java_lazy('org.allbinary.game.input.GameKey')
InputFactory = java_lazy('org.allbinary.game.input.InputFactory')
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
GameKeyFactory.__index = GameKeyFactory
GameKeyFactory.className = 'GameKeyFactory'
GameKeyFactory.javaClassName = 'org.allbinary.game.input.GameKeyFactory'
GameKeyFactory._init_fields = =>
  self.NONE = GameKey.new((((InputFactory.getInstance().MAX - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 'None')
  self.UP = GameKey.new(Canvas.UP, CommonPhoneStrings.getInstance().UP)
  self.DOWN = GameKey.new(Canvas.DOWN, CommonPhoneStrings.getInstance().DOWN)
  self.LEFT = GameKey.new(Canvas.LEFT, CommonPhoneStrings.getInstance().LEFT)
  self.RIGHT = GameKey.new(Canvas.RIGHT, CommonPhoneStrings.getInstance().RIGHT)
  self.KEY_POUND = GameKey.new(Canvas.KEY_POUND, 'POUND')
  self.KEY_STAR = GameKey.new(Canvas.KEY_STAR, 'STAR')
  self.KEY_NUM0 = GameKey.new(Canvas.KEY_NUM0, CommonPhoneStrings.getInstance().ZERO)
  self.KEY_NUM1 = GameKey.new(Canvas.KEY_NUM1, CommonPhoneStrings.getInstance().ONE)
  self.KEY_NUM2 = GameKey.new(Canvas.KEY_NUM2, CommonPhoneStrings.getInstance().TWO)
  self.KEY_NUM3 = GameKey.new(Canvas.KEY_NUM3, CommonPhoneStrings.getInstance().THREE)
  self.KEY_NUM4 = GameKey.new(Canvas.KEY_NUM4, CommonPhoneStrings.getInstance().FOUR)
  self.KEY_NUM5 = GameKey.new(Canvas.KEY_NUM5, CommonPhoneStrings.getInstance().FIVE)
  self.KEY_NUM6 = GameKey.new(Canvas.KEY_NUM6, CommonPhoneStrings.getInstance().SIX)
  self.KEY_NUM7 = GameKey.new(Canvas.KEY_NUM7, CommonPhoneStrings.getInstance().SEVEN)
  self.KEY_NUM8 = GameKey.new(Canvas.KEY_NUM8, CommonPhoneStrings.getInstance().EIGHT)
  self.KEY_NUM9 = GameKey.new(Canvas.KEY_NUM9, CommonPhoneStrings.getInstance().NINE)
  self.GAME_A = GameKey.new(Canvas.GAME_A, 'Game A')
  self.GAME_B = GameKey.new(Canvas.GAME_B, 'Game B')
  self.GAME_C = GameKey.new(Canvas.GAME_C, 'Game C')
  self.GAME_D = GameKey.new(Canvas.GAME_D, 'Game D')
  self.FIRE = GameKey.new(Canvas.FIRE, CommonPhoneStrings.getInstance().FIRE)
  self.LEVEL_DOWN = GameKey.new((((Canvas.KEY_NUM9 + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 'Cheat Level Up')
  self.LEVEL_UP = GameKey.new((((Canvas.KEY_NUM9 + 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 'Cheat Level Down')
  return
GameKeyFactory._jinit = (self) ->
  GameKeyFactory._init_fields(self)
  return self
GameKeyFactory.new = ->
  return GameKeyFactory._jinit(setmetatable({}, GameKeyFactory))
GameKeyFactory.getInstance = ->
  if rawequal(GameKeyFactory.instance_f, NullUtil.getInstance().NULL_OBJECT)
    GameKeyFactory.instance_f = GameKeyFactory.new()
  return GameKeyFactory.instance_f
GameKeyFactory.instance_f = NullUtil.getInstance().NULL_OBJECT
return GameKeyFactory

