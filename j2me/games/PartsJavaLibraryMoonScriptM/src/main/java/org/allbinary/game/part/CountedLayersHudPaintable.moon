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
-- package org.allbinary.game.part
CountedLayersHudPaintable = {}
package.loaded['org.allbinary.game.part.CountedLayersHudPaintable'] = CountedLayersHudPaintable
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
Font = java_lazy('javax.microedition.lcdui.Font')
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
PickedUpLayerInterfaceFactoryInterface = java_lazy('org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface')
DisplayInfoSingleton = java_lazy('org.allbinary.graphics.displayable.DisplayInfoSingleton')
MyFontProcessor = java_lazy('org.allbinary.graphics.font.MyFontProcessor')
UpdateMyFontInterface = java_lazy('org.allbinary.graphics.font.UpdateMyFontInterface')
UpdateMyFontProcessor = java_lazy('org.allbinary.graphics.font.UpdateMyFontProcessor')
PaintableInterface = java_lazy('org.allbinary.graphics.paint.PaintableInterface')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
CountedLayerInterfaceFactoryPart = java_lazy('org.allbinary.game.part.CountedLayerInterfaceFactoryPart')
PartInterface = java_lazy('org.allbinary.game.part.PartInterface')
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
CountedLayersHudPaintable.__index = CountedLayersHudPaintable
CountedLayersHudPaintable.className = 'CountedLayersHudPaintable'
CountedLayersHudPaintable.javaClassName = 'org.allbinary.game.part.CountedLayersHudPaintable'
CountedLayersHudPaintable.java_implements = ' PaintableInterface UpdateMyFontInterface '
CountedLayersHudPaintable.java_interfaces = ->
  return {PaintableInterface, UpdateMyFontInterface}
CountedLayersHudPaintable._init_fields = =>
  self.displayInfoSingleton = DisplayInfoSingleton.getInstance()
  if self.partInterfaceArray == nil
    self.partInterfaceArray = nil
  if self.countedTotalStringColor == nil
    self.countedTotalStringColor = 0
  if self.countedPartsBorder == nil
    self.countedPartsBorder = 0
  if self.startIndex == nil
    self.startIndex = 0
  if self.dropSize == nil
    self.dropSize = 0
  self.myFontProcessor = UpdateMyFontProcessor.new(self)
  if self.height == nil
    self.height = 0
  return
CountedLayersHudPaintable._jinit = (self, partInterfaceArray, dropSize, startIndex, countedTotalStringColor, countedPartsBorder) ->
  CountedLayersHudPaintable._init_fields(self)
  self.partInterfaceArray = partInterfaceArray
  self.startIndex = startIndex
  self.countedTotalStringColor = countedTotalStringColor
  self.countedPartsBorder = countedPartsBorder
  self.dropSize = dropSize
  return self
CountedLayersHudPaintable.new = (...) ->
  self = setmetatable({}, CountedLayersHudPaintable)
  CountedLayersHudPaintable._jinit(self, ...)
  return self
CountedLayersHudPaintable.updateMeasurement = (graphics) =>
  font = graphics\getFont()
  self.height = font\getHeight()
  if self.dropSize > font\getHeight()
    self.height = self.dropSize
  if rawequal(CountedLayersHudPaintable.XXStringWidth, 0)
    XXString = 'XX'
    CountedLayersHudPaintable.XXStringWidth = font\stringWidth(XXString)
  self.myFontProcessor = MyFontProcessor.getInstance()
  return
CountedLayersHudPaintable.paint = (graphics) =>
  self.myFontProcessor\process(graphics)
  lastWidth = self.displayInfoSingleton\getLastWidth()
  widthEdge = lastWidth - self.dropSize
  size = (self.partInterfaceArray.n or (#self.partInterfaceArray))
  count = 0
  y = 0
  countedLayerInterfaceFactory = nil
  pickedUpLayerInterfaceFactoryInterface = nil
  layerInterface = nil
  charArray = nil
  for index = self.startIndex, size - 1
    countedLayerInterfaceFactory = self.partInterfaceArray[index + 1]
    if countedLayerInterfaceFactory\getTotal() > 0
      pickedUpLayerInterfaceFactoryInterface = countedLayerInterfaceFactory\getCountedPickedUpLayerInterfaceFactory()
      layerInterface = pickedUpLayerInterfaceFactoryInterface\getIconLayer()
      y = 40 + (count * self.height)
      layerInterface\setPosition(widthEdge, y, layerInterface\getZP())
      layerInterface\paint(graphics)
      graphics\setColor(self.countedTotalStringColor)
      countedLayerInterfaceFactory\paint(graphics)
      charArray = countedLayerInterfaceFactory\getTotalString()
      graphics\drawChars(charArray, 0, (charArray.n or (#charArray)), widthEdge - countedLayerInterfaceFactory\getXOffset(), y, 0)
      count = count + 1
  if count > 0
    graphics\setColor(self.countedPartsBorder)
    graphics\drawRect(lastWidth - (CountedLayersHudPaintable.XXStringWidth + self.dropSize), 40, CountedLayersHudPaintable.XXStringWidth + self.dropSize, (count * self.height) + 3)
  return
CountedLayersHudPaintable.paintThreed = (graphics) =>
  return
CountedLayersHudPaintable.XXStringWidth = 0
return CountedLayersHudPaintable

