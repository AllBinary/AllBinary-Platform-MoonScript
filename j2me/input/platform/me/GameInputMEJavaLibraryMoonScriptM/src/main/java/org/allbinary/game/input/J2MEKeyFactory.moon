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
J2MEKeyFactory = {}
package.loaded['org.allbinary.game.input.J2MEKeyFactory'] = J2MEKeyFactory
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
GameKey = java_lazy('org.allbinary.game.input.GameKey')
GameKeyFactory = java_lazy('org.allbinary.game.input.GameKeyFactory')
Input = java_lazy('org.allbinary.game.input.Input')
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
J2MEKeyFactory.__index = J2MEKeyFactory
J2MEKeyFactory.className = 'J2MEKeyFactory'
J2MEKeyFactory.javaClassName = 'org.allbinary.game.input.J2MEKeyFactory'
J2MEKeyFactory._init_fields = =>
  self.gameKeyFactory_pJ2MEKeyFactory = GameKeyFactory.getInstance()
  return
J2MEKeyFactory.getInstance = ->
  return J2MEKeyFactory.instance_f
J2MEKeyFactory._jinit = (self) ->
  J2MEKeyFactory._init_fields(self)
  return self
J2MEKeyFactory.new = (...) ->
  self = setmetatable({}, J2MEKeyFactory)
  J2MEKeyFactory._jinit(self, ...)
  return self
J2MEKeyFactory.init = =>
  gameKeyArray = {self.gameKeyFactory_pJ2MEKeyFactory.DOWN, self.gameKeyFactory_pJ2MEKeyFactory.FIRE, self.gameKeyFactory_pJ2MEKeyFactory.GAME_A, self.gameKeyFactory_pJ2MEKeyFactory.GAME_B, self.gameKeyFactory_pJ2MEKeyFactory.GAME_C, self.gameKeyFactory_pJ2MEKeyFactory.GAME_D, self.gameKeyFactory_pJ2MEKeyFactory.KEY_NUM0, self.gameKeyFactory_pJ2MEKeyFactory.KEY_NUM1, self.gameKeyFactory_pJ2MEKeyFactory.KEY_NUM2, self.gameKeyFactory_pJ2MEKeyFactory.KEY_NUM3, self.gameKeyFactory_pJ2MEKeyFactory.KEY_NUM4, self.gameKeyFactory_pJ2MEKeyFactory.KEY_NUM5, self.gameKeyFactory_pJ2MEKeyFactory.KEY_NUM6, self.gameKeyFactory_pJ2MEKeyFactory.KEY_NUM7, self.gameKeyFactory_pJ2MEKeyFactory.KEY_NUM8, self.gameKeyFactory_pJ2MEKeyFactory.KEY_NUM9, self.gameKeyFactory_pJ2MEKeyFactory.KEY_POUND, self.gameKeyFactory_pJ2MEKeyFactory.KEY_STAR, self.gameKeyFactory_pJ2MEKeyFactory.LEFT, self.gameKeyFactory_pJ2MEKeyFactory.LEVEL_DOWN, self.gameKeyFactory_pJ2MEKeyFactory.LEVEL_UP, self.gameKeyFactory_pJ2MEKeyFactory.NONE, self.gameKeyFactory_pJ2MEKeyFactory.RIGHT, self.gameKeyFactory_pJ2MEKeyFactory.UP}
  inputFactory = InputFactory.getInstance()
  do
    index = (gameKeyArray.n or (#gameKeyArray))
    jm_fn_3 = ->
      java_v = (((index - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      index = java_v
      return java_v
    while (jm_fn_3)() >= 0
      inputFactory\add(gameKeyArray[index + 1]\getId(), gameKeyArray[index + 1])
  return
J2MEKeyFactory.isSubmission = (input) =>
  if rawequal(input, self.gameKeyFactory_pJ2MEKeyFactory.FIRE)
    return true
  return false
J2MEKeyFactory.isDelete = (input) =>
  if rawequal(input, self.gameKeyFactory_pJ2MEKeyFactory.GAME_D)
    return true
  return false
J2MEKeyFactory.isBackSpace = (input) =>
  return false
J2MEKeyFactory.isUp = (input) =>
  if rawequal(input, self.gameKeyFactory_pJ2MEKeyFactory.UP)
    return true
  return false
J2MEKeyFactory.isDown = (input) =>
  if rawequal(input, self.gameKeyFactory_pJ2MEKeyFactory.DOWN)
    return true
  return false
J2MEKeyFactory.isLeft = (input) =>
  if rawequal(input, self.gameKeyFactory_pJ2MEKeyFactory.LEFT)
    return true
  return false
J2MEKeyFactory.isRight = (input) =>
  if rawequal(input, self.gameKeyFactory_pJ2MEKeyFactory.RIGHT)
    return true
  return false
J2MEKeyFactory.isEnter = (input) =>
  if rawequal(input, self.gameKeyFactory_pJ2MEKeyFactory.FIRE)
    return true
  return false
J2MEKeyFactory.instance_f = J2MEKeyFactory.new()
return J2MEKeyFactory

