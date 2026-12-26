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
-- package org.allbinary.game.input.event
GameKeyEventFactory = {}
package.loaded['org.allbinary.game.input.event.GameKeyEventFactory'] = GameKeyEventFactory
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
GameKeyEventSourceInterface = java_lazy('org.allbinary.game.input.GameKeyEventSourceInterface')
Input = java_lazy('org.allbinary.game.input.Input')
InputFactory = java_lazy('org.allbinary.game.input.InputFactory')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
GameKeyEvent = java_lazy('org.allbinary.game.input.event.GameKeyEvent')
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
GameKeyEventFactory.__index = GameKeyEventFactory
GameKeyEventFactory.className = 'GameKeyEventFactory'
GameKeyEventFactory.javaClassName = 'org.allbinary.game.input.event.GameKeyEventFactory'
GameKeyEventFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.TOUCH_BUTTON_SOURCE_ID = 2
  self.MOTION_GESTURE_SOURCE_ID = 3
  self.MAX_SOURCES_pGameKeyEventFactory = 4
  self.ARRAY_pGameKeyEventFactory = java_new_array(nil, self.MAX_SOURCES_pGameKeyEventFactory, InputFactory.getInstance().MAX)
  return
GameKeyEventFactory.getInstance = ->
  if rawequal(GameKeyEventFactory.instance_f, NullUtil.getInstance().NULL_OBJECT)
    GameKeyEventFactory.instance_f = GameKeyEventFactory.new()
  return GameKeyEventFactory.instance_f
GameKeyEventFactory._jinit = (self) ->
  GameKeyEventFactory._init_fields(self)
  return self
GameKeyEventFactory.new = (...) ->
  self = setmetatable({}, GameKeyEventFactory)
  GameKeyEventFactory._jinit(self, ...)
  return self
GameKeyEventFactory.init = =>
  nullUtil = NullUtil.getInstance()
  size = InputFactory.getInstance().MAX
  do
    index = self.MAX_SOURCES_pGameKeyEventFactory
    jm_fn_3 = ->
      java_v = (((index - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      index = java_v
      return java_v
    while (jm_fn_3)() >= 0
      do
        index2 = size
        jm_fn_4 = ->
          java_v = (((index2 - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
          index2 = java_v
          return java_v
        while (jm_fn_4)() >= 0
          self.ARRAY_pGameKeyEventFactory[index + 1][index2 + 1] = GameKeyEvent.createEvent(nullUtil.NULL_OBJECT, index, index2)
  return
GameKeyEventFactory.getInstanceForKey = (anyType, key) =>
  gameKeyEvent = self.ARRAY_pGameKeyEventFactory[anyType\getSourceId() + 1][key + 1]
  return gameKeyEvent
GameKeyEventFactory.getInstanceForInput = (anyType, input) =>
  gameKeyEvent = self.ARRAY_pGameKeyEventFactory[anyType\getSourceId() + 1][input\getId() + 1]
  return gameKeyEvent
GameKeyEventFactory.instance_f = NullUtil.getInstance().NULL_OBJECT
return GameKeyEventFactory

