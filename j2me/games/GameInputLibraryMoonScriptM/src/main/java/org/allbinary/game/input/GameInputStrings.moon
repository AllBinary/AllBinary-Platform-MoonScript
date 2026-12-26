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
GameInputStrings = {}
package.loaded['org.allbinary.game.input.GameInputStrings'] = GameInputStrings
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
GameInputStrings.__index = GameInputStrings
GameInputStrings.className = 'GameInputStrings'
GameInputStrings.javaClassName = 'org.allbinary.game.input.GameInputStrings'
GameInputStrings._init_fields = =>
  self.PROCESS_INPUT = 'processInput'
  self.KEY_PRESSED = 'keyPressed'
  self.KEY_RELEASED = 'keyReleased'
  self.KEY_REPEATED = 'keyRepeated'
  self.ON_PRESS_GAME_KEY = 'onPressGameKeyEvent'
  self.ON_DOWN_GAME_KEY = 'onDownGameKeyEvent'
  self.ON_UP_GAME_KEY = 'onUpGameKeyEvent'
  self.NO_KEY = 'Key Code Not Mapped For Game: '
  self.ADD_KEY_EVENT = 'addGameKeyEvent'
  self.REMOVE_KEY_EVENT = 'removeGameKeyEvent'
  self.STRAFE_LEFT = 'strafeLeft'
  self.STRAFE_RIGHT = 'strafeRight'
  self.PROCESS_MOTION_INPUT = 'processMotionInput'
  self.UDPATE_CURRENT_TOUCH_INPUT_FACTORY = 'updateCurrentTouchInputFactory'
  self.ENABLE_PLAYER_GAME_INPUTS = 'Enabling PlayerGameInputs: '
  self.ENABLE_PLAYER_GAME_INPUT = 'Enabling PlayerGameInput: '
  return
GameInputStrings._jinit = (self) ->
  GameInputStrings._init_fields(self)
  return self
GameInputStrings.new = ->
  return GameInputStrings._jinit(setmetatable({}, GameInputStrings))
GameInputStrings.getInstance = ->
  return GameInputStrings.instance_f
GameInputStrings.instance_f = GameInputStrings.new()
return GameInputStrings

