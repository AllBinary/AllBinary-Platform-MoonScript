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
SpecialGameInputInterface = {}
package.loaded['org.allbinary.game.layer.special.SpecialGameInputInterface'] = SpecialGameInputInterface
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
GameKeyEvent = java_lazy('org.allbinary.game.input.event.GameKeyEvent')
PaintableInterface = require('org.allbinary.graphics.paint.PaintableInterface')
AllBinaryLayerManager = java_lazy('org.allbinary.layer.AllBinaryLayerManager')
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
SpecialGameInputInterface.__index = SpecialGameInputInterface
SpecialGameInputInterface.className = 'SpecialGameInputInterface'
SpecialGameInputInterface.javaClassName = 'org.allbinary.game.layer.special.SpecialGameInputInterface'
setmetatable(SpecialGameInputInterface, {__index: PaintableInterface})
SpecialGameInputInterface.java_interfaces = ->
  return {PaintableInterface}
SpecialGameInputInterface.up = =>
  error('abstract method up')
  return
SpecialGameInputInterface.down = =>
  error('abstract method down')
  return
SpecialGameInputInterface.right = =>
  error('abstract method right')
  return
SpecialGameInputInterface.left = =>
  error('abstract method left')
  return
SpecialGameInputInterface.strafeLeft = =>
  error('abstract method strafeLeft')
  return
SpecialGameInputInterface.strafeRight = =>
  error('abstract method strafeRight')
  return
SpecialGameInputInterface.fire = (layerManager, gameKeyEvent) =>
  error('abstract method fire')
  return
SpecialGameInputInterface.special1 = (layerManager, gameKeyEvent) =>
  error('abstract method special1')
  return
SpecialGameInputInterface.special2 = (layerManager, gameKeyEvent) =>
  error('abstract method special2')
  return
SpecialGameInputInterface.special3 = (layerManager, gameKeyEvent) =>
  error('abstract method special3')
  return
SpecialGameInputInterface.special4 = (layerManager, gameKeyEvent) =>
  error('abstract method special4')
  return
SpecialGameInputInterface.special5 = (layerManager, gameKeyEvent) =>
  error('abstract method special5')
  return
return SpecialGameInputInterface

