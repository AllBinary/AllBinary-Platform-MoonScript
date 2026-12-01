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
RectangleCollisionPointUtil = {}
package.loaded['org.allbinary.math.RectangleCollisionPointUtil'] = RectangleCollisionPointUtil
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
RectangleCollisionUtil = java_lazy('org.allbinary.math.RectangleCollisionUtil')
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
RectangleCollisionPointUtil.__index = RectangleCollisionPointUtil
RectangleCollisionPointUtil.className = 'RectangleCollisionPointUtil'
RectangleCollisionPointUtil.javaClassName = 'org.allbinary.math.RectangleCollisionPointUtil'
RectangleCollisionPointUtil._jinit = (self) ->
  return self
RectangleCollisionPointUtil.new = (...) ->
  self = setmetatable({}, RectangleCollisionPointUtil)
  RectangleCollisionPointUtil._jinit(self, ...)
  return self
RectangleCollisionPointUtil.allPointsInside = (rectX1, rectY1, rectX2, rectY2, list) ->
  rectangleCollisionUtil = RectangleCollisionUtil.getInstance()
  point = nil
  do
    index = list\size()
    jm_fn_3 = ->
      index = index - 1
      return index
    while (jm_fn_3)() >= 0
      point = list.objectArray[index + 1]
      if not (rectangleCollisionUtil\isInside(rectX1, rectY1, rectX2, rectY2, point\getX(), point\getY()))
        return false
  return true
RectangleCollisionPointUtil.allPointsInsideCell = (rectX1, rectY1, rectX2, rectY2, list, xCellSize, yCellSize) ->
  rectangleCollisionUtil = RectangleCollisionUtil.getInstance()
  point = nil
  do
    index = list\size()
    jm_fn_4 = ->
      index = index - 1
      return index
    while (jm_fn_4)() >= 0
      point = list.objectArray[index + 1]
      if not (rectangleCollisionUtil\isInside(rectX1, rectY1, rectX2, rectY2, point\getX() * xCellSize, point\getY() * yCellSize))
        return false
  return true
return RectangleCollisionPointUtil

