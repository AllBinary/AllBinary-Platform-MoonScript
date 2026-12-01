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
-- package org.allbinary.graphics.pipeline
BasicGraphicsPipeline = {}
package.loaded['org.allbinary.graphics.pipeline.BasicGraphicsPipeline'] = BasicGraphicsPipeline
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
GPoint = java_lazy('org.allbinary.graphics.GPoint')
PointFactory = java_lazy('org.allbinary.graphics.PointFactory')
Angle = java_lazy('org.allbinary.math.Angle')
NoDecimalTrigTable = java_lazy('org.allbinary.math.NoDecimalTrigTable')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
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
BasicGraphicsPipeline.__index = BasicGraphicsPipeline
BasicGraphicsPipeline.className = 'BasicGraphicsPipeline'
BasicGraphicsPipeline.javaClassName = 'org.allbinary.graphics.pipeline.BasicGraphicsPipeline'
BasicGraphicsPipeline._init_fields = =>
  if self.pointBasicArrayList == nil
    self.pointBasicArrayList = nil
  self.noDecimalTrigTable = NoDecimalTrigTable.getInstance()
  return
BasicGraphicsPipeline._jinit = (self, points) ->
  BasicGraphicsPipeline._init_fields(self)
  self.pointBasicArrayList = points
  return self
BasicGraphicsPipeline.new = (...) ->
  self = setmetatable({}, BasicGraphicsPipeline)
  BasicGraphicsPipeline._jinit(self, ...)
  return self
BasicGraphicsPipeline.setInitMatrix = (points) =>
  self.pointBasicArrayList = points
  return
BasicGraphicsPipeline.createMatrix = =>
  return
BasicGraphicsPipeline.translate = (x, y) =>
  newBasicArrayList = BasicArrayListD.new()
  size = self.pointBasicArrayList\size()
  pointFactory = PointFactory.getInstance()
  secondPoint = nil
  for index = 0, size - 1
    secondPoint = self.pointBasicArrayList.objectArray[index + 1]
    if not rawequal(secondPoint\getX(), 1000)
      newBasicArrayList\add(pointFactory\createXY(secondPoint\getX() + x, secondPoint\getY() + y))
    else
      newBasicArrayList\add(secondPoint)
  self.pointBasicArrayList = newBasicArrayList
  return
BasicGraphicsPipeline.rotateToAngle = (angle) =>
  self\rotate(java_int(angle\getValue()))
  return
BasicGraphicsPipeline.rotate = (angle) =>
  newBasicArrayList = BasicArrayListD.new()
  secondPoint = nil
  y = 0
  secondX = 0
  secondY = 0
  point = nil
  pointFactory = PointFactory.getInstance()
  size = self.pointBasicArrayList\size()
  sin = 0
  cos = 0
  for index = 0, size - 1
    secondPoint = self.pointBasicArrayList.objectArray[index + 1]
    if not rawequal(secondPoint\getX(), 1000)
      sin = self.noDecimalTrigTable\sin(angle)
      cos = self.noDecimalTrigTable\cos(angle)
      y = secondPoint\getY() * sin
      secondX = (secondPoint\getX() * cos) - y
      secondY = (secondPoint\getX() * sin) + (secondPoint\getY() * cos)
      point = pointFactory\createXY(java_idiv(secondX, 10000), java_idiv(secondY, 10000))
      newBasicArrayList\add(point)
    else
      newBasicArrayList\add(secondPoint)
  self.pointBasicArrayList = newBasicArrayList
  return
BasicGraphicsPipeline.mirror = (width) =>
  pointFactory = PointFactory.getInstance()
  halfWidth = (((width) // (1 << (1))))
  newBasicArrayList = BasicArrayListD.new()
  secondPoint = nil
  newX = 0
  point = nil
  size = self.pointBasicArrayList\size()
  for index = 0, size - 1
    secondPoint = self.pointBasicArrayList.objectArray[index + 1]
    if not rawequal(secondPoint\getX(), 1000)
      newX = 0
      if secondPoint\getX() > halfWidth
        newX = halfWidth - (secondPoint\getX() - halfWidth)
      else
        newX = halfWidth + (halfWidth - secondPoint\getX())
      point = pointFactory\createXY(newX, secondPoint\getY())
      newBasicArrayList\add(point)
    else
      newBasicArrayList\add(secondPoint)
  self.pointBasicArrayList = newBasicArrayList
  return
BasicGraphicsPipeline.getMatrix = =>
  return self.pointBasicArrayList
return BasicGraphicsPipeline

