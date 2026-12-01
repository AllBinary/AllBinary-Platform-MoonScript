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
DirectionUtil = {}
package.loaded['org.allbinary.direction.DirectionUtil'] = DirectionUtil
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
Angle = java_lazy('org.allbinary.math.Angle')
AngleFactory = java_lazy('org.allbinary.math.AngleFactory')
Direction = java_lazy('org.allbinary.direction.Direction')
DirectionFactory = java_lazy('org.allbinary.direction.DirectionFactory')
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
DirectionUtil.__index = DirectionUtil
DirectionUtil.className = 'DirectionUtil'
DirectionUtil.javaClassName = 'org.allbinary.direction.DirectionUtil'
DirectionUtil._init_fields = =>
  self.directionArray = java_new_array(nil, 10)
  self.directionArray2 = java_new_array(nil, 10)
  return
DirectionUtil.getInstance = ->
  return DirectionUtil.instance_f
DirectionUtil._jinit = (self) ->
  DirectionUtil._init_fields(self)
  angleFactory = AngleFactory.getInstance()
  directionFactory = DirectionFactory.getInstance()
  self.directionArray[directionFactory.LEFT\getValue() + 1] = angleFactory.LEFT
  self.directionArray[directionFactory.RIGHT\getValue() + 1] = angleFactory.RIGHT
  self.directionArray[directionFactory.UP\getValue() + 1] = angleFactory.UP
  self.directionArray[directionFactory.DOWN\getValue() + 1] = angleFactory.DOWN
  self.directionArray2[directionFactory.LEFT\getValue() + 1] = angleFactory.LEFT
  self.directionArray2[directionFactory.RIGHT\getValue() + 1] = angleFactory.RIGHT
  self.directionArray2[directionFactory.UP\getValue() + 1] = angleFactory.UP
  self.directionArray2[directionFactory.DOWN\getValue() + 1] = angleFactory.DOWN
  return self
DirectionUtil.new = (...) ->
  self = setmetatable({}, DirectionUtil)
  DirectionUtil._jinit(self, ...)
  return self
DirectionUtil.getAngle = (direction) =>
  return self.directionArray2[direction\getValue() + 1]
DirectionUtil.getFrameAngle = (direction) =>
  return self.directionArray[direction\getValue() + 1]
DirectionUtil.instance_f = DirectionUtil.new()
return DirectionUtil

