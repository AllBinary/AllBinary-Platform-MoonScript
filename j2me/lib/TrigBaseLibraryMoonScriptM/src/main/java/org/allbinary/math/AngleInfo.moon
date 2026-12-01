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
AngleInfo = {}
package.loaded['org.allbinary.math.AngleInfo'] = AngleInfo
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
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
JsMethod = java_lazy('jsinterop.annotations.JsMethod')
JsConstructor = java_lazy('jsinterop.annotations.JsConstructor')
AngleIncrementInfo = java_lazy('org.allbinary.math.AngleIncrementInfo')
AngleIncrementInfoFactory = java_lazy('org.allbinary.math.AngleIncrementInfoFactory')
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
AngleInfo.__index = AngleInfo
AngleInfo.className = 'AngleInfo'
AngleInfo.javaClassName = 'org.allbinary.math.AngleInfo'
AngleInfo._init_fields = =>
  if self.angleIncrementInfo == nil
    self.angleIncrementInfo = nil
  self.angle = 0
  self.frameUtil = FrameUtil.getInstance()
  return
AngleInfo.getInstance = (angleIncrement) ->
  return AngleInfo.new(AngleIncrementInfoFactory.getInstance()\getAt(angleIncrement))
AngleInfo._jinit = (self, angleIncrementInfo) ->
  AngleInfo._init_fields(self)
  self.angleIncrementInfo = angleIncrementInfo
  return self
AngleInfo.new = (...) ->
  self = setmetatable({}, AngleInfo)
  AngleInfo._jinit(self, ...)
  return self
AngleInfo.adjustAngle = (frame) =>
  newAngle = self.angleIncrementInfo\getAngleIncrement() * frame - 90
  self\setAngle(java_int(self.frameUtil\adjustAngleToFrameAngle(newAngle)))
  return
AngleInfo.getAngle = =>
  return self.angle
AngleInfo.setAngle = (angle) =>
  self.angle = angle
  return
AngleInfo.getAngleIncrementInfo = =>
  return self.angleIncrementInfo
AngleInfo.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(AngleInfo.ANGLE)
  stringBuffer\appendshort(self.angle)
  stringBuffer\append(CommonSeps.getInstance().SPACE)
  stringBuffer\append(StringUtil.getInstance()\toString(self\getAngleIncrementInfo()))
  return tostring(stringBuffer)
AngleInfo.__tostring = (self) ->
  return self\toString()
AngleInfo.ANGLE = 'Angle: '
return AngleInfo

