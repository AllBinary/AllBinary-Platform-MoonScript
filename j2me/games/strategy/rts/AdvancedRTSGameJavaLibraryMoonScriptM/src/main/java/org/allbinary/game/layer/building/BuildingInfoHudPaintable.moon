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
-- package org.allbinary.game.layer.building
BuildingInfoHudPaintable = {}
package.loaded['org.allbinary.game.layer.building.BuildingInfoHudPaintable'] = BuildingInfoHudPaintable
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
NumberStringHud = require('org.allbinary.game.ag.layer.hud.basic.NumberStringHud')
NumberStringHudFactory = java_lazy('org.allbinary.game.ag.layer.hud.basic.NumberStringHudFactory')
SelectionHudPaintable = require('org.allbinary.game.layer.SelectionHudPaintable')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
BasicHudFactory = java_lazy('org.allbinary.game.graphics.hud.BasicHudFactory')
NullPathFindingLayer = java_lazy('org.allbinary.game.layer.NullPathFindingLayer')
PathFindingLayerInterface = java_lazy('org.allbinary.game.layer.PathFindingLayerInterface')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
MyFontProcessor = java_lazy('org.allbinary.graphics.font.MyFontProcessor')
MathUtil = java_lazy('org.allbinary.logic.math.MathUtil')
BuildingLayer = java_lazy('org.allbinary.game.layer.building.BuildingLayer')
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
BuildingInfoHudPaintable.__index = BuildingInfoHudPaintable
BuildingInfoHudPaintable.className = 'BuildingInfoHudPaintable'
BuildingInfoHudPaintable.javaClassName = 'org.allbinary.game.layer.building.BuildingInfoHudPaintable'
setmetatable(BuildingInfoHudPaintable, {__index: SelectionHudPaintable})
BuildingNumberHud = {}
BuildingNumberHud.__index = BuildingNumberHud
BuildingNumberHud.className = 'BuildingNumberHud'
BuildingNumberHud.javaClassName = 'org.allbinary.game.layer.building.BuildingInfoHudPaintable$BuildingNumberHud'
setmetatable(BuildingNumberHud, {__index: NumberStringHud})
BuildingInfoHudPaintable.BuildingNumberHud = BuildingNumberHud
BuildingNumberHud._init_fields = =>
  if self.baseTextX == nil
    self.baseTextX = 0
  if self.baseY == nil
    self.baseY = 0
  if self.row == nil
    self.row = 0
  if self.prefixLength == nil
    self.prefixLength = 0
  if self.positionBeforeMeasurement == nil
    self.positionBeforeMeasurement = false
  return
BuildingNumberHud._jinit = (self, label, maximum, basicHudFactory, basicColor, baseTextX, baseY, row, prefixLength, positionBeforeMeasurement) ->
  java_super_init(NumberStringHud, self, label, maximum, basicHudFactory.ABSOLUTE, basicHudFactory.HORIZONTAL, 0, basicColor)
  BuildingNumberHud._init_fields(self)
  self.baseTextX = baseTextX
  self.baseY = baseY
  self.row = row
  self.prefixLength = prefixLength
  self.positionBeforeMeasurement = positionBeforeMeasurement
  return self
BuildingNumberHud.new = (...) ->
  self = setmetatable({}, BuildingNumberHud)
  BuildingNumberHud._jinit(self, ...)
  return self
BuildingNumberHud.updateMeasurement = (graphics) =>
  if not (self.positionBeforeMeasurement)
    java_super(NumberStringHud, 'updateMeasurement', 1)(self, graphics)
  font = graphics\getFont()
  self.updateMaxWidth = self.baseTextX + self.prefixLength * font\getHeight()
  self.updateMaxHeight = self.baseY + self.row * font\getHeight()
  if self.positionBeforeMeasurement
    java_super(NumberStringHud, 'updateMeasurement', 1)(self, graphics)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(BuildingNumberHud, 'updateMeasurement', 1, jm_fn_3)
BuildingInfoHudPaintable._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.HEALTH = 'Health:'
  if self.productivityHud == nil
    self.productivityHud = nil
  if self.efficiencyHud == nil
    self.efficiencyHud = nil
  if self.healthHud == nil
    self.healthHud = nil
  if self.maxHealthHud == nil
    self.maxHealthHud = nil
  self.rtsLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYER
  self.currentHealth = 0
  return
