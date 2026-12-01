-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2026 AllBinary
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
-- package org.allbinary.animation
ShapeTypeFactory = {}
package.loaded['org.allbinary.animation.ShapeTypeFactory'] = ShapeTypeFactory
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
ShapeType = java_lazy('org.allbinary.animation.ShapeType')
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
ShapeTypeFactory.__index = ShapeTypeFactory
ShapeTypeFactory.className = 'ShapeTypeFactory'
ShapeTypeFactory.javaClassName = 'org.allbinary.animation.ShapeTypeFactory'
ShapeTypeFactory._init_fields = =>
  self.KEY_LINE = 'line'
  self.KEY_CIRCLE = 'circle'
  self.KEY_RECTANGLE = 'rectangle'
  self.KEY_RECT = 'rect'
  if self.LINE == nil
    self.LINE = nil
  if self.CIRCLE == nil
    self.CIRCLE = nil
  if self.RECTANGLE == nil
    self.RECTANGLE = nil
  return
ShapeTypeFactory.getInstance = ->
  return ShapeTypeFactory.instance_f
ShapeTypeFactory._jinit = (self) ->
  ShapeTypeFactory._init_fields(self)
  self.LINE = ShapeType.new(self.KEY_LINE)
  self.CIRCLE = ShapeType.new(self.KEY_CIRCLE)
  self.RECTANGLE = ShapeType.new(self.KEY_RECTANGLE)
  return self
ShapeTypeFactory.new = (...) ->
  self = setmetatable({}, ShapeTypeFactory)
  ShapeTypeFactory._jinit(self, ...)
  return self
ShapeTypeFactory.instance_f = ShapeTypeFactory.new()
return ShapeTypeFactory

