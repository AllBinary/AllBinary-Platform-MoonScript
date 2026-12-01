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
-- package org.allbinary.graphics
RelativeRelationship = {}
package.loaded['org.allbinary.graphics.RelativeRelationship'] = RelativeRelationship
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
BasicArrayListUtil = java_lazy('org.allbinary.util.BasicArrayListUtil')
GPoint = java_lazy('org.allbinary.graphics.GPoint')
PointFactory = java_lazy('org.allbinary.graphics.PointFactory')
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
RelativeRelationship.__index = RelativeRelationship
RelativeRelationship.className = 'RelativeRelationship'
RelativeRelationship.javaClassName = 'org.allbinary.graphics.RelativeRelationship'
RelativeRelationship._init_fields = =>
  if self.typesAllowedList == nil
    self.typesAllowedList = nil
  if self.x == nil
    self.x = 0
  if self.y == nil
    self.y = 0
  if self.z == nil
    self.z = 0
  return
RelativeRelationship._jinit = (self, point, typesAllowedList) ->
  RelativeRelationship._init_fields(self)
  self.x = point\getX()
  self.y = point\getY()
  self.z = point\getZ()
  self.typesAllowedList = typesAllowedList
  return self
RelativeRelationship.new = (...) ->
  self = setmetatable({}, RelativeRelationship)
  RelativeRelationship._jinit(self, ...)
  return self
RelativeRelationship.getX = =>
  return self.x
RelativeRelationship.getY = =>
  return self.y
RelativeRelationship.getZ = =>
  return self.z
RelativeRelationship.getTypesAllowedList = =>
  return self.typesAllowedList
RelativeRelationship.setTypesAllowedList = (typesAllowedList) =>
  self.typesAllowedList = typesAllowedList
  return
RelativeRelationship.NULL_RELATIVE_RELATIONSHIP = RelativeRelationship.new(PointFactory.getInstance().ZERO_ZERO, BasicArrayListUtil.getInstance()\getImmutableInstance())
return RelativeRelationship

