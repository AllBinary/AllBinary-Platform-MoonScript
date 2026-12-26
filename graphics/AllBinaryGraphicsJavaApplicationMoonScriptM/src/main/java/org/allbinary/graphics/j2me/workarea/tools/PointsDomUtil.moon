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
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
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
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
PointsDomUtil.__index = PointsDomUtil
PointsDomUtil.className = 'PointsDomUtil'
PointsDomUtil.javaClassName = 'org.allbinary.graphics.j2me.workarea.tools.PointsDomUtil'
PointsDomUtil._init_fields = =>
  self.LINES = 'lines'
  self.POINTONE = 'pointOne'
  self.POINTTWO = 'pointTwo'
  self.ROTATEDPOINTONE_pPointsDomUtil = 'rotatedPointOne'
  self.ROTATEDPOINTTWO_pPointsDomUtil = 'rotatedPointTwo'
  self.LINE_pPointsDomUtil = 'line'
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
    index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  while index < size and index < size2
    lineNode = document\createElement(self.LINE_pPointsDomUtil)
    rotatedSecondPoint = tempPointVector\get(index)
    secondPoint = pointVector\get(index)
    pointOneNode = self\getPointNode(firstPoint, self.POINTONE)
    pointTwoNode = self\getPointNode(secondPoint, self.POINTTWO)
    rotatedPointOneNode = self\getPointNode(rotatedFirstPoint, self.ROTATEDPOINTONE_pPointsDomUtil)
    rotatedPointTwoNode = self\getPointNode(rotatedSecondPoint, self.ROTATEDPOINTTWO_pPointsDomUtil)
    lineNode\appendChild(pointOneNode)
    lineNode\appendChild(pointTwoNode)
    lineNode\appendChild(rotatedPointOneNode)
    lineNode\appendChild(rotatedPointTwoNode)
    firstPoint = secondPoint
    rotatedFirstPoint = rotatedSecondPoint
    linesNode\appendChild(lineNode)
    index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return linesNode
PointsDomUtil.getPointNode = (point, pointName) =>
  document = WorkAreaJPanel.getDocument()
  pointNode = document\createElement(pointName)
  xNode = document\createElement(PositionStrings.getInstance().X)
  xTextNode = document\createTextNode(require('java.lang.Integer').toString(point\getX()))
  xNode\appendChild(xTextNode)
  yNode = document\createElement(PositionStrings.getInstance().Y)
  yTextNode = document\createTextNode(require('java.lang.Integer').toString(point\getY()))
  yNode\appendChild(yTextNode)
  pointNode\appendChild(xNode)
  pointNode\appendChild(yNode)
  return pointNode
PointsDomUtil.instance_f = PointsDomUtil.new()
return PointsDomUtil

