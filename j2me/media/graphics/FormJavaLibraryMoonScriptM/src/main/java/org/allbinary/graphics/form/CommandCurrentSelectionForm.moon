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
-- package org.allbinary.graphics.form
CommandCurrentSelectionForm = {}
package.loaded['org.allbinary.graphics.form.CommandCurrentSelectionForm'] = CommandCurrentSelectionForm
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
Command = java_lazy('javax.microedition.lcdui.Command')
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
J2MEUtil = java_lazy('org.allbinary.J2MEUtil')
Animation = java_lazy('org.allbinary.animation.Animation')
NullAnimationFactory = java_lazy('org.allbinary.animation.NullAnimationFactory')
RectangleAdjustedAnimation = java_lazy('org.allbinary.animation.vector.RectangleAdjustedAnimation')
RectangleFilledAdjustedAnimation = java_lazy('org.allbinary.animation.vector.RectangleFilledAdjustedAnimation')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
UpdateMyFontInterface = java_lazy('org.allbinary.graphics.font.UpdateMyFontInterface')
CommandTextItem = java_lazy('org.allbinary.graphics.form.item.CommandTextItem')
ABCustomItem = java_lazy('org.allbinary.graphics.form.item.ABCustomItem')
ScrollCurrentSelectionForm = require('org.allbinary.graphics.form.ScrollCurrentSelectionForm')
ItemPaintableFactory = java_lazy('org.allbinary.graphics.form.ItemPaintableFactory')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
CommandCurrentSelectionForm.__index = CommandCurrentSelectionForm
CommandCurrentSelectionForm.className = 'CommandCurrentSelectionForm'
CommandCurrentSelectionForm.javaClassName = 'org.allbinary.graphics.form.CommandCurrentSelectionForm'
setmetatable(CommandCurrentSelectionForm, {__index: ScrollCurrentSelectionForm})
CommandCurrentSelectionForm.java_implements = ' UpdateMyFontInterface '
CommandCurrentSelectionForm.java_interfaces = ->
  return {UpdateMyFontInterface}
CommandCurrentSelectionForm._init_fields = =>
  self.selectedAnimationArray = java_new_array(nil, 16)
  self.unSelectedAnimationArray = java_new_array(nil, 16)
  return
