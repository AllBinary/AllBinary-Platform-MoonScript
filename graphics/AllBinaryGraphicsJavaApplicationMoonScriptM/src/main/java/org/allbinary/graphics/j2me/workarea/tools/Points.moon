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
-- package org.allbinary.graphics.j2me.workarea.tools
Points = {}
package.loaded['org.allbinary.graphics.j2me.workarea.tools.Points'] = Points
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
PointsInterface = require('org.allbinary.graphics.j2me.workarea.tools.PointsInterface')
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
Points.__index = Points
Points.className = 'Points'
Points.javaClassName = 'org.allbinary.graphics.j2me.workarea.tools.Points'
Points.java_implements = ' PointsInterface '
Points.java_interfaces = ->
  return {PointsInterface}
Points._init_fields = =>
  if self.pointVector == nil
    self.pointVector = nil
  return
Points._jinit = (self) ->
  Points._init_fields(self)
  self.pointVector = BasicArrayListD.new()
  return self
Points.new = (...) ->
  self = setmetatable({}, Points)
  Points._jinit(self, ...)
  return self
Points.init = =>
  self.pointVector\clear()
  return
Points.getPoints = =>
  return self.pointVector
Points.addPoints = (vector) =>
  self.pointVector\addAll2(vector)
  return
Points.isValid = =>
  if self.pointVector\size() > 1
    return true
  else
    return false
  return
Points.getSize = =>
  return self.pointVector\size()
return Points

