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
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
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
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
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
java_super_found = setmetatable({}, {__mode: 'k'})
local java_super
java_super = (class_jm, name, count) ->
  byName = java_super_found[class_jm]
  byCount = byName and byName[name]
  found = byCount and byCount[count]
  if found != nil
    return found
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method == nil
      method = rawget(current, name)
      if method != nil and method == rawget(current, name .. '__jdispatcher')
        method = nil
    if method != nil
      found = method
      break
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  if found == nil
    return class_jm[name]
  if byName == nil
    byName = {}
    java_super_found[class_jm] = byName
  if byCount == nil
    byCount = {}
    byName[name] = byCount
  byCount[count] = found
  return found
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
  if self.baseTextX_pBuildingNumberHud == nil
    self.baseTextX_pBuildingNumberHud = 0
  if self.baseY_pBuildingNumberHud == nil
    self.baseY_pBuildingNumberHud = 0
  if self.row_pBuildingNumberHud == nil
    self.row_pBuildingNumberHud = 0
  if self.prefixLength_pBuildingNumberHud == nil
    self.prefixLength_pBuildingNumberHud = 0
  if self.positionBeforeMeasurement_pBuildingNumberHud == nil
    self.positionBeforeMeasurement_pBuildingNumberHud = false
  return
BuildingNumberHud._jinit = (self, label, maximum, basicHudFactory, basicColor, baseTextX, baseY, row, prefixLength, positionBeforeMeasurement) ->
  java_super_init(NumberStringHud, self, label, maximum, basicHudFactory.ABSOLUTE, basicHudFactory.HORIZONTAL, 0, basicColor)
  BuildingNumberHud._init_fields(self)
  self.baseTextX_pBuildingNumberHud = baseTextX
  self.baseY_pBuildingNumberHud = baseY
  self.row_pBuildingNumberHud = row
  self.prefixLength_pBuildingNumberHud = prefixLength
  self.positionBeforeMeasurement_pBuildingNumberHud = positionBeforeMeasurement
  return self
BuildingNumberHud.new = (...) ->
  self = setmetatable({}, BuildingNumberHud)
  BuildingNumberHud._jinit(self, ...)
  return self
