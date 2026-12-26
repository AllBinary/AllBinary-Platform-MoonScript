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
LinesGraphicItem = {}
package.loaded['org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem'] = LinesGraphicItem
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
Color = java_lazy('java.awt.Color')
Graphics2D = java_lazy('java.awt.Graphics2D')
BasicStroke = java_lazy('java.awt.BasicStroke')
Graphics = java_lazy('java.awt.Graphics')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
DefaultMutableTreeNode = java_lazy('javax.swing.tree.DefaultMutableTreeNode')
MutableTreeNode = java_lazy('javax.swing.tree.MutableTreeNode')
DomHelper = java_lazy('org.allbinary.dom.DomHelper')
GameInputStrings = java_lazy('org.allbinary.game.input.GameInputStrings')
GPoint = java_lazy('org.allbinary.graphics.GPoint')
PointFactory = java_lazy('org.allbinary.graphics.PointFactory')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
StatusFactory = java_lazy('org.allbinary.graphics.j2me.StatusFactory')
CanvasDom = java_lazy('org.allbinary.graphics.j2me.workarea.canvas.CanvasDom')
IntegerDimension = java_lazy('org.allbinary.graphics.j2me.workarea.canvas.IntegerDimension')
BasicGraphicsPipeline = java_lazy('org.allbinary.graphics.pipeline.BasicGraphicsPipeline')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
PositionStrings = java_lazy('org.allbinary.math.PositionStrings')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList_jm3 = java_lazy('org.allbinary.util.BasicArrayList')
Node = java_lazy('org.w3c.dom.Node')
NodeList = java_lazy('org.w3c.dom.NodeList')
KeyEvent = java_lazy('java.awt.event.KeyEvent')
MouseEvent = java_lazy('java.awt.event.MouseEvent')
GraphicItemInterface = require('org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface')
Points = java_lazy('org.allbinary.graphics.j2me.workarea.tools.Points')
PointsDomUtil = java_lazy('org.allbinary.graphics.j2me.workarea.tools.PointsDomUtil')
PointsUtil = java_lazy('org.allbinary.graphics.j2me.workarea.tools.PointsUtil')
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
  jm_fn_4 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_4})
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
LinesGraphicItem.__index = LinesGraphicItem
LinesGraphicItem.className = 'LinesGraphicItem'
LinesGraphicItem.javaClassName = 'org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem'
LinesGraphicItem.java_implements = ' GraphicItemInterface '
LinesGraphicItem.java_interfaces = ->
  return {GraphicItemInterface}
LinesGraphicItem._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pLinesGraphicItem = CommonStrings.getInstance()
  self.gameInputStrings_pLinesGraphicItem = GameInputStrings.getInstance()
  if self.treeNode_pLinesGraphicItem == nil
    self.treeNode_pLinesGraphicItem = nil
  if self.pointTreeNodeVector_pLinesGraphicItem == nil
    self.pointTreeNodeVector_pLinesGraphicItem = nil
  if self.currentMousePoint_pLinesGraphicItem == nil
    self.currentMousePoint_pLinesGraphicItem = nil
  if self.fulcrumPoint_pLinesGraphicItem == nil
    self.fulcrumPoint_pLinesGraphicItem = nil
  self.active_pLinesGraphicItem = false
  self.theta_pLinesGraphicItem = 0.0
  self.color_pLinesGraphicItem = Color.new(require('allbinary_java').number_value(BasicColorFactory.getInstance().WHITE, 'intValue'))
  if self.points_pLinesGraphicItem == nil
    self.points_pLinesGraphicItem = nil
  return
LinesGraphicItem._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 0
    return LinesGraphicItem._new0(self, ...)
  elseif count == 1
    return LinesGraphicItem._new1(self, ...)
  error('No constructor of LinesGraphicItem takes ' .. count .. ' arguments')
  return
LinesGraphicItem.new = (...) ->
  self = setmetatable({}, LinesGraphicItem)
  LinesGraphicItem._jinit(self, ...)
  return self
LinesGraphicItem._new0 = (self) ->
  LinesGraphicItem._init_fields(self)
  self.points_pLinesGraphicItem = Points.new()
  jm_fn_5 = ->
    self\init()
    self.active_pLinesGraphicItem = true
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pLinesGraphicItem.EXCEPTION, self, self.commonStrings_pLinesGraphicItem.CONSTRUCTOR, e)
  if not try_ok
    error(try_error, 0)
  return self
