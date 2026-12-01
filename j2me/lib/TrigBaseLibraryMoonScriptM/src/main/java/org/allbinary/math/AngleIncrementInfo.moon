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
AngleIncrementInfo = {}
package.loaded['org.allbinary.math.AngleIncrementInfo'] = AngleIncrementInfo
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
JsType = java_lazy('jsinterop.annotations.JsType')
SmallIntegerSingletonFactory = java_lazy('org.allbinary.logic.math.SmallIntegerSingletonFactory')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
JsProperty = java_lazy('jsinterop.annotations.JsProperty')
JsMethod = java_lazy('jsinterop.annotations.JsMethod')
JsConstructor = java_lazy('jsinterop.annotations.JsConstructor')
AngleFactory = java_lazy('org.allbinary.math.AngleFactory')
FrameUtil = java_lazy('org.allbinary.math.FrameUtil')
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
AngleIncrementInfo.__index = AngleIncrementInfo
AngleIncrementInfo.className = 'AngleIncrementInfo'
AngleIncrementInfo.javaClassName = 'org.allbinary.math.AngleIncrementInfo'
AngleIncrementInfo._init_fields = =>
  if self.angleIncrement == nil
    self.angleIncrement = 0
  if self.DOWN_FRAME == nil
    self.DOWN_FRAME = nil
  if self.UP_FRAME == nil
    self.UP_FRAME = nil
  if self.LEFT_FRAME == nil
    self.LEFT_FRAME = nil
  if self.RIGHT_FRAME == nil
    self.RIGHT_FRAME = nil
  self.frameUtil = FrameUtil.getInstance()
  return
AngleIncrementInfo._jinit = (self, angleIncrement) ->
  AngleIncrementInfo._init_fields(self)
  self.angleIncrement = angleIncrement
  angleFactory = AngleFactory.getInstance()
  smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
  self.DOWN_FRAME = smallIntegerSingletonFactory\getAt(angleFactory.DOWN\getValue() / self.angleIncrement)
  self.UP_FRAME = smallIntegerSingletonFactory\getAt(java_int(angleFactory.UP\getValue()))
  self.LEFT_FRAME = smallIntegerSingletonFactory\getAt(angleFactory.LEFT\getValue() / self.angleIncrement)
  self.RIGHT_FRAME = smallIntegerSingletonFactory\getAt(angleFactory.RIGHT\getValue() / self.angleIncrement)
  return self
AngleIncrementInfo.new = (...) ->
  self = setmetatable({}, AngleIncrementInfo)
  AngleIncrementInfo._jinit(self, ...)
  return self
AngleIncrementInfo.getFrameAngle = (frame) =>
  return self.frameUtil\getFrameAngle(frame, self.angleIncrement)
AngleIncrementInfo.getAngleIncrement = =>
  return self.angleIncrement
AngleIncrementInfo.toString = =>
  return tostring(StringMaker.new()\append(AngleIncrementInfo.INCREMENT)\appendshort(self.angleIncrement))
AngleIncrementInfo.__tostring = (self) ->
  return self\toString()
AngleIncrementInfo.getClosestGeneralDirection = (angle) =>
  closestDirection = SmallIntegerSingletonFactory.getInstance()\getAt(360)
  if require('allbinary_java').number_value(self.UP_FRAME, 'intValue') - angle < require('allbinary_java').number_value(closestDirection, 'intValue') - angle
    closestDirection = self.UP_FRAME
  if require('allbinary_java').number_value(self.DOWN_FRAME, 'intValue') - angle < require('allbinary_java').number_value(closestDirection, 'intValue') - angle
    closestDirection = self.DOWN_FRAME
  if require('allbinary_java').number_value(self.LEFT_FRAME, 'intValue') - angle < require('allbinary_java').number_value(closestDirection, 'intValue') - angle
    closestDirection = self.LEFT_FRAME
  if require('allbinary_java').number_value(self.RIGHT_FRAME, 'intValue') - angle < require('allbinary_java').number_value(closestDirection, 'intValue') - angle
    closestDirection = self.RIGHT_FRAME
  return require('allbinary_java').number_value(closestDirection, 'intValue')
AngleIncrementInfo.INCREMENT = 'Inc: '
return AngleIncrementInfo

