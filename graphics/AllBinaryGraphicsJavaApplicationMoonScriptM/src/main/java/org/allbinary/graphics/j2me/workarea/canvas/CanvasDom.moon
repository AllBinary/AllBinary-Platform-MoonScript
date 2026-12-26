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
-- package org.allbinary.graphics.j2me.workarea.canvas
CanvasDom = {}
package.loaded['org.allbinary.graphics.j2me.workarea.canvas.CanvasDom'] = CanvasDom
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
HashMap = java_lazy('java.util.HashMap')
VectorCenterGenerator = java_lazy('org.allbinary.animation.vector.VectorCenterGenerator')
DomHelper = java_lazy('org.allbinary.dom.DomHelper')
GPoint = java_lazy('org.allbinary.graphics.GPoint')
GraphicsStrings = java_lazy('org.allbinary.graphics.GraphicsStrings')
PointFactory = java_lazy('org.allbinary.graphics.PointFactory')
WorkAreaJPanel = java_lazy('org.allbinary.graphics.j2me.workarea.WorkAreaJPanel')
GraphicItemFactory = java_lazy('org.allbinary.graphics.j2me.workarea.tools.GraphicItemFactory')
GraphicItemInterface = java_lazy('org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface')
LinesGraphicItem = java_lazy('org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
Node = java_lazy('org.w3c.dom.Node')
Document = java_lazy('org.w3c.dom.Document')
CanvasJPanel = java_lazy('org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel')
Grid = java_lazy('org.allbinary.graphics.j2me.workarea.canvas.Grid')
IntegerDimension = java_lazy('org.allbinary.graphics.j2me.workarea.canvas.IntegerDimension')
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
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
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
CanvasDom.__index = CanvasDom
CanvasDom.className = 'CanvasDom'
CanvasDom.javaClassName = 'org.allbinary.graphics.j2me.workarea.canvas.CanvasDom'
CanvasDom._init_fields = =>
  self.graphicsStrings_pCanvasDom = GraphicsStrings.getInstance()
  if self.graphicItemHashMap_pCanvasDom == nil
    self.graphicItemHashMap_pCanvasDom = nil
  if self.angle_pCanvasDom == nil
    self.angle_pCanvasDom = 0.0
  if self.dimension_pCanvasDom == nil
    self.dimension_pCanvasDom = nil
  if self.grid_pCanvasDom == nil
    self.grid_pCanvasDom = nil
  return
CanvasDom._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 1
    return CanvasDom._new1(self, ...)
  error('No constructor of CanvasDom takes ' .. count .. ' arguments')
  return
CanvasDom.new = (...) ->
  self = setmetatable({}, CanvasDom)
  CanvasDom._jinit(self, ...)
  return self
CanvasDom._new1 = (self, ...) ->
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'Node'))
    return CanvasDom._new1_1(self, ...)
  return CanvasDom._new1_2(self, ...)
