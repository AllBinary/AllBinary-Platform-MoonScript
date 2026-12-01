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
-- package org.allbinary.graphics
Line = {}
package.loaded['org.allbinary.graphics.Line'] = Line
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
Line.__index = Line
Line.className = 'Line'
Line.javaClassName = 'org.allbinary.graphics.Line'
Line._init_fields = =>
  if self.p1 == nil
    self.p1 = nil
  if self.p2 == nil
    self.p2 = nil
  if self.deltaX == nil
    self.deltaX = 0.0
  if self.deltaY == nil
    self.deltaY = 0.0
  return
Line._jinit = (self, p1, p2) ->
  Line._init_fields(self)
  self.p1 = PointFactory.getInstance().ZERO_ZERO
  self.p2 = self.p1
  self\setP1(p1)
  self\setP2(p2)
  return self
Line.new = (...) ->
  self = setmetatable({}, Line)
  Line._jinit(self, ...)
  return self
Line.getGradient = =>
  return self\getDeltaY() / self\getDeltaX()
Line.update = =>
  self.deltaX = (self\getP1()\getX() + 0.0) - self\getP2()\getX()
  self.deltaY = (self\getP1()\getY() + 0.0) - self\getP2()\getY()
  return
Line.getDeltaX = =>
  return self.deltaX
Line.getDeltaY = =>
  return self.deltaY
Line.getP1 = =>
  return self.p1
Line.getP2 = =>
  return self.p2
Line.setP1 = (p1) =>
  self.p1 = p1
  self\update()
  return
Line.setP2 = (p2) =>
  self.p2 = p2
  self\update()
  return
return Line

