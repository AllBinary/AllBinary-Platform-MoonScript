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
-- package org.allbinary.layer
Layer = {}
package.loaded['org.allbinary.layer.Layer'] = Layer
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
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
CanvasStrings = java_lazy('org.allbinary.graphics.displayable.CanvasStrings')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
SmallIntegerSingletonFactory = java_lazy('org.allbinary.logic.math.SmallIntegerSingletonFactory')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
Layer.__index = Layer
Layer.className = 'Layer'
Layer.javaClassName = 'org.allbinary.layer.Layer'
Layer._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.x == nil
    self.x = 0
  if self.y == nil
    self.y = 0
  self.z = 3
  if self.width == nil
    self.width = 0
  if self.height == nil
    self.height = 0
  self.visible = true
  return
Layer._jinit = (self, width, height) ->
  Layer._init_fields(self)
  self\setLayerWidth(width)
  self\setLayerHeight(height)
  return self
Layer.new = (...) ->
  self = setmetatable({}, Layer)
  Layer._jinit(self, ...)
  return self
Layer.setPosition = (x, y, z) =>
  self.x = x
  self.y = y
  self.z = z
  return
Layer.moveDXY = (dx, dy) =>
  self.x = self.x + (dx)
  self.y = self.y + (dy)
  return
Layer.moveDXYZ = (dx, dy, dz) =>
  self.x = self.x + (dx)
  self.y = self.y + (dy)
  self.z = self.z + (dz)
  return
Layer.getXP = =>
  return self.x
Layer.getYP = =>
  return self.y
Layer.getZP = =>
  return self.z
Layer.getWidth = =>
  return self.width
Layer.getHeight = =>
  return self.height
Layer.getDepth = =>
  return 0
Layer.setVisible = (visible) =>
  self.visible = visible
  return
Layer.isVisible = =>
  return self.visible
Layer.paint = (graphics) =>
  commonStrings = CommonStrings.getInstance()
  canvasStrings = CanvasStrings.getInstance()
  self.logUtil\putF(commonStrings.NOT_IMPLEMENTED, self, canvasStrings.PAINT)
  return
Layer.setLayerWidth = (width) =>
  if width < 0
    error(require('java.lang.IllegalArgumentException').new(), 0)
  self.width = width
  return
Layer.setLayerHeight = (height) =>
  if height < 0
    error(require('java.lang.IllegalArgumentException').new(), 0)
  self.height = height
  return
Layer.toStringAppend = (stringBuffer) =>
  return
Layer.ID = SmallIntegerSingletonFactory.getInstance()\getAt(0)
return Layer

