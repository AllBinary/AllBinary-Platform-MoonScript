-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2022 AllBinary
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
-- package org.allbinary.media
ScaleProperties = {}
package.loaded['org.allbinary.media.ScaleProperties'] = ScaleProperties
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
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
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
ScaleProperties.__index = ScaleProperties
ScaleProperties.className = 'ScaleProperties'
ScaleProperties.javaClassName = 'org.allbinary.media.ScaleProperties'
ScaleProperties._init_fields = =>
  if self.scaleX == nil
    self.scaleX = 0.0
  if self.scaleY == nil
    self.scaleY = 0.0
  if self.scaleWidth == nil
    self.scaleWidth = 0
  if self.scaleHeight == nil
    self.scaleHeight = 0
  if self.shouldScale == nil
    self.shouldScale = false
  return
ScaleProperties._jinit = (self) ->
  ScaleProperties._init_fields(self)
  return self
ScaleProperties.new = ->
  return ScaleProperties._jinit(setmetatable({}, ScaleProperties))
ScaleProperties.toString = =>
  return tostring(StringMaker.new()\append(CommonLabels.getInstance().COLON_SEP)\appendboolean(self.shouldScale)\append('scaleX: ')\appendfloat(self.scaleX)\append('scaleY: ')\appendfloat(self.scaleY)\append('scaleWidth: ')\appendint(self.scaleWidth)\append('scaleHeight: ')\appendint(self.scaleHeight))
ScaleProperties.__tostring = (self) ->
  return self\toString()
ScaleProperties.instance_f = ScaleProperties.new()
return ScaleProperties

