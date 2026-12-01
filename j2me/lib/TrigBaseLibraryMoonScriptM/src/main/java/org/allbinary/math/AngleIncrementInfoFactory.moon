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
AngleIncrementInfoFactory = {}
package.loaded['org.allbinary.math.AngleIncrementInfoFactory'] = AngleIncrementInfoFactory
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
AngleFactory = java_lazy('org.allbinary.math.AngleFactory')
AngleIncrementInfo = java_lazy('org.allbinary.math.AngleIncrementInfo')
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
AngleIncrementInfoFactory.__index = AngleIncrementInfoFactory
AngleIncrementInfoFactory.className = 'AngleIncrementInfoFactory'
AngleIncrementInfoFactory.javaClassName = 'org.allbinary.math.AngleIncrementInfoFactory'
AngleIncrementInfoFactory._init_fields = =>
  self.angleIncrementInfo = java_new_array(nil, java_int(AngleFactory.getInstance().TOTAL_ANGLE))
  return
AngleIncrementInfoFactory._jinit = (self) ->
  AngleIncrementInfoFactory._init_fields(self)
  return self
AngleIncrementInfoFactory.new = ->
  return AngleIncrementInfoFactory._jinit(setmetatable({}, AngleIncrementInfoFactory))
AngleIncrementInfoFactory.getInstance = ->
  return AngleIncrementInfoFactory.instance_f
AngleIncrementInfoFactory.getAt = (angleIncrement) =>
  halfAngleIncrement = (((angleIncrement) // (1 << (1))))
  angleIncrementInfo = nil
  angleIncrementInfoCanBeNull = self.angleIncrementInfo[halfAngleIncrement + 1]
  if rawequal(angleIncrementInfoCanBeNull, nil)
    angleIncrementInfo = AngleIncrementInfo.new(angleIncrement)
    self.angleIncrementInfo[halfAngleIncrement + 1] = angleIncrementInfo
    return angleIncrementInfo
  else
    angleIncrementInfo = angleIncrementInfoCanBeNull
  return angleIncrementInfo
AngleIncrementInfoFactory.instance_f = AngleIncrementInfoFactory.new()
return AngleIncrementInfoFactory