BuildingInfoHudPaintable.getInstance = ->
  return BuildingInfoHudPaintable.instance_f
BuildingInfoHudPaintable._jinit = (self) ->
  java_super_init(SelectionHudPaintable, self)
  BuildingInfoHudPaintable._init_fields(self)
  numberStringHudFactory = NumberStringHudFactory.getInstance()
  productivityHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD
  efficiencyHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD
  healthHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD
  maxHealthHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD
  jm_fn_4 = ->
    basicHudFactory = BasicHudFactory.getInstance()
    basicColor = self\getBasicColorP()
    textX = self.textX
    y = self.y
    productivityHud = BuildingNumberHud.new('Productivity:', 999, basicHudFactory, basicColor, textX, y, 1, 0, true)
    efficiencyHud = BuildingNumberHud.new('Efficiency:', 999, basicHudFactory, basicColor, textX, y, 2, 0, false)
    healthHud = BuildingNumberHud.new(self.HEALTH, 99999, basicHudFactory, basicColor, textX, y, 3, 0, true)
    maxHealthHud = BuildingNumberHud.new('/ ', 99999, basicHudFactory, basicColor, textX, y, 3, (#self.HEALTH) + 1, false)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.CONSTRUCTOR, e)
  self.productivityHud = productivityHud
  self.efficiencyHud = efficiencyHud
  self.healthHud = healthHud
  self.maxHealthHud = maxHealthHud
  return self
BuildingInfoHudPaintable.new = (...) ->
  self = setmetatable({}, BuildingInfoHudPaintable)
  BuildingInfoHudPaintable._jinit(self, ...)
  return self
BuildingInfoHudPaintable.updateMeasurement = (graphics) =>
  font = graphics\getFont()
  totalLength = (#self.HEALTH) + MathUtil.getInstance()\getTotalDigits(self.currentHealth)
  self.maxHealthHud\setX(self.textX + MyFontProcessor.defaultStringWidth(font, totalLength))
  self.myFontProcessor = MyFontProcessor.getInstance()
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(BuildingInfoHudPaintable, 'updateMeasurement', 1, jm_fn_5)
BuildingInfoHudPaintable.setBasicColorP = (basicColor) =>
  java_super(SelectionHudPaintable, 'setBasicColorP', 1)(self, basicColor)
  self.productivityHud\setBasicColorP(basicColor)
  self.efficiencyHud\setBasicColorP(basicColor)
  self.healthHud\setBasicColorP(basicColor)
  self.maxHealthHud\setBasicColorP(basicColor)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicColor'))
  java_overload(BuildingInfoHudPaintable, 'setBasicColorP', 1, jm_fn_6)
BuildingInfoHudPaintable.paint = (graphics) =>
  java_super(SelectionHudPaintable, 'paint', 1)(self, graphics)
  self.myFontProcessor\process(graphics)
  self.productivityHud\paint(graphics)
  self.efficiencyHud\paint(graphics)
  self.healthHud\paint(graphics)
  self.maxHealthHud\paint(graphics)
  self\getAnimationInterface()\paintXY(graphics, self.imageX, self.y)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(BuildingInfoHudPaintable, 'paint', 1, jm_fn_7)
BuildingInfoHudPaintable.updateSelectionInfo = =>
  buildingLayer = self.rtsLayer
  self\setName(buildingLayer\getName())
  self\setAnimationInterface(buildingLayer\getVerticleBuildAnimationInterface())
  self.productivityHud\set(buildingLayer\getProductivity())
  self.efficiencyHud\set(buildingLayer\getEfficiency() / 100)
  self.currentHealth = buildingLayer\getHealthInterface()\getHealth()
  self.healthHud\set(self.currentHealth)
  self.myFontProcessor = self.updateMyFontProcessor
  self.maxHealthHud\set(buildingLayer\getHealthInterface()\getMaxHealth())
  return
java_overload(BuildingInfoHudPaintable, 'updateSelectionInfo', 0)
BuildingInfoHudPaintable.setRtsLayer = (rtsLayer) =>
  self.rtsLayer = rtsLayer
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface'))
  java_overload(BuildingInfoHudPaintable, 'setRtsLayer', 1, jm_fn_8)
BuildingInfoHudPaintable.instance_f = BuildingInfoHudPaintable.new()
return BuildingInfoHudPaintable

