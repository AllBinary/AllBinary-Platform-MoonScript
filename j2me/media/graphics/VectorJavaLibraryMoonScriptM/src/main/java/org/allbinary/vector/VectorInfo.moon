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
-- package org.allbinary.vector
VectorInfo = {}
package.loaded['org.allbinary.vector.VectorInfo'] = VectorInfo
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
VectorInfo.__index = VectorInfo
VectorInfo.className = 'VectorInfo'
VectorInfo.javaClassName = 'org.allbinary.vector.VectorInfo'
VectorInfo._init_fields = =>
  if self.width == nil
    self.width = 0
  if self.height == nil
    self.height = 0
  if self.points == nil
    self.points = nil
  if self.totalFrames == nil
    self.totalFrames = 0
  return
VectorInfo._jinit = (self, width, height, points, totalFrames) ->
  VectorInfo._init_fields(self)
  self.width = width
  self.height = height
  self.points = points
  self.totalFrames = totalFrames
  return self
VectorInfo.new = (...) ->
  self = setmetatable({}, VectorInfo)
  VectorInfo._jinit(self, ...)
  return self
VectorInfo.getWidth = =>
  return self.width
VectorInfo.setWidth = (width) =>
  self.width = width
  return
VectorInfo.getHeight = =>
  return self.height
VectorInfo.setHeight = (height) =>
  self.height = height
  return
VectorInfo.getPoints = =>
  return self.points
VectorInfo.setPoints = (points) =>
  self.points = points
  return
VectorInfo.getTotalFrames = =>
  return self.totalFrames
VectorInfo.setTotalFrames = (totalFrames) =>
  self.totalFrames = totalFrames
  return
return VectorInfo

