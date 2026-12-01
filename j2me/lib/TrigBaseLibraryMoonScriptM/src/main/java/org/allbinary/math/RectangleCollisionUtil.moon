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
-- package org.allbinary.math
RectangleCollisionUtil = {}
package.loaded['org.allbinary.math.RectangleCollisionUtil'] = RectangleCollisionUtil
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
RectangleCollisionUtil.__index = RectangleCollisionUtil
RectangleCollisionUtil.className = 'RectangleCollisionUtil'
RectangleCollisionUtil.javaClassName = 'org.allbinary.math.RectangleCollisionUtil'
RectangleCollisionUtil.getInstance = ->
  return RectangleCollisionUtil.instance_f
RectangleCollisionUtil._jinit = (self) ->
  return self
RectangleCollisionUtil.new = (...) ->
  self = setmetatable({}, RectangleCollisionUtil)
  RectangleCollisionUtil._jinit(self, ...)
  return self
RectangleCollisionUtil.isCollision = (rectX1, rectY1, rectX2, rectY2, rect2X1, rect2Y1, rect2X2, rect2Y2) =>
  if rect2X1 >= rectX2 or rect2Y1 >= rectY2 or rect2X2 <= rectX1 or rect2Y2 <= rectY1
    return false
  else
    return true
  return
RectangleCollisionUtil.isInside = (rectX1, rectY1, rectX2, rectY2, x, y) =>
  if x >= rectX2 or y >= rectY2 or x <= rectX1 or y <= rectY1
    return false
  else
    return true
  return
RectangleCollisionUtil.instance_f = RectangleCollisionUtil.new()
return RectangleCollisionUtil

