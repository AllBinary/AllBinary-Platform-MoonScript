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
  if self.width_pLayer == nil
    self.width_pLayer = 0
  if self.height_pLayer == nil
    self.height_pLayer = 0
  self.visible_pLayer = true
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
  self.x = (((self.x + (dx)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.y = (((self.y + (dy)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return
Layer.moveDXYZ = (dx, dy, dz) =>
  self.x = (((self.x + (dx)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.y = (((self.y + (dy)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.z = (((self.z + (dz)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return
Layer.getXP = =>
  return self.x
Layer.getYP = =>
  return self.y
Layer.getZP = =>
  return self.z
Layer.getWidth = =>
  return self.width_pLayer
Layer.getHeight = =>
  return self.height_pLayer
Layer.getDepth = =>
  return 0
Layer.setVisible = (visible) =>
  self.visible_pLayer = visible
  return
Layer.isVisible = =>
  return self.visible_pLayer
Layer.paint = (graphics) =>
  commonStrings = CommonStrings.getInstance()
  canvasStrings = CanvasStrings.getInstance()
  self.logUtil\putF(commonStrings.NOT_IMPLEMENTED, self, canvasStrings.PAINT)
  return
Layer.setLayerWidth = (width) =>
  if width < 0
    error(require('java.lang.IllegalArgumentException').new(), 0)
  self.width_pLayer = width
  return
Layer.setLayerHeight = (height) =>
  if height < 0
    error(require('java.lang.IllegalArgumentException').new(), 0)
  self.height_pLayer = height
  return
Layer.toStringAppend = (stringBuffer) =>
  return
Layer.ID = SmallIntegerSingletonFactory.getInstance()\getAt(0)
return Layer

