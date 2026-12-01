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
-- package org.allbinary.graphics.paint
LocationPaintable = {}
package.loaded['org.allbinary.graphics.paint.LocationPaintable'] = LocationPaintable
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
LocationPaintableInterface = require('org.allbinary.graphics.paint.LocationPaintableInterface')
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
LocationPaintable.__index = LocationPaintable
LocationPaintable.className = 'LocationPaintable'
LocationPaintable.javaClassName = 'org.allbinary.graphics.paint.LocationPaintable'
LocationPaintable.java_implements = ' LocationPaintableInterface '
LocationPaintable.java_interfaces = ->
  return {LocationPaintableInterface}
LocationPaintable._jinit = (self) ->
  return self
LocationPaintable.new = ->
  return LocationPaintable._jinit(setmetatable({}, LocationPaintable))
LocationPaintable.getInstance = ->
  return LocationPaintable.instance_f
LocationPaintable.paintXY = (graphics, x, y) =>
  return
LocationPaintable.instance_f = LocationPaintable.new()
return LocationPaintable

