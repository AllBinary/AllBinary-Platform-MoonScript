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
CountedLayersHudPaintable.__index = CountedLayersHudPaintable
CountedLayersHudPaintable.className = 'CountedLayersHudPaintable'
CountedLayersHudPaintable.javaClassName = 'org.allbinary.game.part.CountedLayersHudPaintable'
CountedLayersHudPaintable.java_implements = ' PaintableInterface UpdateMyFontInterface '
CountedLayersHudPaintable.java_interfaces = ->
  return {PaintableInterface, UpdateMyFontInterface}
CountedLayersHudPaintable._init_fields = =>
  self.displayInfoSingleton_pCountedLayersHudPaintable = DisplayInfoSingleton.getInstance()
  if self.partInterfaceArray_pCountedLayersHudPaintable == nil
    self.partInterfaceArray_pCountedLayersHudPaintable = nil
  if self.countedTotalStringColor_pCountedLayersHudPaintable == nil
    self.countedTotalStringColor_pCountedLayersHudPaintable = 0
  if self.countedPartsBorder_pCountedLayersHudPaintable == nil
    self.countedPartsBorder_pCountedLayersHudPaintable = 0
  if self.startIndex_pCountedLayersHudPaintable == nil
    self.startIndex_pCountedLayersHudPaintable = 0
  if self.dropSize_pCountedLayersHudPaintable == nil
    self.dropSize_pCountedLayersHudPaintable = 0
  self.myFontProcessor_pCountedLayersHudPaintable = UpdateMyFontProcessor.new(self)
  if self.height_pCountedLayersHudPaintable == nil
    self.height_pCountedLayersHudPaintable = 0
  return
CountedLayersHudPaintable._jinit = (self, partInterfaceArray, dropSize, startIndex, countedTotalStringColor, countedPartsBorder) ->
  CountedLayersHudPaintable._init_fields(self)
  self.partInterfaceArray_pCountedLayersHudPaintable = partInterfaceArray
  self.startIndex_pCountedLayersHudPaintable = startIndex
  self.countedTotalStringColor_pCountedLayersHudPaintable = countedTotalStringColor
  self.countedPartsBorder_pCountedLayersHudPaintable = countedPartsBorder
  self.dropSize_pCountedLayersHudPaintable = dropSize
  return self
CountedLayersHudPaintable.new = (...) ->
  self = setmetatable({}, CountedLayersHudPaintable)
  CountedLayersHudPaintable._jinit(self, ...)
  return self
CountedLayersHudPaintable.updateMeasurement = (graphics) =>
  font = graphics\getFont()
  self.height_pCountedLayersHudPaintable = font\getHeight()
  if self.dropSize_pCountedLayersHudPaintable > font\getHeight()
    self.height_pCountedLayersHudPaintable = self.dropSize_pCountedLayersHudPaintable
  if rawequal(CountedLayersHudPaintable.XXStringWidth, 0)
    XXString = 'XX'
    CountedLayersHudPaintable.XXStringWidth = font\stringWidth(XXString)
  self.myFontProcessor_pCountedLayersHudPaintable = MyFontProcessor.getInstance()
  return
CountedLayersHudPaintable.paint = (graphics) =>
  self.myFontProcessor_pCountedLayersHudPaintable\process(graphics)
  lastWidth = self.displayInfoSingleton_pCountedLayersHudPaintable\getLastWidth()
  widthEdge = (((lastWidth - self.dropSize_pCountedLayersHudPaintable) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  size = (self.partInterfaceArray_pCountedLayersHudPaintable.n or (#self.partInterfaceArray_pCountedLayersHudPaintable))
  count = 0
  y = 0
  countedLayerInterfaceFactory = nil
  pickedUpLayerInterfaceFactoryInterface = nil
  layerInterface = nil
  charArray = nil
  for index = self.startIndex_pCountedLayersHudPaintable, size - 1
    countedLayerInterfaceFactory = self.partInterfaceArray_pCountedLayersHudPaintable[index + 1]
    if countedLayerInterfaceFactory\getTotal() > 0
      pickedUpLayerInterfaceFactoryInterface = countedLayerInterfaceFactory\getCountedPickedUpLayerInterfaceFactory()
      layerInterface = pickedUpLayerInterfaceFactoryInterface\getIconLayer()
      y = (((40 + (count * self.height_pCountedLayersHudPaintable)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      layerInterface\setPosition(widthEdge, y, layerInterface\getZP())
      layerInterface\paint(graphics)
      graphics\setColor(self.countedTotalStringColor_pCountedLayersHudPaintable)
      countedLayerInterfaceFactory\paint(graphics)
      charArray = countedLayerInterfaceFactory\getTotalString()
      graphics\drawChars(charArray, 0, (charArray.n or (#charArray)), (((widthEdge - countedLayerInterfaceFactory\getXOffset()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), y, 0)
      count = (((count + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  if count > 0
    graphics\setColor(self.countedPartsBorder_pCountedLayersHudPaintable)
    graphics\drawRect((((lastWidth - (CountedLayersHudPaintable.XXStringWidth + self.dropSize_pCountedLayersHudPaintable)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 40, (((CountedLayersHudPaintable.XXStringWidth + self.dropSize_pCountedLayersHudPaintable) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), ((((count * self.height_pCountedLayersHudPaintable) + 3) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  return
CountedLayersHudPaintable.paintThreed = (graphics) =>
  return
CountedLayersHudPaintable.XXStringWidth = 0
return CountedLayersHudPaintable

