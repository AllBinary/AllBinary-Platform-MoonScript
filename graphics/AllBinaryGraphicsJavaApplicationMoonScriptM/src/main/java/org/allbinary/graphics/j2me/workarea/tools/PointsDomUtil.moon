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
PointsDomUtil = {}
package.loaded['org.allbinary.graphics.j2me.workarea.tools.PointsDomUtil'] = PointsDomUtil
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
WorkAreaJPanel = java_lazy('org.allbinary.graphics.j2me.workarea.WorkAreaJPanel')
CanvasDom = java_lazy('org.allbinary.graphics.j2me.workarea.canvas.CanvasDom')
PositionStrings = java_lazy('org.allbinary.math.PositionStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
Node = java_lazy('org.w3c.dom.Node')
Document = java_lazy('org.w3c.dom.Document')
PointsUtil = java_lazy('org.allbinary.graphics.j2me.workarea.tools.PointsUtil')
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
PointsDomUtil.__index = PointsDomUtil
PointsDomUtil.className = 'PointsDomUtil'
PointsDomUtil.javaClassName = 'org.allbinary.graphics.j2me.workarea.tools.PointsDomUtil'
PointsDomUtil._init_fields = =>
  self.LINES = 'lines'
  self.POINTONE = 'pointOne'
  self.POINTTWO = 'pointTwo'
  self.ROTATEDPOINTONE = 'rotatedPointOne'
  self.ROTATEDPOINTTWO = 'rotatedPointTwo'
  self.LINE = 'line'
  return
PointsDomUtil._jinit = (self) ->
  PointsDomUtil._init_fields(self)
  return self
PointsDomUtil.new = ->
  return PointsDomUtil._jinit(setmetatable({}, PointsDomUtil))
PointsDomUtil.getInstance = ->
  return PointsDomUtil.instance_f
PointsDomUtil.toDom = (canvasDom, pointVector) =>
  tempPointVector = PointsUtil.getInstance()\doTransforms(pointVector, canvasDom\getAngle(), PointFactory.getInstance()\createXY(canvasDom\getDimension()\getWidth(), canvasDom\getDimension()\getHeight()))
  document = WorkAreaJPanel.getDocument()
  linesNode = document\createElement(self.LINES)
  size2 = tempPointVector\size()
  size = pointVector\size()
  firstPoint = nil
  rotatedFirstPoint = nil
  index = 0
  if index < size and index < size2
    rotatedFirstPoint = tempPointVector\get(index)
    firstPoint = pointVector\get(index)
    index = index + 1
  while index < size and index < size2
    lineNode = document\createElement(self.LINE)
    rotatedSecondPoint = tempPointVector\get(index)
    secondPoint = pointVector\get(index)
    pointOneNode = self\getPointNode(firstPoint, self.POINTONE)
    pointTwoNode = self\getPointNode(secondPoint, self.POINTTWO)
    rotatedPointOneNode = self\getPointNode(rotatedFirstPoint, self.ROTATEDPOINTONE)
    rotatedPointTwoNode = self\getPointNode(rotatedSecondPoint, self.ROTATEDPOINTTWO)
    lineNode\appendChild(pointOneNode)
    lineNode\appendChild(pointTwoNode)
    lineNode\appendChild(rotatedPointOneNode)
    lineNode\appendChild(rotatedPointTwoNode)
    firstPoint = secondPoint
    rotatedFirstPoint = rotatedSecondPoint
    linesNode\appendChild(lineNode)
    index = index + 1
  return linesNode
PointsDomUtil.getPointNode = (point, pointName) =>
  document = WorkAreaJPanel.getDocument()
  pointNode = document\createElement(pointName)
  xNode = document\createElement(PositionStrings.getInstance().X)
  xTextNode = document\createTextNode(tostring(point\getX()))
  xNode\appendChild(xTextNode)
  yNode = document\createElement(PositionStrings.getInstance().Y)
  yTextNode = document\createTextNode(tostring(point\getY()))
  yNode\appendChild(yTextNode)
  pointNode\appendChild(xNode)
  pointNode\appendChild(yNode)
  return pointNode
PointsDomUtil.instance_f = PointsDomUtil.new()
return PointsDomUtil

