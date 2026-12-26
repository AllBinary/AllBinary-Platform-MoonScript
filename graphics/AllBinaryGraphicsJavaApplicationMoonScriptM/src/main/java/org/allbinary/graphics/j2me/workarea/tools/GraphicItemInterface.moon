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
MutableTreeNode = java_lazy('javax.swing.tree.MutableTreeNode')
GPoint = java_lazy('org.allbinary.graphics.GPoint')
CanvasDom = java_lazy('org.allbinary.graphics.j2me.workarea.canvas.CanvasDom')
IntegerDimension = java_lazy('org.allbinary.graphics.j2me.workarea.canvas.IntegerDimension')
Node = java_lazy('org.w3c.dom.Node')
KeyEvent = java_lazy('java.awt.event.KeyEvent')
MouseEvent = java_lazy('java.awt.event.MouseEvent')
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

