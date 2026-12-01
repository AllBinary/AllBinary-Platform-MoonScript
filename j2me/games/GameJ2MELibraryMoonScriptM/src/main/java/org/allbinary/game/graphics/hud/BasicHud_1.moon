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
  self.displayInfo = DisplayInfoSingleton.getInstance()
  self.updateMyFontProcessor = UpdateMyFontProcessor.new(self)
  self.myFontProcessor = self.updateMyFontProcessor
  if self.location == nil
    self.location = 0
  if self.direction == nil
    self.direction = 0
  if self.bufferZone == nil
    self.bufferZone = 0
  self.hudGraphicsPosition = HudGraphicsPosition.NULL_HUD_GRAPHICS_POSITION
  if self.x == nil
    self.x = 0
  if self.y == nil
    self.y = 0
  self.basicColor = BasicColorFactory.getInstance().BLACK
  if self.color == nil
    self.color = 0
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
  self.color = require('allbinary_java').number_value(basicColor, 'intValue')
  return self
BasicHud_1.new = (...) ->
  self = setmetatable({}, BasicHud_1)
  BasicHud_1._jinit(self, ...)
  return self
BasicHud_1.updateMeasurement = (graphics) =>
  jm_fn_3 = ->
    self.hudGraphicsPosition = self\getHudGraphicsPositionWH(self.displayInfo\getLastWidth(), self.displayInfo\getLastHeight(), self.updateMaxWidth, self.updateMaxHeight)
    self.x = self.hudGraphicsPosition\getPoint()\getX()
    self\setY(self.hudGraphicsPosition\getPoint()\getY())
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    self.logUtil\put(commonStrings.EXCEPTION, self, self.canvasStrings.ON_DISPLAY_CHANGE_EVENT, e)
  self.myFontProcessor = MyFontProcessor.getInstance()
  return
BasicHud_1.getLocation = =>
  return self.location
BasicHud_1.getDirection = =>
  return self.direction
BasicHud_1.getHudGraphicsPositionWH = (width, height, maxWidth, maxHeight) =>
  x = 0
  y = 0
  anchor = 0
  basicHudFactory = BasicHudFactory.getInstance()
  if rawequal(basicHudFactory.BOTTOMLEFT, self\getLocation())
    x = self.bufferZone + 2
    y = height - maxHeight - self.bufferZone
    anchor = Graphics.BOTTOM & Graphics.LEFT
  elseif rawequal(basicHudFactory.BOTTOMRIGHT, self\getLocation())
    x = width - maxWidth
    y = height - maxHeight - self.bufferZone
    anchor = Graphics.BOTTOM & Graphics.RIGHT
  elseif rawequal(basicHudFactory.TOPLEFT, self\getLocation())
    x = self.bufferZone + 2
    y = self.bufferZone + 5
    anchor = Anchor.TOP_LEFT
  elseif rawequal(basicHudFactory.TOPRIGHT, self\getLocation())
    x = width - maxWidth
    y = self.bufferZone + 5
    anchor = Graphics.TOP & Graphics.RIGHT
  elseif rawequal(basicHudFactory.TOPCENTER, self\getLocation())
    x = (java_idiv((width - maxWidth), 2))
    y = self.bufferZone + 5
    anchor = Graphics.TOP & Graphics.HCENTER
  elseif rawequal(basicHudFactory.BOTTOMCENTER, self\getLocation())
    x = (java_idiv((width - maxWidth), 2))
    y = height - maxHeight - self.bufferZone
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
  self.myFontProcessor = self.updateMyFontProcessor
  return
BasicHud_1.getPoint = (x, y) =>
  return PointFactory.getInstance()\createXY(x, y)
BasicHud_1.getBufferZone = =>
  return self.bufferZone
BasicHud_1.setBufferZone = (bufferZone) =>
  self.bufferZone = bufferZone
  return
BasicHud_1.setLocation = (location) =>
  self.location = location
  return
BasicHud_1.setDirection = (direction) =>
  self.direction = direction
  return
BasicHud_1.getHudGraphicsPosition = =>
  return self.hudGraphicsPosition
BasicHud_1.getColor = =>
  return self.color
BasicHud_1.getX = =>
  return self.x
BasicHud_1.setX = (x) =>
  self.x = x
  return
BasicHud_1.setBasicColorP = (basicColor) =>
  self.basicColor = basicColor
  return
BasicHud_1.getBasicColorP = =>
  return self.basicColor
BasicHud_1.setY = (y) =>
  self.y = y
  return
BasicHud_1.getY = =>
  return self.y
BasicHud_1.paintSSO = (graphics, string_, string2, offset) =>
  self.myFontProcessor\process(graphics)
  self.basicSetColorUtil\setBasicColorP(graphics, self\getBasicColorP())
  graphics\drawString(string_, self.x, self\getY(), self.hudGraphicsPosition\getAnchor())
  graphics\drawString(string2, self.x + offset, self\getY(), self.hudGraphicsPosition\getAnchor())
  return
BasicHud_1.paintSSOO = (graphics, string_, string2, offset, offset2) =>
  self.myFontProcessor\process(graphics)
  graphics\setColor(self\getColor())
  graphics\drawString(string_, self.x + offset, self\getY(), self.hudGraphicsPosition\getAnchor())
  graphics\drawString(string2, self.x + offset2, self\getY(), self.hudGraphicsPosition\getAnchor())
  return
BasicHud_1.paintDXY = (graphics, charArray, offset, len, charArray2, offset2, len2, xOffset, xOffset2) =>
  self.myFontProcessor\process(graphics)
  self.basicSetColorUtil\setBasicColorP(graphics, self\getBasicColorP())
  y = self\getY()
  graphics\drawChars(charArray, offset, len, self.x + xOffset, y, self.hudGraphicsPosition\getAnchor())
  graphics\drawChars(charArray2, offset2, len2, self.x + xOffset2, y, self.hudGraphicsPosition\getAnchor())
  return
BasicHud_1.paintDX = (graphics, charArray, offset, len, charArray2, offset2, len2, xOffset) =>
  self.myFontProcessor\process(graphics)
  self.basicSetColorUtil\setBasicColorP(graphics, self\getBasicColorP())
  y = self\getY()
  graphics\drawChars(charArray, offset, len, self.x, y, self.hudGraphicsPosition\getAnchor())
  graphics\drawChars(charArray2, offset2, len2, self.x + xOffset, y, self.hudGraphicsPosition\getAnchor())
  return
BasicHud_1.paintOffsetAndLength = (graphics, charArray, offset, len) =>
  self.myFontProcessor\process(graphics)
  self.basicSetColorUtil\setBasicColorP(graphics, self\getBasicColorP())
  y = self\getY()
  graphics\drawChars(charArray, offset, len, self.x, y, self.hudGraphicsPosition\getAnchor())
  return
BasicHud_1.paintString = (graphics, string_) =>
  self.myFontProcessor\process(graphics)
  self.basicSetColorUtil\setBasicColorP(graphics, self\getBasicColorP())
  y = self\getY() + self.offsetY
  graphics\drawString(string_, self.x, y, self.hudGraphicsPosition\getAnchor())
  return
return BasicHud_1

