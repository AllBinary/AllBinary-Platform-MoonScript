-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2025 AllBinary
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
SpecialGameInput = {}
package.loaded['org.allbinary.game.layer.special.SpecialGameInput'] = SpecialGameInput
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
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
GameKeyEvent = java_lazy('org.allbinary.game.input.event.GameKeyEvent')
AllBinaryLayerManager = java_lazy('org.allbinary.layer.AllBinaryLayerManager')
SpecialGameInputInterface = require('org.allbinary.game.layer.special.SpecialGameInputInterface')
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
SpecialGameInput.__index = SpecialGameInput
SpecialGameInput.className = 'SpecialGameInput'
SpecialGameInput.javaClassName = 'org.allbinary.game.layer.special.SpecialGameInput'
SpecialGameInput.java_implements = ' SpecialGameInputInterface '
SpecialGameInput.java_interfaces = ->
  return {SpecialGameInputInterface}
SpecialGameInput._jinit = (self) ->
  return self
SpecialGameInput.new = ->
  return SpecialGameInput._jinit(setmetatable({}, SpecialGameInput))
SpecialGameInput.up = =>
  return
SpecialGameInput.down = =>
  return
SpecialGameInput.right = =>
  return
SpecialGameInput.left = =>
  return
SpecialGameInput.strafeLeft = =>
  return
SpecialGameInput.strafeRight = =>
  return
SpecialGameInput.fire = (layerManager, gameKeyEvent) =>
  return
SpecialGameInput.special1 = (layerManager, gameKeyEvent) =>
  return
SpecialGameInput.special2 = (layerManager, gameKeyEvent) =>
  return
SpecialGameInput.special3 = (layerManager, gameKeyEvent) =>
  return
SpecialGameInput.special4 = (layerManager, gameKeyEvent) =>
  return
SpecialGameInput.special5 = (layerManager, gameKeyEvent) =>
  return
SpecialGameInput.paint = (graphics) =>
  return
SpecialGameInput.paintThreed = (graphics) =>
  return
return SpecialGameInput

