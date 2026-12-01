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
Rectangle = {}
package.loaded['org.allbinary.graphics.Rectangle'] = Rectangle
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
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
GPoint = java_lazy('org.allbinary.graphics.GPoint')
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
Rectangle.__index = Rectangle
Rectangle.className = 'Rectangle'
Rectangle.javaClassName = 'org.allbinary.graphics.Rectangle'
Rectangle._init_fields = =>
  if self.point == nil
    self.point = nil
  if self.width == nil
    self.width = 0
  if self.height == nil
    self.height = 0
  return
Rectangle._jinit = (self, point, width, height) ->
  Rectangle._init_fields(self)
  self.point = point
  self.width = width
  self.height = height
  return self
Rectangle.new = (...) ->
  self = setmetatable({}, Rectangle)
  Rectangle._jinit(self, ...)
  return self
Rectangle.getPoint = =>
  return self.point
Rectangle.setPoint = (point) =>
  self.point = point
  return
Rectangle.getMaxX = =>
  return self.point\getX() + self.width
Rectangle.getMaxY = =>
  return self.point\getY() + self.height
Rectangle.getWidth = =>
  return self.width
Rectangle.setWidth = (width) =>
  self.width = width
  return
Rectangle.getHeight = =>
  return self.height
Rectangle.setHeight = (height) =>
  self.height = height
  return
Rectangle.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(tostring(self\getPoint()))
  stringBuffer\append(CommonSeps.getInstance().SPACE)
  stringBuffer\append(CommonLabels.getInstance().WIDTH_LABEL)
  stringBuffer\appendint(self\getWidth())
  stringBuffer\append(CommonSeps.getInstance().SPACE)
  stringBuffer\append(CommonLabels.getInstance().HEIGHT_LABEL)
  stringBuffer\appendint(self\getHeight())
  stringBuffer\append(' MaxX: ')
  stringBuffer\appendint(self\getMaxX())
  stringBuffer\append(' MaxY: ')
  stringBuffer\appendint(self\getMaxY())
  return tostring(stringBuffer)
Rectangle.__tostring = (self) ->
  return self\toString()
return Rectangle

