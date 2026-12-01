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
-- package org.allbinary.game.ai.path
BasicDirectionAIHelper = {}
package.loaded['org.allbinary.game.ai.path.BasicDirectionAIHelper'] = BasicDirectionAIHelper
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
Canvas = java_lazy('javax.microedition.lcdui.Canvas')
Direction = java_lazy('org.allbinary.direction.Direction')
DirectionFactory = java_lazy('org.allbinary.direction.DirectionFactory')
AngleIncrementInfo = java_lazy('org.allbinary.math.AngleIncrementInfo')
AngleInfo = java_lazy('org.allbinary.math.AngleInfo')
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
BasicDirectionAIHelper.__index = BasicDirectionAIHelper
BasicDirectionAIHelper.className = 'BasicDirectionAIHelper'
BasicDirectionAIHelper.javaClassName = 'org.allbinary.game.ai.path.BasicDirectionAIHelper'
BasicDirectionAIHelper._init_fields = =>
  if self.name_f == nil
    self.name_f = nil
  if self.angleInfo == nil
    self.angleInfo = nil
  return
BasicDirectionAIHelper._jinit = (self, name, angleInfo) ->
  BasicDirectionAIHelper._init_fields(self)
  self.name_f = name
  self.angleInfo = angleInfo
  return self
BasicDirectionAIHelper.new = (...) ->
  self = setmetatable({}, BasicDirectionAIHelper)
  BasicDirectionAIHelper._jinit(self, ...)
  return self
BasicDirectionAIHelper.turnAI = (frame) =>
  keyDirection = -1
  directionAngle = self.angleInfo\getAngleIncrementInfo()\getFrameAngle(frame)
  angle = self.angleInfo\getAngle()
  degrees = math.abs(directionAngle - angle)
  if degrees < 180
    if angle > directionAngle
      keyDirection = Canvas.LEFT
    elseif angle < directionAngle
      keyDirection = Canvas.RIGHT
  else
    if angle > directionAngle
      keyDirection = Canvas.RIGHT
    elseif angle < directionAngle
      keyDirection = Canvas.LEFT
  return keyDirection
BasicDirectionAIHelper.getAIKeyPressed = (frame) =>
  angle = java_int(self.angleInfo\getAngleIncrementInfo()\getFrameAngle(require('allbinary_java').number_value(frame, 'intValue')))
  if not rawequal(self.angleInfo\getAngle(), angle)
    return self\turnAI(require('allbinary_java').number_value(frame, 'intValue'))
  else
    return Canvas.UP
  return
BasicDirectionAIHelper.getAIKeyPressedFromDirection = (geographicMapDirectionData) =>
  keyDirection = -1
  angleIncrementInfo = self.angleInfo\getAngleIncrementInfo()
  directionFactory = DirectionFactory.getInstance()
  if rawequal(geographicMapDirectionData, directionFactory.DOWN)
    keyDirection = self\getAIKeyPressed(angleIncrementInfo.DOWN_FRAME)
  elseif rawequal(geographicMapDirectionData, directionFactory.UP)
    keyDirection = self\getAIKeyPressed(angleIncrementInfo.UP_FRAME)
  elseif rawequal(geographicMapDirectionData, directionFactory.LEFT)
    keyDirection = self\getAIKeyPressed(angleIncrementInfo.LEFT_FRAME)
  elseif rawequal(geographicMapDirectionData, directionFactory.RIGHT)
    keyDirection = self\getAIKeyPressed(angleIncrementInfo.RIGHT_FRAME)
  return keyDirection
BasicDirectionAIHelper.getAngleInfoP = =>
  return self.angleInfo
BasicDirectionAIHelper.getName = =>
  return self.name_f
return BasicDirectionAIHelper

