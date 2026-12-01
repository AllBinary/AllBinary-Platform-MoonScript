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
LinesGraphicItem.__index = LinesGraphicItem
LinesGraphicItem.className = 'LinesGraphicItem'
LinesGraphicItem.javaClassName = 'org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem'
LinesGraphicItem.java_implements = ' GraphicItemInterface '
LinesGraphicItem.java_interfaces = ->
  return {GraphicItemInterface}
LinesGraphicItem._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.gameInputStrings = GameInputStrings.getInstance()
  if self.treeNode == nil
    self.treeNode = nil
  if self.pointTreeNodeVector == nil
    self.pointTreeNodeVector = nil
  if self.currentMousePoint == nil
    self.currentMousePoint = nil
  if self.fulcrumPoint == nil
    self.fulcrumPoint = nil
  self.active = false
  self.theta = 0.0
  self.color = Color.new(require('allbinary_java').number_value(BasicColorFactory.getInstance().WHITE, 'intValue'))
  if self.points == nil
    self.points = nil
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
  self.points = Points.new()
  jm_fn_5 = ->
    self\init()
    self.active = true
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
  return self
LinesGraphicItem._new1 = (self, linesNode) ->
  LinesGraphicItem._init_fields(self)
  self.points = Points.new()
  self\init()
  self.active = false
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
  self.treeNode = DefaultMutableTreeNode.new(PointsDomUtil.getInstance().LINES + LinesGraphicItem.item)
  LinesGraphicItem.item = LinesGraphicItem.item + 1
  self.points\init()
  self.pointTreeNodeVector = BasicArrayListD.new()
  self.fulcrumPoint = PointFactory.getInstance()\createXY(0, 0)
  return
LinesGraphicItem.translate = (x, y) =>
  StatusFactory.getInstance()\setStatus(require('allbinary_java').to_string('Translating: ') .. require('allbinary_java').to_string(self.points\getPoints()))
  basicGraphicsPipeline = BasicGraphicsPipeline.new(self.points\getPoints())
  basicGraphicsPipeline\translate(x, y)
  self.points = Points.new()
  self.points\addPoints(basicGraphicsPipeline\getMatrix())
  return
LinesGraphicItem.setRotate = (theta) =>
  while theta > 2 * require('java.lang.Math').PI
    theta = theta - (2 * require('java.lang.Math').PI)
  while theta < 0.0
    theta = theta + (2 * require('java.lang.Math').PI)
  self.theta = theta
  return
LinesGraphicItem.addRotate = (theta) =>
  self\setRotate(self.theta + theta)
  return
LinesGraphicItem.setAngle = (angle) =>
  self\setRotate(math.rad(angle))
  return
LinesGraphicItem.addAngle = (angle) =>
  self\setRotate(self.theta + math.rad(angle))
  return
LinesGraphicItem.getTreeNode = =>
  return self.treeNode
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
  self.points\getPoints()\add(point)
  self.logUtil\putF(tostring(point), self, 'addPoint')
  self.pointTreeNodeVector\add(DefaultMutableTreeNode.new(tostring(point)))
  self.treeNode\add(self.pointTreeNodeVector\get(self.pointTreeNodeVector\size() - 1))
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
  if self.points\getSize() > 0
    lastPoint = self.points\getSize() - 1
    point = self.points\getPoints()\removeAt(lastPoint)
    index = self.pointTreeNodeVector\size() - 1
    if index > 0
      self.treeNode\remove(self.pointTreeNodeVector\get(index))
      self.pointTreeNodeVector\remove(index)
  return point
LinesGraphicItem.isActive = =>
  return self.active
LinesGraphicItem.deactivate = =>
  self.active = false
  return
LinesGraphicItem.activate = =>
  self.active = true
  return
LinesGraphicItem.duplicatePoints = (list) =>
  size = list\size()
  for index = 0, size - 1
    point = list\get(index)
    if not rawequal(point, nil)
      self.points\getPoints()\add(PointFactory.getInstance()\createXY(point\getX(), point\getY()))
      self.pointTreeNodeVector\add(DefaultMutableTreeNode.new(tostring(point)))
      self.treeNode\add(self.pointTreeNodeVector\get(self.pointTreeNodeVector\size() - 1))
  return
