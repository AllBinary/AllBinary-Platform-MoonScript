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
GraphicItemInterface = {}
package.loaded['org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface'] = GraphicItemInterface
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
MutableTreeNode = java_lazy('javax.swing.tree.MutableTreeNode')
GPoint = java_lazy('org.allbinary.graphics.GPoint')
CanvasDom = java_lazy('org.allbinary.graphics.j2me.workarea.canvas.CanvasDom')
IntegerDimension = java_lazy('org.allbinary.graphics.j2me.workarea.canvas.IntegerDimension')
Node = java_lazy('org.w3c.dom.Node')
KeyEvent = java_lazy('java.awt.event.KeyEvent')
MouseEvent = java_lazy('java.awt.event.MouseEvent')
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
GraphicItemInterface.__index = GraphicItemInterface
GraphicItemInterface.className = 'GraphicItemInterface'
GraphicItemInterface.javaClassName = 'org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface'
GraphicItemInterface.getName = =>
  error('abstract method getName')
  return
GraphicItemInterface.setColor = (color) =>
  error('abstract method setColor')
  return
GraphicItemInterface.getTreeNode = =>
  error('abstract method getTreeNode')
  return
GraphicItemInterface.getPointsInterface = =>
  error('abstract method getPointsInterface')
  return
GraphicItemInterface.setPointsInterface = (points) =>
  error('abstract method setPointsInterface')
  return
GraphicItemInterface.isValid = =>
  error('abstract method isValid')
  return
GraphicItemInterface.isActive = =>
  error('abstract method isActive')
  return
GraphicItemInterface.deactivate = =>
  error('abstract method deactivate')
  return
GraphicItemInterface.activate = =>
  error('abstract method activate')
  return
GraphicItemInterface.setFulcrumPoint = (point) =>
  error('abstract method setFulcrumPoint')
  return
GraphicItemInterface.translate = (x, y) =>
  error('abstract method translate')
  return
GraphicItemInterface.setRotate = (theta) =>
  error('abstract method setRotate')
  return
GraphicItemInterface.addRotate = (theta) =>
  error('abstract method addRotate')
  return
GraphicItemInterface.setAngle = (angle) =>
  error('abstract method setAngle')
  return
GraphicItemInterface.addAngle = (angle) =>
  error('abstract method addAngle')
  return
GraphicItemInterface.getAngle = =>
  error('abstract method getAngle')
  return
GraphicItemInterface.paint = (g, canvasAngle, dimension, x, y) =>
  error('abstract method paint')
  return
GraphicItemInterface.toDom = (canvasDom) =>
  error('abstract method toDom')
  return
GraphicItemInterface.removePoint = =>
  error('abstract method removePoint')
  return
GraphicItemInterface.addPoint = (point) =>
  error('abstract method addPoint')
  return
GraphicItemInterface.mouseClicked = (mouseEvent, xPixelsPerCell, yPixelsPerCell) =>
  error('abstract method mouseClicked')
  return
GraphicItemInterface.mouseEntered = (mouseEvent) =>
  error('abstract method mouseEntered')
  return
GraphicItemInterface.mouseExited = (mouseEvent) =>
  error('abstract method mouseExited')
  return
GraphicItemInterface.mousePressed = (mouseEvent, xPixelsPerCell, yPixelsPerCell) =>
  error('abstract method mousePressed')
  return
GraphicItemInterface.mouseReleased = (mouseEvent, xPixelsPerCell, yPixelsPerCell) =>
  error('abstract method mouseReleased')
  return
GraphicItemInterface.mouseDragged = (mouseEvent, xPixelsPerCell, yPixelsPerCell) =>
  error('abstract method mouseDragged')
  return
GraphicItemInterface.mouseMoved = (mouseEvent, xPixelsPerCell, yPixelsPerCell) =>
  error('abstract method mouseMoved')
  return
GraphicItemInterface.keyPressed = (keyEvent) =>
  error('abstract method keyPressed')
  return
GraphicItemInterface.keyReleased = (keyEvent) =>
  error('abstract method keyReleased')
  return
GraphicItemInterface.keyTyped = (keyEvent) =>
  error('abstract method keyTyped')
  return
GraphicItemInterface.duplicate = =>
  error('abstract method duplicate')
  return
return GraphicItemInterface

