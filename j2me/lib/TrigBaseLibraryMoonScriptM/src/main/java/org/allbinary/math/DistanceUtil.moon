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
DistanceUtil = {}
package.loaded['org.allbinary.math.DistanceUtil'] = DistanceUtil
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
MathUtil = java_lazy('org.allbinary.logic.math.MathUtil')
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
DistanceUtil.__index = DistanceUtil
DistanceUtil.className = 'DistanceUtil'
DistanceUtil.javaClassName = 'org.allbinary.math.DistanceUtil'
DistanceUtil._init_fields = =>
  self.mathUtil = MathUtil.getInstance()
  return
DistanceUtil._jinit = (self) ->
  DistanceUtil._init_fields(self)
  return self
DistanceUtil.new = ->
  return DistanceUtil._jinit(setmetatable({}, DistanceUtil))
DistanceUtil.getInstance = ->
  return DistanceUtil.instance_f
DistanceUtil.getDistance = (x1, y1, x2, y2) =>
  dx = x1 - x2
  dy = y1 - y2
  return java_int(self.mathUtil\sqrt((dx * dx) + (dy * dy)))
DistanceUtil.instance_f = DistanceUtil.new()
return DistanceUtil