CommandCurrentSelectionForm.centeredLeft = (width) =>
  return java_idiv(((((self.rectangle\getMaxX() - width) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 2)
do
  jm_fn_3 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(CommandCurrentSelectionForm, 'centeredLeft', 1, jm_fn_3, 'INT:')
CommandCurrentSelectionForm.getXVerticalForm = (index, item, dx, dy) =>
  buttonWidth = (((item\getMinimumWidth() + self.border - CommandCurrentSelectionForm.BUTTON_GAP) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return (((self\centeredLeft(buttonWidth) - dx + self.halfBorder + CommandCurrentSelectionForm.BUTTON_GAP) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
do
  jm_fn_4 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or java_is(java_a2, 'ABCustomItem')) and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(CommandCurrentSelectionForm, 'getXVerticalForm', 4, jm_fn_4, 'INT:,ClassOrInterfaceType:ABCustomItem,INT:,INT:')
CommandCurrentSelectionForm.getSelectedIndexForPointVerticalDx = (index, item, dx, dy) =>
  return self\centeredLeft(item\getMinimumWidth() + self.border)
do
  jm_fn_5 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or java_is(java_a2, 'ABCustomItem')) and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(CommandCurrentSelectionForm, 'getSelectedIndexForPointVerticalDx', 4, jm_fn_5, 'INT:,ClassOrInterfaceType:ABCustomItem,INT:,INT:')
CommandCurrentSelectionForm._jinit = (self, title, items, border, moveForSmallScreen, backgroundBasicColor, foregroundBasicColor) ->
  java_super_init(ScrollCurrentSelectionForm, self, title, items, ItemPaintableFactory.getInstance(), border, -(3), moveForSmallScreen, backgroundBasicColor, foregroundBasicColor)
  CommandCurrentSelectionForm._init_fields(self)
  self\initAnimations()
  self\addAll(items)
  return self
CommandCurrentSelectionForm.new = (...) ->
  self = setmetatable({}, CommandCurrentSelectionForm)
  CommandCurrentSelectionForm._jinit(self, ...)
  return self
CommandCurrentSelectionForm.updateMeasurement = (graphics) =>
  self\updateAll(graphics, self\getAllitems())
  java_super(ScrollCurrentSelectionForm, 'updateMeasurement', 1)(self, graphics)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(CommandCurrentSelectionForm, 'updateMeasurement', 1, jm_fn_6, 'ClassOrInterfaceType:Graphics')
CommandCurrentSelectionForm.initAnimations = =>
  nullAnimation = NullAnimationFactory.getFactoryInstance()\getInstance(0)
  do
    index = (self.selectedAnimationArray.n or (#self.selectedAnimationArray))
    jm_fn_7 = ->
      java_v = (((index - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      index = java_v
      return java_v
    while (jm_fn_7)() >= 0
      self.selectedAnimationArray[index + 1] = nullAnimation
  do
    index = (self.unSelectedAnimationArray.n or (#self.unSelectedAnimationArray))
    jm_fn_8 = ->
      java_v = (((index - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      index = java_v
      return java_v
    while (jm_fn_8)() >= 0
      self.unSelectedAnimationArray[index + 1] = nullAnimation
  return
java_overload(CommandCurrentSelectionForm, 'initAnimations', 0, nil, '')
CommandCurrentSelectionForm.addAll = (items) =>
  do
    index = (items.n or (#items))
    jm_fn_9 = ->
      java_v = (((index - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      index = java_v
      return java_v
    while (jm_fn_9)() >= 0
      self\addAt(index, items[index + 1])
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == 'table')))
  java_overload(CommandCurrentSelectionForm, 'addAll', 1, jm_fn_10, 'ArrayType:[ClassOrInterfaceType:ABCustomItem')
CommandCurrentSelectionForm.addAt = (index, item) =>
  basicColorFactory = BasicColorFactory.getInstance()
  buttonColor = basicColorFactory.TRANSPARENT_GREY
  selectedButtonColor = basicColorFactory.TRANSPARENT_RED
  width = item\getMinimumWidth()
  height = item\getMinimumHeight()
  adjustedBorder = CommandCurrentSelectionForm.BUTTON_GAP
  offset = (((-(self.halfBorder + adjustedBorder)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  rectWidth = (((width + self.border - adjustedBorder) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  rectHeight = (((height + self.border - adjustedBorder) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  if J2MEUtil.isJ2ME() or J2MEUtil.isHTML()
    self.selectedAnimationArray[index + 1] = RectangleAdjustedAnimation.new(rectWidth, rectHeight, offset, offset, selectedButtonColor)
  else
    self.selectedAnimationArray[index + 1] = RectangleFilledAdjustedAnimation.new(rectWidth, rectHeight, offset, offset, selectedButtonColor)
  adjustedBorder = 4
  if J2MEUtil.isJ2ME() or J2MEUtil.isHTML()
    self.unSelectedAnimationArray[index + 1] = RectangleAdjustedAnimation.new(rectWidth, rectHeight, offset, offset, buttonColor)
  else
    self.unSelectedAnimationArray[index + 1] = RectangleFilledAdjustedAnimation.new(rectWidth, rectHeight, offset, offset, buttonColor)
  return
do
  jm_fn_11 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or java_is(java_a2, 'ABCustomItem'))
  java_overload(CommandCurrentSelectionForm, 'addAt', 2, jm_fn_11, 'INT:,ClassOrInterfaceType:ABCustomItem')
CommandCurrentSelectionForm.updateAll = (graphics, items) =>
  do
    index = (items.n or (#items))
    jm_fn_12 = ->
      java_v = (((index - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      index = java_v
      return java_v
    while (jm_fn_12)() >= 0
      items[index + 1]\preMeasurement(graphics)
      self\updateAt(index, items[index + 1])
  return
do
  jm_fn_13 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and (java_a2 == nil or (type(java_a2) == 'table' and getmetatable(java_a2) == nil and java_a2.jt == nil and (java_a2[1] == nil or type(java_a2[1]) == 'table')))
  java_overload(CommandCurrentSelectionForm, 'updateAll', 2, jm_fn_13, 'ClassOrInterfaceType:Graphics,ArrayType:[ClassOrInterfaceType:ABCustomItem')
CommandCurrentSelectionForm.updateAt = (index, item) =>
  basicColorFactory = BasicColorFactory.getInstance()
  buttonColor = basicColorFactory.TRANSPARENT_GREY
  selectedButtonColor = basicColorFactory.TRANSPARENT_RED
  width = item\getMinimumWidth()
  height = item\getMinimumHeight()
  adjustedBorder = CommandCurrentSelectionForm.BUTTON_GAP
  offset = (((-(self.halfBorder + adjustedBorder)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  rectWidth = (((width + self.border - adjustedBorder) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  rectHeight = (((height + self.border - adjustedBorder) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  if J2MEUtil.isJ2ME() or J2MEUtil.isHTML()
    rectangleAdjustedAnimation = self.selectedAnimationArray[index + 1]
    rectangleAdjustedAnimation\setWidth(rectWidth)
    rectangleAdjustedAnimation\setHeight(rectHeight)
    rectangleAdjustedAnimation\setOffsetX(offset)
    rectangleAdjustedAnimation\setOffsetY(offset)
    rectangleAdjustedAnimation\setBasicColorP(selectedButtonColor)
  else
    rectangleAdjustedAnimation = self.selectedAnimationArray[index + 1]
    rectangleAdjustedAnimation\setWidth(rectWidth)
    rectangleAdjustedAnimation\setHeight(rectHeight)
    rectangleAdjustedAnimation\setOffsetX(offset)
    rectangleAdjustedAnimation\setOffsetY(offset)
    rectangleAdjustedAnimation\setBasicColorP(selectedButtonColor)
  adjustedBorder = 4
  if J2MEUtil.isJ2ME() or J2MEUtil.isHTML()
    rectangleAdjustedAnimation = self.unSelectedAnimationArray[index + 1]
    rectangleAdjustedAnimation\setWidth(rectWidth)
    rectangleAdjustedAnimation\setHeight(rectHeight)
    rectangleAdjustedAnimation\setOffsetX(offset)
    rectangleAdjustedAnimation\setOffsetY(offset)
    rectangleAdjustedAnimation\setBasicColorP(buttonColor)
  else
    rectangleAdjustedAnimation = self.unSelectedAnimationArray[index + 1]
    rectangleAdjustedAnimation\setWidth(rectWidth)
    rectangleAdjustedAnimation\setHeight(rectHeight)
    rectangleAdjustedAnimation\setOffsetX(offset)
    rectangleAdjustedAnimation\setOffsetY(offset)
    rectangleAdjustedAnimation\setBasicColorP(buttonColor)
  return
do
  jm_fn_14 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or java_is(java_a2, 'ABCustomItem'))
  java_overload(CommandCurrentSelectionForm, 'updateAt', 2, jm_fn_14, 'INT:,ClassOrInterfaceType:ABCustomItem')
CommandCurrentSelectionForm.getSelectedCommand = =>
  index = java_super(ScrollCurrentSelectionForm, 'getSelectedIndex', 0)(self)
  commandTextItem = self\get(index)
  return commandTextItem\getCommand()
java_overload(CommandCurrentSelectionForm, 'getSelectedCommand', 0, nil, '')
CommandCurrentSelectionForm.append = (item) =>
  result = java_super(ScrollCurrentSelectionForm, 'append', 1)(self, item)
  self\addAt(result, item)
  return result
do
  jm_fn_15 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ABCustomItem'))
  java_overload(CommandCurrentSelectionForm, 'append', 1, jm_fn_15, 'ClassOrInterfaceType:ABCustomItem')
CommandCurrentSelectionForm.delete = (itemNum) =>
  java_super(ScrollCurrentSelectionForm, 'delete', 1)(self, itemNum)
  return
do
  jm_fn_16 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(CommandCurrentSelectionForm, 'delete', 1, jm_fn_16, 'INT:')
CommandCurrentSelectionForm.deleteAll = =>
  self\initAnimations()
  java_super(ScrollCurrentSelectionForm, 'deleteAll', 0)(self)
  return
java_overload(CommandCurrentSelectionForm, 'deleteAll', 0, nil, '')
CommandCurrentSelectionForm.insert = (itemNum, item) =>
  java_super(ScrollCurrentSelectionForm, 'insert', 2)(self, itemNum, item)
  return
do
  jm_fn_17 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or java_is(java_a2, 'ABCustomItem'))
  java_overload(CommandCurrentSelectionForm, 'insert', 2, jm_fn_17, 'INT:,ClassOrInterfaceType:ABCustomItem')
CommandCurrentSelectionForm.set = (itemNum, item) =>
  java_super(ScrollCurrentSelectionForm, 'set', 2)(self, itemNum, item)
  return
do
  jm_fn_18 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or java_is(java_a2, 'ABCustomItem'))
  java_overload(CommandCurrentSelectionForm, 'set', 2, jm_fn_18, 'INT:,ClassOrInterfaceType:ABCustomItem')
CommandCurrentSelectionForm.paint = (graphics) =>
  self.myFontProcessor\process(graphics)
  java_super(ScrollCurrentSelectionForm, 'paint', 1)(self, graphics)
  return
do
  jm_fn_19 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(CommandCurrentSelectionForm, 'paint', 1, jm_fn_19, 'ClassOrInterfaceType:Graphics')
CommandCurrentSelectionForm.paintItem = (graphics, index, item, x, y) =>
  self.selectedAnimationArray[index + 1]\paintXY(graphics, x, y)
  return java_super(ScrollCurrentSelectionForm, 'paintItem', 5)(self, graphics, index, item, x, y)
do
  jm_fn_20 = (java_a1, java_a2, java_a3, java_a4, java_a5) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and (java_a3 == nil or java_is(java_a3, 'ABCustomItem')) and type(java_a4) == 'number' and type(java_a5) == 'number'
  java_overload(CommandCurrentSelectionForm, 'paintItem', 5, jm_fn_20, 'ClassOrInterfaceType:Graphics,INT:,ClassOrInterfaceType:ABCustomItem,INT:,INT:')
CommandCurrentSelectionForm.paintUnselectedItem = (graphics, index, item, x, y) =>
  self.unSelectedAnimationArray[index + 1]\paintXY(graphics, x, y)
  return java_super(ScrollCurrentSelectionForm, 'paintUnselectedItem', 5)(self, graphics, index, item, x, y)
do
  jm_fn_21 = (java_a1, java_a2, java_a3, java_a4, java_a5) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and (java_a3 == nil or java_is(java_a3, 'ABCustomItem')) and type(java_a4) == 'number' and type(java_a5) == 'number'
  java_overload(CommandCurrentSelectionForm, 'paintUnselectedItem', 5, jm_fn_21, 'ClassOrInterfaceType:Graphics,INT:,ClassOrInterfaceType:ABCustomItem,INT:,INT:')
CommandCurrentSelectionForm.BUTTON_GAP = 3
return CommandCurrentSelectionForm

