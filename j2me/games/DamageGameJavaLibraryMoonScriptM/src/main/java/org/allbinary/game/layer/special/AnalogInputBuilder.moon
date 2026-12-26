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
-- package org.allbinary.game.layer.special
AnalogInputBuilder = {}
package.loaded['org.allbinary.game.layer.special.AnalogInputBuilder'] = AnalogInputBuilder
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
GameInputProcessor = java_lazy('org.allbinary.game.input.GameInputProcessor')
CollidableDestroyableDamageableLayer = java_lazy('org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer')
Special1GameInputProcessor = java_lazy('org.allbinary.game.layer.special.Special1GameInputProcessor')
Special3GameInputProcessor = java_lazy('org.allbinary.game.layer.special.Special3GameInputProcessor')
SpecialAnalogDownGameInputProcessor = java_lazy('org.allbinary.game.layer.special.SpecialAnalogDownGameInputProcessor')
SpecialAnalogLeftGameInputProcessor = java_lazy('org.allbinary.game.layer.special.SpecialAnalogLeftGameInputProcessor')
SpecialAnalogLeftTriggerGameInputProcessor = java_lazy('org.allbinary.game.layer.special.SpecialAnalogLeftTriggerGameInputProcessor')
SpecialAnalogRightGameInputProcessor = java_lazy('org.allbinary.game.layer.special.SpecialAnalogRightGameInputProcessor')
SpecialAnalogRightTriggerGameInputProcessor = java_lazy('org.allbinary.game.layer.special.SpecialAnalogRightTriggerGameInputProcessor')
SpecialAnalogUpGameInputProcessor = java_lazy('org.allbinary.game.layer.special.SpecialAnalogUpGameInputProcessor')
SpecialDownGameInputProcessor = java_lazy('org.allbinary.game.layer.special.SpecialDownGameInputProcessor')
SpecialLeftGameInputProcessor = java_lazy('org.allbinary.game.layer.special.SpecialLeftGameInputProcessor')
SpecialRightGameInputProcessor = java_lazy('org.allbinary.game.layer.special.SpecialRightGameInputProcessor')
SpecialUpGameInputProcessor = java_lazy('org.allbinary.game.layer.special.SpecialUpGameInputProcessor')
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
AnalogInputBuilder.__index = AnalogInputBuilder
AnalogInputBuilder.className = 'AnalogInputBuilder'
AnalogInputBuilder.javaClassName = 'org.allbinary.game.layer.special.AnalogInputBuilder'
AnalogInputBuilder._jinit = (self) ->
  return self
AnalogInputBuilder.new = ->
  return AnalogInputBuilder._jinit(setmetatable({}, AnalogInputBuilder))
AnalogInputBuilder.getInstance = ->
  return AnalogInputBuilder.instance_f
AnalogInputBuilder.disable = (inputProcessorArray, collidableDestroyableDamageableLayer) =>
  inputProcessorArray[Canvas.UP + 1] = SpecialUpGameInputProcessor.new(collidableDestroyableDamageableLayer)
  inputProcessorArray[Canvas.DOWN + 1] = SpecialDownGameInputProcessor.new(collidableDestroyableDamageableLayer)
  inputProcessorArray[Canvas.RIGHT + 1] = SpecialRightGameInputProcessor.new(collidableDestroyableDamageableLayer)
  inputProcessorArray[Canvas.LEFT + 1] = SpecialLeftGameInputProcessor.new(collidableDestroyableDamageableLayer)
  inputProcessorArray[Canvas.KEY_NUM0 + 1] = Special1GameInputProcessor.new(collidableDestroyableDamageableLayer)
  inputProcessorArray[Canvas.KEY_NUM5 + 1] = Special3GameInputProcessor.new(collidableDestroyableDamageableLayer)
  return
AnalogInputBuilder.enable = (inputProcessorArray, collidableDestroyableDamageableLayer) =>
  inputProcessorArray[Canvas.UP + 1] = SpecialAnalogUpGameInputProcessor.new(collidableDestroyableDamageableLayer)
  inputProcessorArray[Canvas.DOWN + 1] = SpecialAnalogDownGameInputProcessor.new(collidableDestroyableDamageableLayer)
  inputProcessorArray[Canvas.RIGHT + 1] = SpecialAnalogRightGameInputProcessor.new(collidableDestroyableDamageableLayer)
  inputProcessorArray[Canvas.LEFT + 1] = SpecialAnalogLeftGameInputProcessor.new(collidableDestroyableDamageableLayer)
  inputProcessorArray[Canvas.KEY_NUM0 + 1] = SpecialAnalogLeftTriggerGameInputProcessor.new(collidableDestroyableDamageableLayer)
  inputProcessorArray[Canvas.KEY_NUM5 + 1] = SpecialAnalogRightTriggerGameInputProcessor.new(collidableDestroyableDamageableLayer)
  return
AnalogInputBuilder.instance_f = AnalogInputBuilder.new()
return AnalogInputBuilder

