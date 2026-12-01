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
GPoint = {}
package.loaded['org.allbinary.graphics.GPoint'] = GPoint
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
JsType = java_lazy('jsinterop.annotations.JsType')
JsMethod = java_lazy('jsinterop.annotations.JsMethod')
JsConstructor = java_lazy('jsinterop.annotations.JsConstructor')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
PositionStrings = java_lazy('org.allbinary.math.PositionStrings')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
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
GPoint.__index = GPoint
GPoint.className = 'GPoint'
GPoint.javaClassName = 'org.allbinary.graphics.GPoint'
GPoint._init_fields = =>
  if self.x == nil
    self.x = 0
  if self.y == nil
    self.y = 0
  if self.z == nil
    self.z = 0
  return
GPoint.getInstance = (point) ->
  return GPoint.new(point\getX(), point\getY(), point\getZ())
GPoint._jinit = (self, x, y, z) ->
  GPoint._init_fields(self)
  self.x = x
  self.y = y
  self.z = z
  return self
GPoint.new = (...) ->
  self = setmetatable({}, GPoint)
  GPoint._jinit(self, ...)
  return self
GPoint.getX = =>
  return self.x
GPoint.getY = =>
  return self.y
GPoint.getZ = =>
  return self.z
GPoint.getRawX = =>
  return self.x
GPoint.getRawY = =>
  return self.y
GPoint.getRawZ = =>
  return self.z
GPoint.toString = =>
  return GPoint.toStringStatic(self\getX(), self\getY(), self\getZ())
GPoint.__tostring = (self) ->
  return self\toString()
GPoint.toStringStatic = (x, y, z) ->
  stringBuffer = StringMaker.new()
  positionStrings = PositionStrings.getInstance()
  stringBuffer\append(GPoint.POINT_LABEL)
  stringBuffer\append(positionStrings.X_LABEL)
  stringBuffer\appendint(x)
  stringBuffer\append(CommonSeps.getInstance().SPACE)
  stringBuffer\append(positionStrings.Y_LABEL)
  stringBuffer\appendint(y)
  stringBuffer\append(CommonSeps.getInstance().SPACE)
  stringBuffer\append(positionStrings.Z_LABEL)
  stringBuffer\appendint(z)
  return tostring(stringBuffer)
GPoint.POINT_LABEL = 'Point: '
return GPoint

