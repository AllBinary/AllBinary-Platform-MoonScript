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
-- package org.allbinary.game.physics.acceleration
BasicAccelerationProperties = {}
package.loaded['org.allbinary.game.physics.acceleration.BasicAccelerationProperties'] = BasicAccelerationProperties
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
BasicAccelerationProperties.__index = BasicAccelerationProperties
BasicAccelerationProperties.className = 'BasicAccelerationProperties'
BasicAccelerationProperties.javaClassName = 'org.allbinary.game.physics.acceleration.BasicAccelerationProperties'
BasicAccelerationProperties._init_fields = =>
  if self.forward_f == nil
    self.forward_f = 0
  if self.reverse == nil
    self.reverse = 0
  return
BasicAccelerationProperties._jinit = (self, forward, reverse) ->
  BasicAccelerationProperties._init_fields(self)
  self\setForward(forward)
  self\setReverse(reverse)
  return self
BasicAccelerationProperties.new = (...) ->
  self = setmetatable({}, BasicAccelerationProperties)
  BasicAccelerationProperties._jinit(self, ...)
  return self
BasicAccelerationProperties.setReverse = (reverse) =>
  self.reverse = reverse
  return
BasicAccelerationProperties.getReverse = =>
  return self.reverse
BasicAccelerationProperties.setForward = (forward) =>
  self.forward_f = forward
  return
BasicAccelerationProperties.getForward = =>
  return self.forward_f
return BasicAccelerationProperties

