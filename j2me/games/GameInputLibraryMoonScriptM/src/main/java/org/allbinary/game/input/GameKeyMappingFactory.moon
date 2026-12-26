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
GameKeyMappingFactory = {}
package.loaded['org.allbinary.game.input.GameKeyMappingFactory'] = GameKeyMappingFactory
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
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
GameKey = java_lazy('org.allbinary.game.input.GameKey')
GameKeyFactory = java_lazy('org.allbinary.game.input.GameKeyFactory')
InputFactory = java_lazy('org.allbinary.game.input.InputFactory')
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
GameKeyMappingFactory.__index = GameKeyMappingFactory
GameKeyMappingFactory.className = 'GameKeyMappingFactory'
GameKeyMappingFactory.javaClassName = 'org.allbinary.game.input.GameKeyMappingFactory'
GameKeyMappingFactory._init_fields = =>
  self.intKeyToGameKey_pGameKeyMappingFactory = java_new_array(nil, InputFactory.getInstance().MAX)
  return
GameKeyMappingFactory.getInstance = ->
  if rawequal(GameKeyMappingFactory.instance_f, NullUtil.getInstance().NULL_OBJECT)
    GameKeyMappingFactory.instance_f = GameKeyMappingFactory.new()
  return GameKeyMappingFactory.instance_f
GameKeyMappingFactory._jinit = (self) ->
  GameKeyMappingFactory._init_fields(self)
  gameKeyFactory = GameKeyFactory.getInstance()
  self\setGameKey(gameKeyFactory.NONE)
  self\setGameKey(gameKeyFactory.UP)
  self\setGameKey(gameKeyFactory.DOWN)
  self\setGameKey(gameKeyFactory.LEFT)
  self\setGameKey(gameKeyFactory.RIGHT)
  self\setGameKey(gameKeyFactory.KEY_POUND)
  self\setGameKey(gameKeyFactory.KEY_STAR)
  self\setGameKey(gameKeyFactory.KEY_NUM0)
  self\setGameKey(gameKeyFactory.KEY_NUM1)
  self\setGameKey(gameKeyFactory.KEY_NUM2)
  self\setGameKey(gameKeyFactory.KEY_NUM3)
  self\setGameKey(gameKeyFactory.KEY_NUM4)
  self\setGameKey(gameKeyFactory.KEY_NUM5)
  self\setGameKey(gameKeyFactory.KEY_NUM6)
  self\setGameKey(gameKeyFactory.KEY_NUM7)
  self\setGameKey(gameKeyFactory.KEY_NUM8)
  self\setGameKey(gameKeyFactory.KEY_NUM9)
  self\setGameKey(gameKeyFactory.GAME_A)
  self\setGameKey(gameKeyFactory.GAME_B)
  self\setGameKey(gameKeyFactory.GAME_C)
  self\setGameKey(gameKeyFactory.GAME_D)
  self\setGameKey(gameKeyFactory.FIRE)
  self\setGameKey(gameKeyFactory.LEVEL_DOWN)
  self\setGameKey(gameKeyFactory.LEVEL_UP)
  return self
GameKeyMappingFactory.new = (...) ->
  self = setmetatable({}, GameKeyMappingFactory)
  GameKeyMappingFactory._jinit(self, ...)
  return self
GameKeyMappingFactory.getGameKey = (key) =>
  return self.intKeyToGameKey_pGameKeyMappingFactory[key + 1]
GameKeyMappingFactory.setGameKey = (gameKey) =>
  do
    java_a, java_i = self.intKeyToGameKey_pGameKeyMappingFactory, gameKey\getId()
    java_a[java_i + 1] = gameKey
  return
GameKeyMappingFactory.instance_f = NullUtil.getInstance().NULL_OBJECT
return GameKeyMappingFactory

