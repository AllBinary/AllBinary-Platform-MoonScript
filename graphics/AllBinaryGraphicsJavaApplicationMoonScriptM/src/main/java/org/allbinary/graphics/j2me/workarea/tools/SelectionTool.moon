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
SelectionTool.__index = SelectionTool
SelectionTool.className = 'SelectionTool'
SelectionTool.javaClassName = 'org.allbinary.graphics.j2me.workarea.tools.SelectionTool'
SelectionTool.java_implements = ' GraphicItemInterface '
SelectionTool.java_interfaces = ->
  return {GraphicItemInterface}
SelectionTool._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pSelectionTool = CommonStrings.getInstance()
  if self.canvasJPanel_pSelectionTool == nil
    self.canvasJPanel_pSelectionTool = nil
  self.active_pSelectionTool = true
  if self.controlIdDown_pSelectionTool == nil
    self.controlIdDown_pSelectionTool = false
  self.rectColor_pSelectionTool = Color.new(require('allbinary_java').number_value(BasicColorFactory.getInstance().RED, 'intValue'))
  self.startPoint_pSelectionTool = PointFactory.getInstance().ZERO_ZERO
  self.endPoint_pSelectionTool = self.startPoint_pSelectionTool
  return
SelectionTool._jinit = (self, canvasJPanel) ->
  SelectionTool._init_fields(self)
  self.canvasJPanel_pSelectionTool = canvasJPanel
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
  return self.active_pSelectionTool
SelectionTool.deactivate = =>
  return
SelectionTool.activate = =>
  return
SelectionTool.setFulcrumPoint = (point) =>
  return
SelectionTool.translate = (x, y) =>
  return
SelectionTool.setRotate = (theta) =>
  theta = theta + 0.0
  return
SelectionTool.addRotate = (theta) =>
  theta = theta + 0.0
  return
SelectionTool.setAngle = (angle) =>
  angle = angle + 0.0
  return
SelectionTool.addAngle = (angle) =>
  angle = angle + 0.0
  return
SelectionTool.getAngle = =>
  return 0.0
SelectionTool.makeSelection = =>
  xRect = self\getXRect()
  xRect2 = ((((((math.abs((((self.endPoint_pSelectionTool\getX() - self.startPoint_pSelectionTool\getX()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + xRect) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  yRect = self\getYRect()
  yRect2 = ((((((math.abs((((self.endPoint_pSelectionTool\getY() - self.startPoint_pSelectionTool\getY()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + yRect) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  hashMap = self.canvasJPanel_pSelectionTool\getGraphicItemHashMap()
  graphicItemArray = hashMap\keySet()\toArray()
  size = (graphicItemArray.n or (#graphicItemArray))
  for index = 0, size - 1
    item = hashMap\get(graphicItemArray[index + 1])
    if rawequal(item\getName(), LinesGraphicItem.getStaticName())
      if RectangleCollisionPointUtil.allPointsInsideCell(xRect, yRect, xRect2, yRect2, item\getPointsInterface()\getPoints(), self.canvasJPanel_pSelectionTool\getXPixelsPerWorkAreaPixel(), self.canvasJPanel_pSelectionTool\getYPixelsPerWorkAreaPixel())
        item\setColor(Color.YELLOW)
        item\activate()
      elseif not (self.controlIdDown_pSelectionTool)
        item\setColor(Color.WHITE)
        item\deactivate()
  return
SelectionTool.getXRect = =>
  xDiff = (((self.endPoint_pSelectionTool\getX() - self.startPoint_pSelectionTool\getX()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  xRect = self.startPoint_pSelectionTool\getX()
  if xDiff < 0
    xRect = self.endPoint_pSelectionTool\getX()
  return xRect
SelectionTool.getYRect = =>
  yDiff = (((self.endPoint_pSelectionTool\getY() - self.startPoint_pSelectionTool\getY()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  yRect = self.startPoint_pSelectionTool\getY()
  if yDiff < 0
    yRect = self.endPoint_pSelectionTool\getY()
  return yRect
SelectionTool.paint = (g, canvasAngle, dimension, x, y) =>
  g\setColor(self.rectColor_pSelectionTool)
  xRect = self\getXRect()
  width = (((math.abs((((self.endPoint_pSelectionTool\getX() - self.startPoint_pSelectionTool\getX()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  yRect = self\getYRect()
  height = (((math.abs((((self.endPoint_pSelectionTool\getY() - self.startPoint_pSelectionTool\getY()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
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
  self.logUtil\putF(self.commonStrings_pSelectionTool.START, self, MouseStrings.getInstance().MOUSE_PRESSED)
  self.startPoint_pSelectionTool = PointFactory.getInstance()\createXY(mouseEvent\getX(), mouseEvent\getY())
  self.endPoint_pSelectionTool = self.startPoint_pSelectionTool
  return
SelectionTool.mouseReleased = (mouseEvent, xPixelsPerCell, yPixelsPerCell) =>
  self.logUtil\putF(self.commonStrings_pSelectionTool.START, self, MouseStrings.getInstance().MOUSE_RELEASED)
  self.endPoint_pSelectionTool = PointFactory.getInstance()\createXY(mouseEvent\getX(), mouseEvent\getY())
  self.active_pSelectionTool = false
  self\makeSelection()
  return
SelectionTool.mouseDragged = (mouseEvent, xPixelsPerCell, yPixelsPerCell) =>
  self.endPoint_pSelectionTool = PointFactory.getInstance()\createXY(mouseEvent\getX(), mouseEvent\getY())
  return
SelectionTool.keyPressed = (keyEvent) =>
  if rawequal(keyEvent\getKeyCode(), keyEvent.VK_CONTROL)
    self.controlIdDown_pSelectionTool = true
  return
SelectionTool.keyReleased = (keyEvent) =>
  if rawequal(keyEvent\getKeyCode(), keyEvent.VK_CONTROL)
    self.controlIdDown_pSelectionTool = false
  return
SelectionTool.keyTyped = (keyEvent) =>
  return
SelectionTool.duplicate = =>
  return nil
SelectionTool.NAME = 'Selection Tool'
return SelectionTool

