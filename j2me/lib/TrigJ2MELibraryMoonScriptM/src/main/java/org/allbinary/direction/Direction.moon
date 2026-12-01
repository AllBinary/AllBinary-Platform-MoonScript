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
-- package org.allbinary.direction
Direction = {}
package.loaded['org.allbinary.direction.Direction'] = Direction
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
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
Direction.__index = Direction
Direction.className = 'Direction'
Direction.javaClassName = 'org.allbinary.direction.Direction'
Direction._init_fields = =>
  if self.name_f == nil
    self.name_f = nil
  if self.otherName == nil
    self.otherName = nil
  if self.value == nil
    self.value = 0
  if self.frameFactor == nil
    self.frameFactor = 0
  return
Direction._jinit = (self, name, otherName, value, frameFactor) ->
  Direction._init_fields(self)
  self.name_f = name
  self.otherName = otherName
  self.value = value
  self.frameFactor = frameFactor
  Direction.directionArray[value + 1] = self
  return self
Direction.new = (...) ->
  self = setmetatable({}, Direction)
  Direction._jinit(self, ...)
  return self
Direction.getInstance = (direction) ->
  return Direction.directionArray[direction + 1]
Direction.getValue = =>
  return self.value
Direction.getFrameFactor = =>
  return self.frameFactor
Direction.getOtherName = =>
  return self.otherName
Direction.getName = =>
  return self.name_f
Direction.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append('Direction: ')
  stringBuffer\append(self\getName())
  stringBuffer\append(' Or: ')
  stringBuffer\append(self\getOtherName())
  stringBuffer\append(' Value: ')
  stringBuffer\appendint(self.value)
  return tostring(stringBuffer)
Direction.__tostring = (self) ->
  return self\toString()
Direction.directionArray = java_new_array(nil, 13)
return Direction