LinesGraphicItem.duplicate = =>
  linesGraphicItem = LinesGraphicItem.new()
  linesGraphicItem\duplicatePoints(self.points\getPoints())
  linesGraphicItem\deactivate()
  return linesGraphicItem
LinesGraphicItem.getAngle = =>
  return math.deg(self.theta)
LinesGraphicItem.setFulcrumPoint = (point) =>
  self.fulcrumPoint = point
  return
LinesGraphicItem.paint = (g, canvasAngle, dimension, x, y) =>
  jm_fn_6 = ->
    graphics = g
    graphics\setColor(self\getColor())
    graphics\setStroke(BasicStroke.new(x))
    if self\isActive() and (not rawequal(self.currentMousePoint, nil))
      self.points\getPoints()\add(self.currentMousePoint)
    tempPointVector = PointsUtil.getInstance()\doTransforms(self.points\getPoints(), canvasAngle, PointFactory.getInstance()\createXY(dimension\getWidth(), dimension\getHeight()))
    if self\isActive() and (not rawequal(self.currentMousePoint, nil))
      self.currentMousePoint = self.points\getPoints()\removeAt(self.points\getSize() - 1)
    size = tempPointVector\size()
    firstPoint = nil
    if size > 0
      firstPoint = tempPointVector\get(0)
    for index = 1, size - 1
      secondPoint = tempPointVector\get(index)
      graphics\drawLine((firstPoint\getX() * x) - (java_idiv(x, 4)), (firstPoint\getY() * y) - (java_idiv(y, 4)), (secondPoint\getX() * x) - (java_idiv(x, 4)), (secondPoint\getY() * y) - (java_idiv(y, 4)))
      firstPoint = secondPoint
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'mouseMoved', e)
  return
LinesGraphicItem.toDom = (canvasDom) =>
  return PointsDomUtil.getInstance()\toDom(canvasDom, self.points\getPoints())
LinesGraphicItem.isValid = =>
  return self.points\isValid()
LinesGraphicItem.getPointsInterface = =>
  return self.points
LinesGraphicItem.setPointsInterface = (points) =>
  self.points = points
  return
LinesGraphicItem.getColor = =>
  return self.color
LinesGraphicItem.setColor = (color) =>
  self.color = color
  return
LinesGraphicItem.mouseClicked = (mouseEvent, x, y) =>
  jm_fn_7 = ->
    mousePoint = PointFactory.getInstance()\createXY(mouseEvent\getPoint().x, mouseEvent\getPoint().y)
    if rawequal((mouseEvent\getModifiers() & mouseEvent.BUTTON1_MASK), mouseEvent.BUTTON1_MASK)
      point = PointFactory.getInstance()\createXY(mousePoint\getX() / x, mousePoint\getY() / y)
      StatusFactory.getInstance()\setStatus(require('allbinary_java').to_string('Line Point Added: ') .. require('allbinary_java').to_string(tostring(point)))
      self\addPoint(point)
    elseif rawequal((mouseEvent\getModifiers() & mouseEvent.BUTTON3_MASK), mouseEvent.BUTTON3_MASK)
      StatusFactory.getInstance()\setStatus('Line Point Removed')
      self\removePoint()
    self.currentMousePoint = mousePoint
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'mouseMoved', e)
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
    point = PointFactory.getInstance()\createXY(mousePoint\getX() / x, mousePoint\getY() / y)
    self.currentMousePoint = point
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'mouseMoved', e)
  return
LinesGraphicItem.keyPressed = (keyEvent) =>
  jm_fn_9 = ->
    keyCode = keyEvent\getKeyCode()
    if rawequal(keyCode, keyEvent.VK_ESCAPE)
      StatusFactory.getInstance()\setStatus('Deactivated')
      self\deactivate()
    elseif rawequal(keyCode, keyEvent.VK_UP)
      self\translate(0, -1)
    elseif rawequal(keyCode, keyEvent.VK_DOWN)
      self\translate(0, 1)
    elseif rawequal(keyCode, keyEvent.VK_LEFT)
      self\translate(-1, 0)
    elseif rawequal(keyCode, keyEvent.VK_RIGHT)
      self\translate(1, 0)
    return
  try_ok, try_error, try_value = pcall(jm_fn_9)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.gameInputStrings.KEY_PRESSED, e)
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

