-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2025 AllBinary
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
-- package org.allbinary.input.motion.button
TouchScreenTypesFactory = {}
package.loaded['org.allbinary.input.motion.button.TouchScreenTypesFactory'] = TouchScreenTypesFactory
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
TouchScreenType = java_lazy('org.allbinary.input.motion.button.TouchScreenType')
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
TouchScreenTypesFactory.__index = TouchScreenTypesFactory
TouchScreenTypesFactory.className = 'TouchScreenTypesFactory'
TouchScreenTypesFactory.javaClassName = 'org.allbinary.input.motion.button.TouchScreenTypesFactory'
TouchScreenTypesFactory._init_fields = =>
  self.FINGER = TouchScreenType.new('Finger')
  self.NOTOUCH = TouchScreenType.new('No Touch')
  self.STYLUS = TouchScreenType.new('Stylus')
  self.UNDEFINED = TouchScreenType.new('Undefined')
  return
TouchScreenTypesFactory._jinit = (self) ->
  TouchScreenTypesFactory._init_fields(self)
  return self
TouchScreenTypesFactory.new = ->
  return TouchScreenTypesFactory._jinit(setmetatable({}, TouchScreenTypesFactory))
TouchScreenTypesFactory.getInstance = ->
  return TouchScreenTypesFactory.instance_f
TouchScreenTypesFactory.instance_f = TouchScreenTypesFactory.new()
return TouchScreenTypesFactory

