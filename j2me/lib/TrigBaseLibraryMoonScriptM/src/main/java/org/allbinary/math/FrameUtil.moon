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
FrameUtil = {}
package.loaded['org.allbinary.math.FrameUtil'] = FrameUtil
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
JsMethod = java_lazy('jsinterop.annotations.JsMethod')
JsConstructor = java_lazy('jsinterop.annotations.JsConstructor')
AngleFactory = java_lazy('org.allbinary.math.AngleFactory')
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
FrameUtil.__index = FrameUtil
FrameUtil.className = 'FrameUtil'
FrameUtil.javaClassName = 'org.allbinary.math.FrameUtil'
FrameUtil.getInstance = ->
  return FrameUtil.instance_f
FrameUtil._jinit = (self) ->
  return self
FrameUtil.new = (...) ->
  self = setmetatable({}, FrameUtil)
  FrameUtil._jinit(self, ...)
  return self
FrameUtil.getFrameForAngle = (angle, angleIncrement) =>
  return java_idiv(self\adjustAngleToFrameAngle(angle), angleIncrement)
FrameUtil.getFrameAngle = (frame, angleIncrement) =>
  frameAngle = angleIncrement * frame - 90
  return self\adjustAngleToFrameAngle(frameAngle)
FrameUtil.adjustAngleToFrameAngle = (currentAngle) =>
  angleFactory = AngleFactory.getInstance()
  if currentAngle > 359
    currentAngle = (currentAngle - angleFactory.TOTAL_ANGLE)
    while currentAngle > 359
      currentAngle = (currentAngle - angleFactory.TOTAL_ANGLE)
  if currentAngle < 0
    currentAngle = (currentAngle + angleFactory.TOTAL_ANGLE)
    while currentAngle < 0
      currentAngle = (currentAngle + angleFactory.TOTAL_ANGLE)
  return currentAngle
FrameUtil.instance_f = FrameUtil.new()
return FrameUtil

