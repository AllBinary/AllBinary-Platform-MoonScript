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
AngleFactory = {}
package.loaded['org.allbinary.math.AngleFactory'] = AngleFactory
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonPhoneStrings = java_lazy('org.allbinary.string.CommonPhoneStrings')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
JsMethod = java_lazy('jsinterop.annotations.JsMethod')
JsConstructor = java_lazy('jsinterop.annotations.JsConstructor')
JsProperty = java_lazy('jsinterop.annotations.JsProperty')
Angle = java_lazy('org.allbinary.math.Angle')
FrameUtil = java_lazy('org.allbinary.math.FrameUtil')
NamedAngle = java_lazy('org.allbinary.math.NamedAngle')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
AngleFactory.__index = AngleFactory
AngleFactory.className = 'AngleFactory'
AngleFactory.javaClassName = 'org.allbinary.math.AngleFactory'
AngleFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.TOTAL_ANGLE = 360
  self.QUARTER_TOTAL_ANGLE = 90
  self.angleArray = java_new_array(nil, self.TOTAL_ANGLE)
  self.NEGATIVE_ONE = -1
  self.NOT_ANGLE = NamedAngle.new(self.NEGATIVE_ONE, CommonStrings.getInstance().EMPTY)
  if self.DOWN == nil
    self.DOWN = nil
  if self.UP == nil
    self.UP = nil
  if self.LEFT == nil
    self.LEFT = nil
  if self.RIGHT == nil
    self.RIGHT = nil
  self.frameUtil = FrameUtil.getInstance()
  return
AngleFactory.getInstance = ->
  return AngleFactory.instance_f
AngleFactory._jinit = (self) ->
  AngleFactory._init_fields(self)
  commonPhoneStrings = CommonPhoneStrings.getInstance()
  total = (self.angleArray.n or (#self.angleArray))
  self.UP = NamedAngle.new(0, commonPhoneStrings.UP)
  self.angleArray[1] = self.UP
  for index = 1, 90 - 1
    self.angleArray[index + 1] = Angle.new(index)
  self.RIGHT = NamedAngle.new(90, commonPhoneStrings.RIGHT)
  self.angleArray[91] = self.RIGHT
  for index = 91, 180 - 1
    self.angleArray[index + 1] = Angle.new(index)
  self.DOWN = NamedAngle.new(180, commonPhoneStrings.DOWN)
  self.angleArray[181] = self.DOWN
  for index = 181, 270 - 1
    self.angleArray[index + 1] = Angle.new(index)
  self.LEFT = NamedAngle.new(270, commonPhoneStrings.LEFT)
  self.angleArray[271] = self.LEFT
  for index = 271, total - 1
    self.angleArray[index + 1] = Angle.new(index)
  return self
AngleFactory.new = (...) ->
  self = setmetatable({}, AngleFactory)
  AngleFactory._jinit(self, ...)
  return self
AngleFactory.getAt = (index) =>
  adjustedIndex = java_int(self.frameUtil\adjustAngleToFrameAngle(index))
  return self.angleArray[adjustedIndex + 1]
AngleFactory.getClosestDirection = (angle) =>
  if (angle >= 315 and angle < 360) or (angle >= 0 and angle < 45)
    return self.UP
  elseif angle >= 45 and angle < 135
    return self.RIGHT
  elseif angle >= 135 and angle < 225
    return self.DOWN
  elseif angle >= 225 and angle < 315
    return self.LEFT
  error(require('java.lang.RuntimeException').new(), 0)
  return
AngleFactory.getGeneralDirection = =>
  return self.NOT_ANGLE
AngleFactory.main = (args) ->
  stringMaker = StringMaker.new()
  angleFactory = AngleFactory.getInstance()
  for index = 0, 360 - 1
    stringMaker\appendint(index)\append(CommonSeps.getInstance().FORWARD_SLASH)\appendshort(java_int(angleFactory\getClosestDirection(index)\getValue()))\append(CommonSeps.getInstance().NEW_LINE)
  LogUtil.getInstance()\putF(tostring(stringMaker), 'main', 'main')
  return
AngleFactory.instance_f = AngleFactory.new()
return AngleFactory

