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
TechnologyRTSInterfaceImageItem.__index = TechnologyRTSInterfaceImageItem
TechnologyRTSInterfaceImageItem.className = 'TechnologyRTSInterfaceImageItem'
TechnologyRTSInterfaceImageItem.javaClassName = 'org.allbinary.game.layer.TechnologyRTSInterfaceImageItem'
setmetatable(TechnologyRTSInterfaceImageItem, {__index: ABCustomImageItem})
TechnologyRTSInterfaceImageItem.java_implements = ' UpdateMyFontInterface '
TechnologyRTSInterfaceImageItem.java_interfaces = ->
  return {UpdateMyFontInterface}
TechnologyRTSInterfaceImageItem._init_fields = =>
  if self.rtsInterface_pTechnologyRTSInterfaceImageItem == nil
    self.rtsInterface_pTechnologyRTSInterfaceImageItem = nil
  self.primitiveLongUtil_pTechnologyRTSInterfaceImageItem = PrimitiveLongUtil.createPowerOfTen(10000)
  self.LEVEL_pTechnologyRTSInterfaceImageItem = 'Level'
  self.COST_pTechnologyRTSInterfaceImageItem = 'Cost'
  self.DOLLAR_pTechnologyRTSInterfaceImageItem = '$'
  self.myFontProcessor_pTechnologyRTSInterfaceImageItem = UpdateMyFontProcessor.new(self)
  self.costString_pTechnologyRTSInterfaceImageItem = CharArrayFactory.getInstance()\getZeroCharArray()
  if self.costLength_pTechnologyRTSInterfaceImageItem == nil
    self.costLength_pTechnologyRTSInterfaceImageItem = 0
  self.levelString_pTechnologyRTSInterfaceImageItem = CharArrayFactory.getInstance()\getZeroCharArray()
  if self.levelLength_pTechnologyRTSInterfaceImageItem == nil
    self.levelLength_pTechnologyRTSInterfaceImageItem = 0
  if self.adjustedCostLabelY_pTechnologyRTSInterfaceImageItem == nil
    self.adjustedCostLabelY_pTechnologyRTSInterfaceImageItem = 0
  if self.adjustedCostX_pTechnologyRTSInterfaceImageItem == nil
    self.adjustedCostX_pTechnologyRTSInterfaceImageItem = 0
  if self.adjustedCostY_pTechnologyRTSInterfaceImageItem == nil
    self.adjustedCostY_pTechnologyRTSInterfaceImageItem = 0
  if self.adjustedLevelX_pTechnologyRTSInterfaceImageItem == nil
    self.adjustedLevelX_pTechnologyRTSInterfaceImageItem = 0
  if self.adjustedLevelY_pTechnologyRTSInterfaceImageItem == nil
    self.adjustedLevelY_pTechnologyRTSInterfaceImageItem = 0
  return
TechnologyRTSInterfaceImageItem._jinit = (self, label, img, layout, altText, basicColor, rtsInterface) ->
  java_super_init(ABCustomImageItem, self, label, img, layout, altText, basicColor, 0)
  TechnologyRTSInterfaceImageItem._init_fields(self)
  self.rtsInterface_pTechnologyRTSInterfaceImageItem = rtsInterface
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
  self.adjustedCostLabelY_pTechnologyRTSInterfaceImageItem = ((((-(self.yOffset)) + imageHeight - (3 * fontHeight)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.adjustedCostY_pTechnologyRTSInterfaceImageItem = ((((-(self.yOffset)) + imageHeight - (2 * fontHeight)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.adjustedCostX_pTechnologyRTSInterfaceImageItem = (((2 + ((#self.DOLLAR_pTechnologyRTSInterfaceImageItem) * (fontHeight - 1))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.adjustedLevelY_pTechnologyRTSInterfaceImageItem = ((((-(self.yOffset)) + imageHeight - fontHeight) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.adjustedLevelX_pTechnologyRTSInterfaceImageItem = (((2 + ((#self.LEVEL_pTechnologyRTSInterfaceImageItem) * (fontHeight - 1))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.myFontProcessor_pTechnologyRTSInterfaceImageItem = MyFontProcessor.getInstance()
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(TechnologyRTSInterfaceImageItem, 'updateMeasurement', 1, jm_fn_3, 'ClassOrInterfaceType:Graphics')
TechnologyRTSInterfaceImageItem.getRtsInterface = =>
  return self.rtsInterface_pTechnologyRTSInterfaceImageItem
java_overload(TechnologyRTSInterfaceImageItem, 'getRtsInterface', 0, nil, '')
TechnologyRTSInterfaceImageItem.update = =>
  self.costString_pTechnologyRTSInterfaceImageItem = self.primitiveLongUtil_pTechnologyRTSInterfaceImageItem\getCharArray(self\getRtsInterface()\getUpgradeCost())
  self.levelString_pTechnologyRTSInterfaceImageItem = self.primitiveLongUtil_pTechnologyRTSInterfaceImageItem\getCharArray(self\getRtsInterface()\getLevel())
  return
java_overload(TechnologyRTSInterfaceImageItem, 'update', 0, nil, '')
TechnologyRTSInterfaceImageItem.paintXY = (graphics, x, y) =>
  self.myFontProcessor_pTechnologyRTSInterfaceImageItem\process(graphics)
  java_super(ABCustomImageItem, 'paintXY', 3)(self, graphics, x, y)
  xa = (((x + 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  graphics\drawString(self.COST_pTechnologyRTSInterfaceImageItem, xa, (((y + self.adjustedCostLabelY_pTechnologyRTSInterfaceImageItem) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 0)
  graphics\drawString(self.DOLLAR_pTechnologyRTSInterfaceImageItem, xa, (((y + self.adjustedCostY_pTechnologyRTSInterfaceImageItem) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 0)
  graphics\drawChars(self.costString_pTechnologyRTSInterfaceImageItem, 0, self.costLength_pTechnologyRTSInterfaceImageItem, (((x + self.adjustedCostX_pTechnologyRTSInterfaceImageItem) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + self.adjustedCostY_pTechnologyRTSInterfaceImageItem) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 0)
  graphics\drawString(self.LEVEL_pTechnologyRTSInterfaceImageItem, xa, (((y + self.adjustedLevelY_pTechnologyRTSInterfaceImageItem) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 0)
  graphics\drawChars(self.levelString_pTechnologyRTSInterfaceImageItem, 0, self.levelLength_pTechnologyRTSInterfaceImageItem, (((x + self.adjustedLevelX_pTechnologyRTSInterfaceImageItem) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + self.adjustedLevelY_pTechnologyRTSInterfaceImageItem) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 0)
  return
do
  jm_fn_4 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(TechnologyRTSInterfaceImageItem, 'paintXY', 3, jm_fn_4, 'ClassOrInterfaceType:Graphics,INT:,INT:')
return TechnologyRTSInterfaceImageItem