LinesGraphicItem._new1 = (self, linesNode) ->
  LinesGraphicItem._init_fields(self)
  self.points_pLinesGraphicItem = Points.new()
  self\init()
  self.active_pLinesGraphicItem = false
  lineNodes = DomHelper.getInstance()\getWithoutTextNodes(linesNode\getChildNodes())
  numberOfLines = lineNodes\size()
  for index = 0, numberOfLines - 1
    lineNode = lineNodes\get(index)
    pointNodes = DomHelper.getInstance()\getWithoutTextNodes(lineNode\getChildNodes())
    pointOneNode = DomHelper.getInstance()\searchNodeList(PointsDomUtil.getInstance().POINTONE, pointNodes)
    self\addPoint(pointOneNode\getChildNodes())
    if rawequal(index, numberOfLines - 1)
      pointTwoNode = DomHelper.getInstance()\searchNodeList(PointsDomUtil.getInstance().POINTTWO, pointNodes)
      self\addPoint(pointTwoNode\getChildNodes())
  if rawequal(numberOfLines, 0)
    error(require('java.lang.Exception').new('Lines node does not contain a line'), 0)
  return self
LinesGraphicItem.init = =>
  self.treeNode_pLinesGraphicItem = DefaultMutableTreeNode.new(PointsDomUtil.getInstance().LINES + LinesGraphicItem.item)
  LinesGraphicItem.item = (((LinesGraphicItem.item + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.points_pLinesGraphicItem\init()
  self.pointTreeNodeVector_pLinesGraphicItem = BasicArrayListD.new()
  self.fulcrumPoint_pLinesGraphicItem = PointFactory.getInstance()\createXY(0, 0)
  return
LinesGraphicItem.translate = (x, y) =>
  StatusFactory.getInstance()\setStatus('Translating: ' .. require('allbinary_java').to_string(self.points_pLinesGraphicItem\getPoints()))
  basicGraphicsPipeline = BasicGraphicsPipeline.new(self.points_pLinesGraphicItem\getPoints())
  basicGraphicsPipeline\translate(x, y)
  self.points_pLinesGraphicItem = Points.new()
  self.points_pLinesGraphicItem\addPoints(basicGraphicsPipeline\getMatrix())
  return
LinesGraphicItem.setRotate = (theta) =>
  theta = theta + 0.0
  while theta > 2 * require('java.lang.Math').PI
    theta = theta - (2 * require('java.lang.Math').PI)
  while theta < 0.0
    theta = theta + (2 * require('java.lang.Math').PI)
  self.theta_pLinesGraphicItem = theta
  return
LinesGraphicItem.addRotate = (theta) =>
  theta = theta + 0.0
  self\setRotate(self.theta_pLinesGraphicItem + theta)
  return
LinesGraphicItem.setAngle = (angle) =>
  angle = angle + 0.0
  self\setRotate(math.rad(angle))
  return
LinesGraphicItem.addAngle = (angle) =>
  angle = angle + 0.0
  self\setRotate(self.theta_pLinesGraphicItem + math.rad(angle))
  return
LinesGraphicItem.getTreeNode = =>
  return self.treeNode_pLinesGraphicItem
LinesGraphicItem.getName = =>
  return LinesGraphicItem.NAME
LinesGraphicItem.getStaticName = ->
  return LinesGraphicItem.NAME
LinesGraphicItem.addPoint_j1_1 = (pointNodes) =>
  list = DomHelper.getInstance()\getWithoutTextNodes(pointNodes)
  xNode = DomHelper.getInstance()\searchNodeList(PositionStrings.getInstance().X, list)
  xTextNode = xNode\getFirstChild()
  xInteger = xTextNode\getNodeValue()
  yNode = DomHelper.getInstance()\searchNodeList(PositionStrings.getInstance().Y, list)
  yTextNode = yNode\getFirstChild()
  yInteger = yTextNode\getNodeValue()
  point = PointFactory.getInstance()\createXY(require('allbinary_java').number_value(xInteger, 'intValue'), require('allbinary_java').number_value(yInteger, 'intValue'))
  self\addPoint(point)
  return
LinesGraphicItem.addPoint_j1_2 = (point) =>
  self.points_pLinesGraphicItem\getPoints()\add(point)
  self.logUtil\putF(require('allbinary_java').to_string(point), self, 'addPoint')
  self.pointTreeNodeVector_pLinesGraphicItem\add(DefaultMutableTreeNode.new(require('allbinary_java').to_string(point)))
  self.treeNode_pLinesGraphicItem\add(self.pointTreeNodeVector_pLinesGraphicItem\get(self.pointTreeNodeVector_pLinesGraphicItem\size() - 1))
  return
LinesGraphicItem.addPoint = (...) =>
  count = select('#', ...)
  if count == 1
    return self\addPoint_j1(...)
  error('No method addPoint takes ' .. count .. ' arguments')
  return
LinesGraphicItem.addPoint__jdispatcher = LinesGraphicItem.addPoint
LinesGraphicItem.addPoint_j1 = (...) =>
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'NodeList'))
    return LinesGraphicItem.addPoint_j1_1(self, ...)
  return LinesGraphicItem.addPoint_j1_2(self, ...)
LinesGraphicItem.removePoint = =>
  point = nil
  if self.points_pLinesGraphicItem\getSize() > 0
    lastPoint = (((self.points_pLinesGraphicItem\getSize() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    point = self.points_pLinesGraphicItem\getPoints()\removeAt(lastPoint)
    index = self.pointTreeNodeVector_pLinesGraphicItem\size() - 1
    if index > 0
      self.treeNode_pLinesGraphicItem\remove(self.pointTreeNodeVector_pLinesGraphicItem\get(index))
      self.pointTreeNodeVector_pLinesGraphicItem\remove(index)
  return point
LinesGraphicItem.isActive = =>
  return self.active_pLinesGraphicItem
LinesGraphicItem.deactivate = =>
  self.active_pLinesGraphicItem = false
  return
LinesGraphicItem.activate = =>
  self.active_pLinesGraphicItem = true
  return
LinesGraphicItem.duplicatePoints = (list) =>
  size = list\size()
  for index = 0, size - 1
    point = list\get(index)
    if not rawequal(point, nil)
      self.points_pLinesGraphicItem\getPoints()\add(PointFactory.getInstance()\createXY(point\getX(), point\getY()))
      self.pointTreeNodeVector_pLinesGraphicItem\add(DefaultMutableTreeNode.new(require('allbinary_java').to_string(point)))
      self.treeNode_pLinesGraphicItem\add(self.pointTreeNodeVector_pLinesGraphicItem\get(self.pointTreeNodeVector_pLinesGraphicItem\size() - 1))
  return
LinesGraphicItem.duplicate = =>
  linesGraphicItem = LinesGraphicItem.new()
  linesGraphicItem\duplicatePoints(self.points_pLinesGraphicItem\getPoints())
  linesGraphicItem\deactivate()
  return linesGraphicItem
LinesGraphicItem.getAngle = =>
  return math.deg(self.theta_pLinesGraphicItem)
LinesGraphicItem.setFulcrumPoint = (point) =>
  self.fulcrumPoint_pLinesGraphicItem = point
  return
LinesGraphicItem.paint = (g, canvasAngle, dimension, x, y) =>
  jm_fn_6 = ->
    graphics = g
    graphics\setColor(self\getColor())
    graphics\setStroke(BasicStroke.new(x))
    if self\isActive() and (not rawequal(self.currentMousePoint_pLinesGraphicItem, nil))
      self.points_pLinesGraphicItem\getPoints()\add(self.currentMousePoint_pLinesGraphicItem)
    tempPointVector = PointsUtil.getInstance()\doTransforms(self.points_pLinesGraphicItem\getPoints(), canvasAngle, PointFactory.getInstance()\createXY(dimension\getWidth(), dimension\getHeight()))
    if self\isActive() and (not rawequal(self.currentMousePoint_pLinesGraphicItem, nil))
      self.currentMousePoint_pLinesGraphicItem = self.points_pLinesGraphicItem\getPoints()\removeAt((((self.points_pLinesGraphicItem\getSize() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
    size = tempPointVector\size()
    firstPoint = nil
    if size > 0
      firstPoint = tempPointVector\get(0)
    for index = 1, size - 1
      secondPoint = tempPointVector\get(index)
      graphics\drawLine(((((firstPoint\getX() * x) - (java_idiv(x, 4))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), ((((firstPoint\getY() * y) - (java_idiv(y, 4))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), ((((secondPoint\getX() * x) - (java_idiv(x, 4))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), ((((secondPoint\getY() * y) - (java_idiv(y, 4))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
      firstPoint = secondPoint
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pLinesGraphicItem.EXCEPTION, self, 'mouseMoved', e)
  if not try_ok
    error(try_error, 0)
  return
LinesGraphicItem.toDom = (canvasDom) =>
  return PointsDomUtil.getInstance()\toDom(canvasDom, self.points_pLinesGraphicItem\getPoints())
LinesGraphicItem.isValid = =>
  return self.points_pLinesGraphicItem\isValid()
LinesGraphicItem.getPointsInterface = =>
  return self.points_pLinesGraphicItem
LinesGraphicItem.setPointsInterface = (points) =>
  self.points_pLinesGraphicItem = points
  return
LinesGraphicItem.getColor = =>
  return self.color_pLinesGraphicItem
LinesGraphicItem.setColor = (color) =>
  self.color_pLinesGraphicItem = color
  return
LinesGraphicItem.mouseClicked = (mouseEvent, x, y) =>
  jm_fn_7 = ->
    mousePoint = PointFactory.getInstance()\createXY(mouseEvent\getPoint().x, mouseEvent\getPoint().y)
    if rawequal((mouseEvent\getModifiers() & mouseEvent.BUTTON1_MASK), mouseEvent.BUTTON1_MASK)
      point = PointFactory.getInstance()\createXY(java_idiv(mousePoint\getX(), x), java_idiv(mousePoint\getY(), y))
      StatusFactory.getInstance()\setStatus('Line Point Added: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(point)))
      self\addPoint(point)
    elseif rawequal((mouseEvent\getModifiers() & mouseEvent.BUTTON3_MASK), mouseEvent.BUTTON3_MASK)
      StatusFactory.getInstance()\setStatus('Line Point Removed')
      self\removePoint()
    self.currentMousePoint_pLinesGraphicItem = mousePoint
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pLinesGraphicItem.EXCEPTION, self, 'mouseMoved', e)
  if not try_ok
    error(try_error, 0)
  return
LinesGraphicItem.mouseEntered = (mouseEvent) =>
  return
LinesGraphicItem.mouseExited = (mouseEvent) =>
  return
LinesGraphicItem.mousePressed = (mouseEvent, xPixelsPerCell, yPixelsPerCell) =>
  return
LinesGraphicItem.mouseReleased = (mouseEvent, xPixelsPerCell, yPixelsPerCell) =>
  return
LinesGraphicItem.mouseDragged = (mouseEvent, xPixelsPerCell, yPixelsPerCell) =>
  return
LinesGraphicItem.mouseMoved = (mouseEvent, x, y) =>
  jm_fn_8 = ->
    mousePoint = PointFactory.getInstance()\createXY(mouseEvent\getPoint().x, mouseEvent\getPoint().y)
    point = PointFactory.getInstance()\createXY(java_idiv(mousePoint\getX(), x), java_idiv(mousePoint\getY(), y))
    self.currentMousePoint_pLinesGraphicItem = point
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pLinesGraphicItem.EXCEPTION, self, 'mouseMoved', e)
  if not try_ok
    error(try_error, 0)
  return
LinesGraphicItem.keyPressed = (keyEvent) =>
  jm_fn_9 = ->
    keyCode = keyEvent\getKeyCode()
    if rawequal(keyCode, keyEvent.VK_ESCAPE)
      StatusFactory.getInstance()\setStatus('Deactivated')
      self\deactivate()
    elseif rawequal(keyCode, keyEvent.VK_UP)
      self\translate(0, -(1))
    elseif rawequal(keyCode, keyEvent.VK_DOWN)
      self\translate(0, 1)
    elseif rawequal(keyCode, keyEvent.VK_LEFT)
      self\translate(-(1), 0)
    elseif rawequal(keyCode, keyEvent.VK_RIGHT)
      self\translate(1, 0)
    return
  try_ok, try_error, try_value = pcall(jm_fn_9)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pLinesGraphicItem.EXCEPTION, self, self.gameInputStrings_pLinesGraphicItem.KEY_PRESSED, e)
  if not try_ok
    error(try_error, 0)
  return
LinesGraphicItem.keyReleased = (keyEvent) =>
  return
LinesGraphicItem.keyTyped = (keyEvent) =>
  return
LinesGraphicItem.RECT = 'rect'
LinesGraphicItem.ARC = 'arc'
LinesGraphicItem.STRING = 'string'
LinesGraphicItem.CHAR = 'char'
LinesGraphicItem.IMAGE = 'image'
LinesGraphicItem.item = 0
LinesGraphicItem.NAME = 'Line Tool'
return LinesGraphicItem

