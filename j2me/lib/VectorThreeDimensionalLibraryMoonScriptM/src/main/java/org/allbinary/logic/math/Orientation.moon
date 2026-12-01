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
-- package org.allbinary.logic.math
Orientation = {}
package.loaded['org.allbinary.logic.math.Orientation'] = Orientation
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
BasicDecimal = java_lazy('org.allbinary.logic.math.BasicDecimal')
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
Orientation.__index = Orientation
Orientation.className = 'Orientation'
Orientation.javaClassName = 'org.allbinary.logic.math.Orientation'
Orientation._init_fields = =>
  self.yaw = BasicDecimal.new(0)
  self.pitch = BasicDecimal.new(0)
  self.roll = BasicDecimal.new(0)
  return
Orientation.getInstance = (yaw, pitch, roll) ->
  Orientation.SINGLETON.yaw\setint(yaw)
  Orientation.SINGLETON.pitch\setint(pitch)
  Orientation.SINGLETON.roll\setint(roll)
  return Orientation.SINGLETON
Orientation._jinit = (self, yaw, pitch, roll) ->
  Orientation._init_fields(self)
  self.yaw\setint(yaw)
  self.pitch\setint(pitch)
  self.roll\setint(roll)
  return self
Orientation.new = (...) ->
  self = setmetatable({}, Orientation)
  Orientation._jinit(self, ...)
  return self
Orientation.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append('Y: ')
  stringBuffer\append(tostring(self.yaw))
  stringBuffer\append(' P: ')
  stringBuffer\append(tostring(self.pitch))
  stringBuffer\append(' R: ')
  stringBuffer\append(tostring(self.roll))
  return tostring(stringBuffer)
Orientation.__tostring = (self) ->
  return self\toString()
Orientation.NONE = Orientation.new(0, 0, 0)
Orientation.SINGLETON = Orientation.new(0, 0, 0)
return Orientation