CanvasDom._new1_1 = (self, canvasNode) ->
  CanvasDom._init_fields(self)
  self.grid_pCanvasDom = Grid.new()
  self.grid_pCanvasDom.grid = PointFactory.getInstance()\createXY(0, 0)
  self.dimension_pCanvasDom = IntegerDimension.new(0, 0)
  name = canvasNode\getNodeName()
  if rawequal(((name < CanvasDom.FRAME and (-1)) or (name > CanvasDom.FRAME and 1) or 0), 0)
    self.graphicItemHashMap_pCanvasDom = StdUtil.getInstance()\createHashMap()
    angleNode = DomHelper.getInstance()\searchNodeList(CanvasDom.ROTATE, canvasNode\getChildNodes())
    angleTextNode = angleNode\getFirstChild()
    angle = (angleTextNode\getNodeValue() + 0.0)
    self\setAngle(angle)
    sizeNode = DomHelper.getInstance()\searchNodeList(CanvasDom.SIZE, canvasNode\getChildNodes())
    xNode = DomHelper.getInstance()\searchNodeList(CanvasDom.X, sizeNode\getChildNodes())
    xTextNode = xNode\getFirstChild()
    x = require('allbinary_java').number_value(xTextNode\getNodeValue(), 'intValue')
    yNode = DomHelper.getInstance()\searchNodeList(CanvasDom.Y, sizeNode\getChildNodes())
    yTextNode = yNode\getFirstChild()
    y = require('allbinary_java').number_value(yTextNode\getNodeValue(), 'intValue')
    self\setWorkArea(x, y)
    zoomNode = DomHelper.getInstance()\searchNodeList(CanvasDom.ZOOM, canvasNode\getChildNodes())
    zoomTextNode = zoomNode\getFirstChild()
    self.grid_pCanvasDom\setZoom(require('allbinary_java').number_value(zoomTextNode\getNodeValue(), 'intValue'))
    gridNode = DomHelper.getInstance()\searchNodeList(CanvasDom.GRID, canvasNode\getChildNodes())
    gridSizeNode = DomHelper.getInstance()\searchNodeList(CanvasDom.SIZE, gridNode\getChildNodes())
    gridXNode = DomHelper.getInstance()\searchNodeList(CanvasDom.X, gridSizeNode\getChildNodes())
    gridXTextNode = gridXNode\getFirstChild()
    gridX = require('allbinary_java').number_value(gridXTextNode\getNodeValue(), 'intValue')
    gridYNode = DomHelper.getInstance()\searchNodeList(CanvasDom.Y, gridSizeNode\getChildNodes())
    gridYTextNode = gridYNode\getFirstChild()
    gridY = require('allbinary_java').number_value(gridYTextNode\getNodeValue(), 'intValue')
    self\setGrid(gridX, gridY)
    enableNode = DomHelper.getInstance()\searchNodeList(CanvasDom.ENABLED, gridNode\getChildNodes())
    enableTextNode = enableNode\getFirstChild()
    self.grid_pCanvasDom\showGrid(enableTextNode\getNodeValue())
    possibleNode = DomHelper.getInstance()\searchNodeList(CanvasDom.POSSIBLE, gridNode\getChildNodes())
    possibleTextNode = possibleNode\getFirstChild()
    self.grid_pCanvasDom.isGridPossible_f = possibleTextNode\getNodeValue()
    graphicItemNodeList = DomHelper.getInstance()\getChildrenWithoutTextNodes(CanvasDom.GRAPHICITEMS, canvasNode\getChildNodes())
    if not rawequal(graphicItemNodeList, nil)
      self.graphicItemHashMap_pCanvasDom = GraphicItemFactory.getInstance()\getInstance(graphicItemNodeList)
  else
    error(require('java.lang.Exception').new('Frame Element Not Found but Found: ' .. require('allbinary_java').to_string(name)), 0)
  return self
CanvasDom._new1_2 = (self, canvasJPanel) ->
  CanvasDom._init_fields(self)
  self.angle_pCanvasDom = canvasJPanel\getAngle()
  self.graphicItemHashMap_pCanvasDom = canvasJPanel\getGraphicItemHashMap()
  self.dimension_pCanvasDom = canvasJPanel\getCanvasDimension()
  self.grid_pCanvasDom = Grid.new(canvasJPanel\getGrid())
  self.angle_pCanvasDom = canvasJPanel\getAngle()
  return self
CanvasDom.getAngle = =>
  return self.angle_pCanvasDom
CanvasDom.getGraphicItemHashMap = =>
  return self.graphicItemHashMap_pCanvasDom
CanvasDom.setAngle = (angle) =>
  angle = angle + 0.0
  self.angle_pCanvasDom = angle
  return
CanvasDom.setWorkArea = (x, y) =>
  self\setDimension(IntegerDimension.new(x, y))
  return
CanvasDom.setGrid = (gridX, gridY) =>
  self.grid_pCanvasDom.grid = PointFactory.getInstance()\createXY(gridX, gridY)
  return
CanvasDom.getPointNode = (point, pointName) =>
  document = WorkAreaJPanel.getDocument()
  pointNode = document\createElement(pointName)
  xNode = document\createElement(CanvasDom.X)
  xTextNode = document\createTextNode(require('java.lang.Integer').toString(point\getX()))
  xNode\appendChild(xTextNode)
  yNode = document\createElement(CanvasDom.Y)
  yTextNode = document\createTextNode(require('java.lang.Integer').toString(point\getY()))
  yNode\appendChild(yTextNode)
  pointNode\appendChild(xNode)
  pointNode\appendChild(yNode)
  return pointNode
