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

