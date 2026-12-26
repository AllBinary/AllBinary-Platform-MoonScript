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
-- package org.allbinary.game.graphics.hud
BasicHud_1 = {}
package.loaded['org.allbinary.game.graphics.hud.BasicHud_1'] = BasicHud_1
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
Anchor = java_lazy('org.allbinary.graphics.Anchor')
GPoint = java_lazy('org.allbinary.graphics.GPoint')
PointFactory = java_lazy('org.allbinary.graphics.PointFactory')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
BasicColorSetUtil = java_lazy('org.allbinary.graphics.color.BasicColorSetUtil')
CanvasStrings = java_lazy('org.allbinary.graphics.displayable.CanvasStrings')
DisplayInfoSingleton = java_lazy('org.allbinary.graphics.displayable.DisplayInfoSingleton')
DisplayChangeEvent = java_lazy('org.allbinary.graphics.displayable.event.DisplayChangeEvent')
MyFontProcessor = java_lazy('org.allbinary.graphics.font.MyFontProcessor')
UpdateMyFontInterface = java_lazy('org.allbinary.graphics.font.UpdateMyFontInterface')
UpdateMyFontProcessor = java_lazy('org.allbinary.graphics.font.UpdateMyFontProcessor')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
EventStrings = java_lazy('org.allbinary.logic.util.event.EventStrings')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicHudFactory = java_lazy('org.allbinary.game.graphics.hud.BasicHudFactory')
HudGraphicsPosition = java_lazy('org.allbinary.game.graphics.hud.HudGraphicsPosition')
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
BasicHud_1.__index = BasicHud_1
BasicHud_1.className = 'BasicHud_1'
BasicHud_1.javaClassName = 'org.allbinary.game.graphics.hud.BasicHud_1'
BasicHud_1.java_implements = ' UpdateMyFontInterface '
BasicHud_1.java_interfaces = ->
  return {UpdateMyFontInterface}
BasicHud_1._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.canvasStrings = CanvasStrings.getInstance()
  self.basicSetColorUtil = BasicColorSetUtil.getInstance()
  self.displayInfo_pBasicHud_1 = DisplayInfoSingleton.getInstance()
  self.updateMyFontProcessor_pBasicHud_1 = UpdateMyFontProcessor.new(self)
  self.myFontProcessor_pBasicHud_1 = self.updateMyFontProcessor_pBasicHud_1
  if self.location_pBasicHud_1 == nil
    self.location_pBasicHud_1 = 0
  if self.direction_pBasicHud_1 == nil
    self.direction_pBasicHud_1 = 0
  if self.bufferZone_pBasicHud_1 == nil
    self.bufferZone_pBasicHud_1 = 0
  self.hudGraphicsPosition_pBasicHud_1 = HudGraphicsPosition.NULL_HUD_GRAPHICS_POSITION
  if self.x_pBasicHud_1 == nil
    self.x_pBasicHud_1 = 0
  if self.y_pBasicHud_1 == nil
    self.y_pBasicHud_1 = 0
  self.basicColor_pBasicHud_1 = BasicColorFactory.getInstance().BLACK
  if self.color_pBasicHud_1 == nil
    self.color_pBasicHud_1 = 0
  if self.updateMaxWidth == nil
    self.updateMaxWidth = 0
  if self.updateMaxHeight == nil
    self.updateMaxHeight = 0
  if self.offsetY == nil
    self.offsetY = 0
  return
BasicHud_1._jinit = (self, location, direction, bufferZone, basicColor) ->
  BasicHud_1._init_fields(self)
  self\setLocation(location)
  self\setDirection(direction)
  self\setBufferZone(bufferZone)
  self\onDisplayChangeEvent(DisplayInfoSingleton.getInstance().displayChangeEvent)
  self\setBasicColorP(basicColor)
  self.color_pBasicHud_1 = require('allbinary_java').number_value(basicColor, 'intValue')
  return self
BasicHud_1.new = (...) ->
  self = setmetatable({}, BasicHud_1)
  BasicHud_1._jinit(self, ...)
  return self