CanvasDom.toDom = =>
  document = WorkAreaJPanel.getDocument()
  frameNode = document\createElement(CanvasDom.FRAME)
  angleNode = document\createElement(CanvasDom.ROTATE)
  angleTextNode = document\createTextNode(require('allbinary_java').to_string(self\getAngle()))
  angleNode\appendChild(angleTextNode)
  sizeNode = self\getPointNode(PointFactory.getInstance()\createXY(self\getDimension()\getWidth(), self\getDimension()\getHeight()), CanvasDom.SIZE)
  zoomNode = document\createElement(CanvasDom.ZOOM)
  zoomTextNode = document\createTextNode(require('allbinary_java').to_string(self\getGrid()\getZoom()))
  zoomNode\appendChild(zoomTextNode)
  gridNode = document\createElement(CanvasDom.GRID)
  gridSizeNode = self\getPointNode(self\getGrid().grid, CanvasDom.SIZE)
  gridNode\appendChild(gridSizeNode)
  enableNode = document\createElement(CanvasDom.ENABLED)
  enableTextNode = document\createTextNode(require('allbinary_java').to_string(self\getGrid()\isGridOn()))
  enableNode\appendChild(enableTextNode)
  gridNode\appendChild(enableNode)
  possibleNode = document\createElement(CanvasDom.POSSIBLE)
  possibleTextNode = document\createTextNode(require('allbinary_java').to_string(self\getGrid()\isGridPossible()))
  possibleNode\appendChild(possibleTextNode)
  gridNode\appendChild(possibleNode)
  realSizeNode = document\createElement(CanvasDom.REAL_SIZE)
  vectorCenterGenerator = VectorCenterGenerator.new()
  vectorCenterGenerator\calculate(self\getGraphicItemHashMap())
  widthNode = document\createElement(self.graphicsStrings_pCanvasDom.WIDTH)
  widthTextNode = document\createTextNode(require('java.lang.Integer').toString(vectorCenterGenerator\getWidth()))
  widthNode\appendChild(widthTextNode)
  realSizeNode\appendChild(widthNode)
  heightNode = document\createElement(self.graphicsStrings_pCanvasDom.HEIGHT)
  heightTextNode = document\createTextNode(require('java.lang.Integer').toString(vectorCenterGenerator\getHeight()))
  heightNode\appendChild(heightTextNode)
  realSizeNode\appendChild(heightNode)
  frameNode\appendChild(angleNode)
  frameNode\appendChild(sizeNode)
  frameNode\appendChild(zoomNode)
  frameNode\appendChild(gridNode)
  frameNode\appendChild(realSizeNode)
  graphicItemNode = document\createElement(CanvasDom.GRAPHICITEMS)
  graphicItemArray = self\getGraphicItemHashMap()\keySet()\toArray()
  size = (graphicItemArray.n or (#graphicItemArray))
  for index = 0, size - 1
    item = self.graphicItemHashMap_pCanvasDom\get(graphicItemArray[index + 1])
    if rawequal(item\getName(), LinesGraphicItem.getStaticName())
      if item\isValid()
        graphicItemNode\appendChild(item\toDom(self))
  frameNode\appendChild(graphicItemNode)
  return frameNode
CanvasDom.getDimension = =>
  return self.dimension_pCanvasDom
CanvasDom.setDimension = (dimension) =>
  self.dimension_pCanvasDom = dimension
  return
CanvasDom.getGrid = =>
  return self.grid_pCanvasDom
CanvasDom.FRAME = 'frame'
CanvasDom.ROTATE = 'rotate'
CanvasDom.SIZE = 'size'
CanvasDom.X = 'X'
CanvasDom.Y = 'Y'
CanvasDom.ZOOM = 'zoom'
CanvasDom.GRID = 'grid'
CanvasDom.ENABLED = 'enabled'
CanvasDom.POSSIBLE = 'possible'
CanvasDom.GRAPHICITEMS = 'graphicItems'
CanvasDom.REAL_SIZE = 'realSize'
return CanvasDom

