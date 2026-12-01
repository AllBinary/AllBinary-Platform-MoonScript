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
SelectionTool = {}
package.loaded['org.allbinary.graphics.j2me.workarea.tools.SelectionTool'] = SelectionTool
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
Graphics = java_lazy('java.awt.Graphics')
HashMap = java_lazy('java.util.HashMap')
MutableTreeNode = java_lazy('javax.swing.tree.MutableTreeNode')
GPoint = java_lazy('org.allbinary.graphics.GPoint')
PointFactory = java_lazy('org.allbinary.graphics.PointFactory')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
CanvasDom = java_lazy('org.allbinary.graphics.j2me.workarea.canvas.CanvasDom')
CanvasJPanel = java_lazy('org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel')
IntegerDimension = java_lazy('org.allbinary.graphics.j2me.workarea.canvas.IntegerDimension')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
RectangleCollisionPointUtil = java_lazy('org.allbinary.math.RectangleCollisionPointUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Node = java_lazy('org.w3c.dom.Node')
KeyEvent = java_lazy('java.awt.event.KeyEvent')
MouseEvent = java_lazy('java.awt.event.MouseEvent')
GraphicItemInterface = require('org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface')
LinesGraphicItem = java_lazy('org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem')
MouseStrings = java_lazy('org.allbinary.graphics.j2me.workarea.tools.MouseStrings')
Points = java_lazy('org.allbinary.graphics.j2me.workarea.tools.Points')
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
SelectionTool.__index = SelectionTool
SelectionTool.className = 'SelectionTool'
SelectionTool.javaClassName = 'org.allbinary.graphics.j2me.workarea.tools.SelectionTool'
SelectionTool.java_implements = ' GraphicItemInterface '
SelectionTool.java_interfaces = ->
  return {GraphicItemInterface}
SelectionTool._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.canvasJPanel == nil
    self.canvasJPanel = nil
  self.active = true
  if self.controlIdDown == nil
    self.controlIdDown = false
  self.rectColor = Color.new(require('allbinary_java').number_value(BasicColorFactory.getInstance().RED, 'intValue'))
  self.startPoint = PointFactory.getInstance().ZERO_ZERO
  self.endPoint = self.startPoint
  return
SelectionTool._jinit = (self, canvasJPanel) ->
  SelectionTool._init_fields(self)
  self.canvasJPanel = canvasJPanel
  return self
SelectionTool.new = (...) ->
  self = setmetatable({}, SelectionTool)
  SelectionTool._jinit(self, ...)
  return self
SelectionTool.setColor = (color) =>
  return
SelectionTool.getTreeNode = =>
  return nil
SelectionTool.getPointsInterface = =>
  return nil
SelectionTool.setPointsInterface = (points) =>
  return
SelectionTool.isValid = =>
  return true
SelectionTool.isActive = =>
  return self.active
SelectionTool.deactivate = =>
  return
SelectionTool.activate = =>
  return
SelectionTool.setFulcrumPoint = (point) =>
  return
SelectionTool.translate = (x, y) =>
  return
SelectionTool.setRotate = (theta) =>
  return
SelectionTool.addRotate = (theta) =>
  return
SelectionTool.setAngle = (angle) =>
  return
SelectionTool.addAngle = (angle) =>
  return
SelectionTool.getAngle = =>
  return 0.0
SelectionTool.makeSelection = =>
  xRect = self\getXRect()
  xRect2 = math.abs(self.endPoint\getX() - self.startPoint\getX()) + xRect
  yRect = self\getYRect()
  yRect2 = math.abs(self.endPoint\getY() - self.startPoint\getY()) + yRect
  hashMap = self.canvasJPanel\getGraphicItemHashMap()
  graphicItemArray = hashMap\keySet()\toArray()
  size = (graphicItemArray.n or (#graphicItemArray))
  for index = 0, size - 1
    item = hashMap\get(graphicItemArray[index + 1])
    if rawequal(item\getName(), LinesGraphicItem.getStaticName())
      if RectangleCollisionPointUtil.allPointsInsideCell(xRect, yRect, xRect2, yRect2, item\getPointsInterface()\getPoints(), self.canvasJPanel\getXPixelsPerWorkAreaPixel(), self.canvasJPanel\getYPixelsPerWorkAreaPixel())
        item\setColor(Color.YELLOW)
        item\activate()
      elseif not (self.controlIdDown)
        item\setColor(Color.WHITE)
        item\deactivate()
  return
SelectionTool.getXRect = =>
  xDiff = self.endPoint\getX() - self.startPoint\getX()
  xRect = self.startPoint\getX()
  if xDiff < 0
    xRect = self.endPoint\getX()
  return xRect
SelectionTool.getYRect = =>
  yDiff = self.endPoint\getY() - self.startPoint\getY()
  yRect = self.startPoint\getY()
  if yDiff < 0
    yRect = self.endPoint\getY()
  return yRect
SelectionTool.paint = (g, canvasAngle, dimension, x, y) =>
  g\setColor(self.rectColor)
  xRect = self\getXRect()
  width = math.abs(self.endPoint\getX() - self.startPoint\getX())
  yRect = self\getYRect()
  height = math.abs(self.endPoint\getY() - self.startPoint\getY())
  g\drawRect(xRect, yRect, width, height)
  return
SelectionTool.toDom = (canvasDom) =>
  return nil
SelectionTool.removePoint = =>
  return nil
SelectionTool.addPoint = (point) =>
  return
SelectionTool.getName = =>
  return SelectionTool.NAME
SelectionTool.getStaticName = ->
  return SelectionTool.NAME
SelectionTool.mouseClicked = (mouseEvent, xPixelsPerCell, yPixelsPerCell) =>
  return
SelectionTool.mouseMoved = (mouseEvent, xPixelsPerCell, yPixelsPerCell) =>
  return
SelectionTool.mouseEntered = (mouseEvent) =>
  return
SelectionTool.mouseExited = (mouseEvent) =>
  return
SelectionTool.mousePressed = (mouseEvent, xPixelsPerCell, yPixelsPerCell) =>
  self.logUtil\putF(self.commonStrings.START, self, MouseStrings.getInstance().MOUSE_PRESSED)
  self.startPoint = PointFactory.getInstance()\createXY(mouseEvent\getX(), mouseEvent\getY())
  self.endPoint = self.startPoint
  return
SelectionTool.mouseReleased = (mouseEvent, xPixelsPerCell, yPixelsPerCell) =>
  self.logUtil\putF(self.commonStrings.START, self, MouseStrings.getInstance().MOUSE_RELEASED)
  self.endPoint = PointFactory.getInstance()\createXY(mouseEvent\getX(), mouseEvent\getY())
  self.active = false
  self\makeSelection()
  return
SelectionTool.mouseDragged = (mouseEvent, xPixelsPerCell, yPixelsPerCell) =>
  self.endPoint = PointFactory.getInstance()\createXY(mouseEvent\getX(), mouseEvent\getY())
  return
SelectionTool.keyPressed = (keyEvent) =>
  if rawequal(keyEvent\getKeyCode(), keyEvent.VK_CONTROL)
    self.controlIdDown = true
  return
SelectionTool.keyReleased = (keyEvent) =>
  if rawequal(keyEvent\getKeyCode(), keyEvent.VK_CONTROL)
    self.controlIdDown = false
  return
SelectionTool.keyTyped = (keyEvent) =>
  return
SelectionTool.duplicate = =>
  return nil
SelectionTool.NAME = 'Selection Tool'
return SelectionTool