BasicHud_1.updateMeasurement = (graphics) =>
  jm_fn_3 = ->
    self.hudGraphicsPosition_pBasicHud_1 = self\getHudGraphicsPositionWH(self.displayInfo_pBasicHud_1\getLastWidth(), self.displayInfo_pBasicHud_1\getLastHeight(), self.updateMaxWidth, self.updateMaxHeight)
    self.x_pBasicHud_1 = self.hudGraphicsPosition_pBasicHud_1\getPoint()\getX()
    self\setY(self.hudGraphicsPosition_pBasicHud_1\getPoint()\getY())
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      commonStrings = CommonStrings.getInstance()
      self.logUtil\put(commonStrings.EXCEPTION, self, self.canvasStrings.ON_DISPLAY_CHANGE_EVENT, e)
  if not try_ok
    error(try_error, 0)
  self.myFontProcessor_pBasicHud_1 = MyFontProcessor.getInstance()
  return
BasicHud_1.getLocation = =>
  return self.location_pBasicHud_1
BasicHud_1.getDirection = =>
  return self.direction_pBasicHud_1
BasicHud_1.getHudGraphicsPositionWH = (width, height, maxWidth, maxHeight) =>
  x = 0
  y = 0
  anchor = 0
  basicHudFactory = BasicHudFactory.getInstance()
  if rawequal(basicHudFactory.BOTTOMLEFT, self\getLocation())
    x = (((self.bufferZone_pBasicHud_1 + 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    y = (((height - maxHeight - self.bufferZone_pBasicHud_1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    anchor = Graphics.BOTTOM & Graphics.LEFT
  elseif rawequal(basicHudFactory.BOTTOMRIGHT, self\getLocation())
    x = (((width - maxWidth) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    y = (((height - maxHeight - self.bufferZone_pBasicHud_1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    anchor = Graphics.BOTTOM & Graphics.RIGHT
  elseif rawequal(basicHudFactory.TOPLEFT, self\getLocation())
    x = (((self.bufferZone_pBasicHud_1 + 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    y = (((self.bufferZone_pBasicHud_1 + 5) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    anchor = Anchor.TOP_LEFT
  elseif rawequal(basicHudFactory.TOPRIGHT, self\getLocation())
    x = (((width - maxWidth) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    y = (((self.bufferZone_pBasicHud_1 + 5) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    anchor = Graphics.TOP & Graphics.RIGHT
  elseif rawequal(basicHudFactory.TOPCENTER, self\getLocation())
    x = (java_idiv(((((width - maxWidth) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 2))
    y = (((self.bufferZone_pBasicHud_1 + 5) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    anchor = Graphics.TOP & Graphics.HCENTER
  elseif rawequal(basicHudFactory.BOTTOMCENTER, self\getLocation())
    x = (java_idiv(((((width - maxWidth) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 2))
    y = (((height - maxHeight - self.bufferZone_pBasicHud_1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    anchor = Graphics.BOTTOM & Graphics.HCENTER
  elseif rawequal(basicHudFactory.ABSOLUTE, self\getLocation())
    x = maxHeight
    y = maxWidth
    anchor = 0
  return HudGraphicsPosition.new(self\getPoint(x, y), anchor)
BasicHud_1.onEvent = (eventObject) =>
  ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
  return
BasicHud_1.onDisplayChangeEvent = (displayChangeEvent) =>
  self.myFontProcessor_pBasicHud_1 = self.updateMyFontProcessor_pBasicHud_1
  return
BasicHud_1.getPoint = (x, y) =>
  return PointFactory.getInstance()\createXY(x, y)
BasicHud_1.getBufferZone = =>
  return self.bufferZone_pBasicHud_1
BasicHud_1.setBufferZone = (bufferZone) =>
  self.bufferZone_pBasicHud_1 = bufferZone
  return
BasicHud_1.setLocation = (location) =>
  self.location_pBasicHud_1 = location
  return
BasicHud_1.setDirection = (direction) =>
  self.direction_pBasicHud_1 = direction
  return
BasicHud_1.getHudGraphicsPosition = =>
  return self.hudGraphicsPosition_pBasicHud_1
BasicHud_1.getColor = =>
  return self.color_pBasicHud_1
BasicHud_1.getX = =>
  return self.x_pBasicHud_1
BasicHud_1.setX = (x) =>
  self.x_pBasicHud_1 = x
  return
BasicHud_1.setBasicColorP = (basicColor) =>
  self.basicColor_pBasicHud_1 = basicColor
  return
BasicHud_1.getBasicColorP = =>
  return self.basicColor_pBasicHud_1
BasicHud_1.setY = (y) =>
  self.y_pBasicHud_1 = y
  return
BasicHud_1.getY = =>
  return self.y_pBasicHud_1
BasicHud_1.paintSSO = (graphics, string_, string2, offset) =>
  self.myFontProcessor_pBasicHud_1\process(graphics)
  self.basicSetColorUtil\setBasicColorP(graphics, self\getBasicColorP())
  graphics\drawString(string_, self.x_pBasicHud_1, self\getY(), self.hudGraphicsPosition_pBasicHud_1\getAnchor())
  graphics\drawString(string2, (((self.x_pBasicHud_1 + offset) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self\getY(), self.hudGraphicsPosition_pBasicHud_1\getAnchor())
  return
BasicHud_1.paintSSOO = (graphics, string_, string2, offset, offset2) =>
  self.myFontProcessor_pBasicHud_1\process(graphics)
  graphics\setColor(self\getColor())
  graphics\drawString(string_, (((self.x_pBasicHud_1 + offset) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self\getY(), self.hudGraphicsPosition_pBasicHud_1\getAnchor())
  graphics\drawString(string2, (((self.x_pBasicHud_1 + offset2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self\getY(), self.hudGraphicsPosition_pBasicHud_1\getAnchor())
  return
BasicHud_1.paintDXY = (graphics, charArray, offset, len, charArray2, offset2, len2, xOffset, xOffset2) =>
  self.myFontProcessor_pBasicHud_1\process(graphics)
  self.basicSetColorUtil\setBasicColorP(graphics, self\getBasicColorP())
  y = self\getY()
  graphics\drawChars(charArray, offset, len, (((self.x_pBasicHud_1 + xOffset) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), y, self.hudGraphicsPosition_pBasicHud_1\getAnchor())
  graphics\drawChars(charArray2, offset2, len2, (((self.x_pBasicHud_1 + xOffset2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), y, self.hudGraphicsPosition_pBasicHud_1\getAnchor())
  return
BasicHud_1.paintDX = (graphics, charArray, offset, len, charArray2, offset2, len2, xOffset) =>
  self.myFontProcessor_pBasicHud_1\process(graphics)
  self.basicSetColorUtil\setBasicColorP(graphics, self\getBasicColorP())
  y = self\getY()
  graphics\drawChars(charArray, offset, len, self.x_pBasicHud_1, y, self.hudGraphicsPosition_pBasicHud_1\getAnchor())
  graphics\drawChars(charArray2, offset2, len2, (((self.x_pBasicHud_1 + xOffset) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), y, self.hudGraphicsPosition_pBasicHud_1\getAnchor())
  return
BasicHud_1.paintOffsetAndLength = (graphics, charArray, offset, len) =>
  self.myFontProcessor_pBasicHud_1\process(graphics)
  self.basicSetColorUtil\setBasicColorP(graphics, self\getBasicColorP())
  y = self\getY()
  graphics\drawChars(charArray, offset, len, self.x_pBasicHud_1, y, self.hudGraphicsPosition_pBasicHud_1\getAnchor())
  return
BasicHud_1.paintString = (graphics, string_) =>
  self.myFontProcessor_pBasicHud_1\process(graphics)
  self.basicSetColorUtil\setBasicColorP(graphics, self\getBasicColorP())
  y = (((self\getY() + self.offsetY) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  graphics\drawString(string_, self.x_pBasicHud_1, y, self.hudGraphicsPosition_pBasicHud_1\getAnchor())
  return
return BasicHud_1