BuildingNumberHud.updateMeasurement = (graphics) =>
  if not (self.positionBeforeMeasurement_pBuildingNumberHud)
    java_super(NumberStringHud, 'updateMeasurement', 1)(self, graphics)
  font = graphics\getFont()
  self.updateMaxWidth = (((self.baseTextX_pBuildingNumberHud + self.prefixLength_pBuildingNumberHud * font\getHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.updateMaxHeight = (((self.baseY_pBuildingNumberHud + self.row_pBuildingNumberHud * font\getHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  if self.positionBeforeMeasurement_pBuildingNumberHud
    java_super(NumberStringHud, 'updateMeasurement', 1)(self, graphics)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(BuildingNumberHud, 'updateMeasurement', 1, jm_fn_3, 'ClassOrInterfaceType:Graphics')
BuildingInfoHudPaintable._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.HEALTH_pBuildingInfoHudPaintable = 'Health:'
  if self.productivityHud_pBuildingInfoHudPaintable == nil
    self.productivityHud_pBuildingInfoHudPaintable = nil
  if self.efficiencyHud_pBuildingInfoHudPaintable == nil
    self.efficiencyHud_pBuildingInfoHudPaintable = nil
  if self.healthHud_pBuildingInfoHudPaintable == nil
    self.healthHud_pBuildingInfoHudPaintable = nil
  if self.maxHealthHud_pBuildingInfoHudPaintable == nil
    self.maxHealthHud_pBuildingInfoHudPaintable = nil
  self.rtsLayer_pBuildingInfoHudPaintable = NullPathFindingLayer.NULL_PATH_FINDING_LAYER
  self.currentHealth_pBuildingInfoHudPaintable = 0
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
    healthHud = BuildingNumberHud.new(self.HEALTH_pBuildingInfoHudPaintable, 99999, basicHudFactory, basicColor, textX, y, 3, 0, true)
    maxHealthHud = BuildingNumberHud.new('/ ', 99999, basicHudFactory, basicColor, textX, y, 3, ((((#self.HEALTH_pBuildingInfoHudPaintable) + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), false)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      commonStrings = CommonStrings.getInstance()
      self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.CONSTRUCTOR, e)
  if not try_ok
    error(try_error, 0)
  self.productivityHud_pBuildingInfoHudPaintable = productivityHud
  self.efficiencyHud_pBuildingInfoHudPaintable = efficiencyHud
  self.healthHud_pBuildingInfoHudPaintable = healthHud
  self.maxHealthHud_pBuildingInfoHudPaintable = maxHealthHud
  return self
BuildingInfoHudPaintable.new = (...) ->
  self = setmetatable({}, BuildingInfoHudPaintable)
  BuildingInfoHudPaintable._jinit(self, ...)
  return self
BuildingInfoHudPaintable.updateMeasurement = (graphics) =>
  font = graphics\getFont()
  totalLength = ((((#self.HEALTH_pBuildingInfoHudPaintable) + MathUtil.getInstance()\getTotalDigits(self.currentHealth_pBuildingInfoHudPaintable)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.maxHealthHud_pBuildingInfoHudPaintable\setX(self.textX + MyFontProcessor.defaultStringWidth(font, totalLength))
  self.myFontProcessor = MyFontProcessor.getInstance()
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(BuildingInfoHudPaintable, 'updateMeasurement', 1, jm_fn_5, 'ClassOrInterfaceType:Graphics')
BuildingInfoHudPaintable.setBasicColorP = (basicColor) =>
  java_super(SelectionHudPaintable, 'setBasicColorP', 1)(self, basicColor)
  self.productivityHud_pBuildingInfoHudPaintable\setBasicColorP(basicColor)
  self.efficiencyHud_pBuildingInfoHudPaintable\setBasicColorP(basicColor)
  self.healthHud_pBuildingInfoHudPaintable\setBasicColorP(basicColor)
  self.maxHealthHud_pBuildingInfoHudPaintable\setBasicColorP(basicColor)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicColor'))
  java_overload(BuildingInfoHudPaintable, 'setBasicColorP', 1, jm_fn_6, 'ClassOrInterfaceType:BasicColor')
BuildingInfoHudPaintable.paint = (graphics) =>
  java_super(SelectionHudPaintable, 'paint', 1)(self, graphics)
  self.myFontProcessor\process(graphics)
  self.productivityHud_pBuildingInfoHudPaintable\paint(graphics)
  self.efficiencyHud_pBuildingInfoHudPaintable\paint(graphics)
  self.healthHud_pBuildingInfoHudPaintable\paint(graphics)
  self.maxHealthHud_pBuildingInfoHudPaintable\paint(graphics)
  self\getAnimationInterface()\paintXY(graphics, self.imageX, self.y)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(BuildingInfoHudPaintable, 'paint', 1, jm_fn_7, 'ClassOrInterfaceType:Graphics')
BuildingInfoHudPaintable.updateSelectionInfo = =>
  buildingLayer = self.rtsLayer_pBuildingInfoHudPaintable
  self\setName(buildingLayer\getName())
  self\setAnimationInterface(buildingLayer\getVerticleBuildAnimationInterface())
  self.productivityHud_pBuildingInfoHudPaintable\set(buildingLayer\getProductivity())
  self.efficiencyHud_pBuildingInfoHudPaintable\set(java_idiv(buildingLayer\getEfficiency(), 100))
  self.currentHealth_pBuildingInfoHudPaintable = buildingLayer\getHealthInterface()\getHealth()
  self.healthHud_pBuildingInfoHudPaintable\set(self.currentHealth_pBuildingInfoHudPaintable)
  self.myFontProcessor = self.updateMyFontProcessor
  self.maxHealthHud_pBuildingInfoHudPaintable\set(buildingLayer\getHealthInterface()\getMaxHealth())
  return
java_overload(BuildingInfoHudPaintable, 'updateSelectionInfo', 0, nil, '')
BuildingInfoHudPaintable.setRtsLayer = (rtsLayer) =>
  self.rtsLayer_pBuildingInfoHudPaintable = rtsLayer
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface'))
  java_overload(BuildingInfoHudPaintable, 'setRtsLayer', 1, jm_fn_8, 'ClassOrInterfaceType:PathFindingLayerInterface')
BuildingInfoHudPaintable.instance_f = BuildingInfoHudPaintable.new()
return BuildingInfoHudPaintable

