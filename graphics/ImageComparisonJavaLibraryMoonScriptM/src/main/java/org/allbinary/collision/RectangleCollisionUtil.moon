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
-- package org.allbinary.collision
RectangleCollisionUtil = {}
package.loaded['org.allbinary.collision.RectangleCollisionUtil'] = RectangleCollisionUtil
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
Rectangle = java_lazy('java.awt.Rectangle')
GPoint = java_lazy('org.allbinary.graphics.GPoint')
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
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
RectangleCollisionUtil.javaClassName = 'org.allbinary.collision.RectangleCollisionUtil'
RectangleCollisionUtil._jinit = (self) ->
  return self
RectangleCollisionUtil.new = (...) ->
  self = setmetatable({}, RectangleCollisionUtil)
  RectangleCollisionUtil._jinit(self, ...)
  return self
RectangleCollisionUtil.isCollision_j2_1 = (rectangle, point) ->
  if point\getX() > (java_int(rectangle.x) + rectangle\getWidth()) or point\getY() > (java_int(rectangle.y) + rectangle\getHeight()) or point\getX() < rectangle.x or point\getY() < rectangle.y
    return false
  else
    return true
  return
RectangleCollisionUtil.isCollision_j2_2 = (rectangle1, rectangle2) ->
  return RectangleCollisionUtil.isCollision(rectangle1.x, rectangle1.y, rectangle1.x + rectangle1.width, rectangle1.y + rectangle1.height, rectangle2.x, rectangle2.y, rectangle2.x + rectangle2.width, rectangle2.y + rectangle2.height)
RectangleCollisionUtil.isCollision_j8 = (rectX1, rectY1, rectX2, rectY2, rect2X1, rect2Y1, rect2X2, rect2Y2) ->
  if rect2X1 >= rectX2 or rect2Y1 >= rectY2 or rect2X2 <= rectX1 or rect2Y2 <= rectY1
    return false
  else
    return true
  return
RectangleCollisionUtil.isCollision = (...) ->
  count = select('#', ...)
  if count == 2
    return RectangleCollisionUtil.isCollision_j2(...)
  if count == 8
    return RectangleCollisionUtil.isCollision_j8(...)
  error('No method isCollision takes ' .. count .. ' arguments')
  return
RectangleCollisionUtil.isCollision__jdispatcher = RectangleCollisionUtil.isCollision
RectangleCollisionUtil.isCollision_j2 = (...) ->
  java_a1, java_a2 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'Rectangle')) and (java_a2 == nil or java_is(java_a2, 'GPoint'))
    return RectangleCollisionUtil.isCollision_j2_1(...)
  return RectangleCollisionUtil.isCollision_j2_2(...)
return RectangleCollisionUtil

