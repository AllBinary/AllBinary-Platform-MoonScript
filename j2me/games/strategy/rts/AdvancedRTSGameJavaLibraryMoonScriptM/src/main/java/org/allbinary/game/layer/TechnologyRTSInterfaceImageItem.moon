-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2006 AllBinary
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
-- package org.allbinary.game.layer
TechnologyRTSInterfaceImageItem = {}
package.loaded['org.allbinary.game.layer.TechnologyRTSInterfaceImageItem'] = TechnologyRTSInterfaceImageItem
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
Image = java_lazy('javax.microedition.lcdui.Image')
NullImage = java_lazy('javax.microedition.lcdui.NullImage')
ABCustomImageItem = require('org.allbinary.graphics.form.item.ABCustomImageItem')
CharArrayFactory = java_lazy('org.allbinary.logic.java.character.CharArrayFactory')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
MyFontProcessor = java_lazy('org.allbinary.graphics.font.MyFontProcessor')
UpdateMyFontInterface = java_lazy('org.allbinary.graphics.font.UpdateMyFontInterface')
UpdateMyFontProcessor = java_lazy('org.allbinary.graphics.font.UpdateMyFontProcessor')
PrimitiveLongUtil = java_lazy('org.allbinary.logic.math.PrimitiveLongUtil')
RTSInterface = java_lazy('org.allbinary.game.layer.RTSInterface')
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
local java_super_init
java_super_init = (base, self, ...) ->
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  typed = (self, ...) ->
    if test == nil or test(...)
      return override(self, ...)
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return override(self, ...)
    return inherited(self, ...)
  class_jm[mangled] = typed
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
local java_super
java_super = (class_jm, name, count) ->
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method != nil
      return method
    method = rawget(current, name)
    if method != nil and method != rawget(current, name .. '__jdispatcher')
      return method
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  return class_jm[name]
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
TechnologyRTSInterfaceImageItem.__index = TechnologyRTSInterfaceImageItem
TechnologyRTSInterfaceImageItem.className = 'TechnologyRTSInterfaceImageItem'
TechnologyRTSInterfaceImageItem.javaClassName = 'org.allbinary.game.layer.TechnologyRTSInterfaceImageItem'
setmetatable(TechnologyRTSInterfaceImageItem, {__index: ABCustomImageItem})
TechnologyRTSInterfaceImageItem.java_implements = ' UpdateMyFontInterface '
TechnologyRTSInterfaceImageItem.java_interfaces = ->
  return {UpdateMyFontInterface}
TechnologyRTSInterfaceImageItem._init_fields = =>
  if self.rtsInterface == nil
    self.rtsInterface = nil
  self.primitiveLongUtil = PrimitiveLongUtil.createPowerOfTen(10000)
  self.LEVEL = 'Level'
  self.COST = 'Cost'
  self.DOLLAR = '$'
  self.myFontProcessor = UpdateMyFontProcessor.new(self)
  self.costString = CharArrayFactory.getInstance()\getZeroCharArray()
  if self.costLength == nil
    self.costLength = 0
  self.levelString = CharArrayFactory.getInstance()\getZeroCharArray()
  if self.levelLength == nil
    self.levelLength = 0
  if self.adjustedCostLabelY == nil
    self.adjustedCostLabelY = 0
  if self.adjustedCostX == nil
    self.adjustedCostX = 0
  if self.adjustedCostY == nil
    self.adjustedCostY = 0
  if self.adjustedLevelX == nil
    self.adjustedLevelX = 0
  if self.adjustedLevelY == nil
    self.adjustedLevelY = 0
  return
TechnologyRTSInterfaceImageItem._jinit = (self, label, img, layout, altText, basicColor, rtsInterface) ->
  java_super_init(ABCustomImageItem, self, label, img, layout, altText, basicColor, 0)
  TechnologyRTSInterfaceImageItem._init_fields(self)
  self.rtsInterface = rtsInterface
  self\update()
  return self
TechnologyRTSInterfaceImageItem.new = (...) ->
  self = setmetatable({}, TechnologyRTSInterfaceImageItem)
  TechnologyRTSInterfaceImageItem._jinit(self, ...)
  return self
TechnologyRTSInterfaceImageItem.updateMeasurement = (graphics) =>
  font = graphics\getFont()
  fontHeight = font\getHeight()
  imageHeight = 0
  image = self\getImage()
  if not rawequal(image, NullImage.NULL_IMAGE)
    imageHeight = image\getHeight()
  self.adjustedCostLabelY = (-self.yOffset) + imageHeight - (3 * fontHeight)
  self.adjustedCostY = (-self.yOffset) + imageHeight - (2 * fontHeight)
  self.adjustedCostX = 2 + ((#self.DOLLAR) * (fontHeight - 1))
  self.adjustedLevelY = (-self.yOffset) + imageHeight - fontHeight
  self.adjustedLevelX = 2 + ((#self.LEVEL) * (fontHeight - 1))
  self.myFontProcessor = MyFontProcessor.getInstance()
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(TechnologyRTSInterfaceImageItem, 'updateMeasurement', 1, jm_fn_3)
TechnologyRTSInterfaceImageItem.getRtsInterface = =>
  return self.rtsInterface
java_overload(TechnologyRTSInterfaceImageItem, 'getRtsInterface', 0)
TechnologyRTSInterfaceImageItem.update = =>
  self.costString = self.primitiveLongUtil\getCharArray(self\getRtsInterface()\getUpgradeCost())
  self.levelString = self.primitiveLongUtil\getCharArray(self\getRtsInterface()\getLevel())
  return
java_overload(TechnologyRTSInterfaceImageItem, 'update', 0)
TechnologyRTSInterfaceImageItem.paintXY = (graphics, x, y) =>
  self.myFontProcessor\process(graphics)
  java_super(ABCustomImageItem, 'paintXY', 3)(self, graphics, x, y)
  xa = x + 2
  graphics\drawString(self.COST, xa, y + self.adjustedCostLabelY, 0)
  graphics\drawString(self.DOLLAR, xa, y + self.adjustedCostY, 0)
  graphics\drawChars(self.costString, 0, self.costLength, x + self.adjustedCostX, y + self.adjustedCostY, 0)
  graphics\drawString(self.LEVEL, xa, y + self.adjustedLevelY, 0)
  graphics\drawChars(self.levelString, 0, self.levelLength, x + self.adjustedLevelX, y + self.adjustedLevelY, 0)
  return
do
  jm_fn_4 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(TechnologyRTSInterfaceImageItem, 'paintXY', 3, jm_fn_4)
return TechnologyRTSInterfaceImageItem

