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
-- package org.allbinary.game.graphics.hud
HudGraphicsPosition = {}
package.loaded['org.allbinary.game.graphics.hud.HudGraphicsPosition'] = HudGraphicsPosition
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
GPoint = java_lazy('org.allbinary.graphics.GPoint')
PointFactory = java_lazy('org.allbinary.graphics.PointFactory')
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
HudGraphicsPosition.__index = HudGraphicsPosition
HudGraphicsPosition.className = 'HudGraphicsPosition'
HudGraphicsPosition.javaClassName = 'org.allbinary.game.graphics.hud.HudGraphicsPosition'
HudGraphicsPosition._init_fields = =>
  if self.anchor == nil
    self.anchor = 0
  self.point = PointFactory.getInstance().ZERO_ZERO
  return
HudGraphicsPosition._jinit = (self, point, anchor) ->
  HudGraphicsPosition._init_fields(self)
  self\setAnchor(anchor)
  self\setPoint(point)
  return self
HudGraphicsPosition.new = (...) ->
  self = setmetatable({}, HudGraphicsPosition)
  HudGraphicsPosition._jinit(self, ...)
  return self
HudGraphicsPosition.getAnchor = =>
  return self.anchor
HudGraphicsPosition.setAnchor = (anchor) =>
  self.anchor = anchor
  return
HudGraphicsPosition.getPoint = =>
  return self.point
HudGraphicsPosition.setPoint = (point) =>
  self.point = point
  return
HudGraphicsPosition.NULL_HUD_GRAPHICS_POSITION = HudGraphicsPosition.new(PointFactory.getInstance().ZERO_ZERO, 9)
return HudGraphicsPosition

