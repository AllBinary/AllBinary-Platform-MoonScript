-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2003 AllBinary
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
SelectionHudPaintable = {}
package.loaded['org.allbinary.game.layer.SelectionHudPaintable'] = SelectionHudPaintable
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
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
Animation = java_lazy('org.allbinary.animation.Animation')
NullAnimationFactory = java_lazy('org.allbinary.animation.NullAnimationFactory')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
DisplayInfoSingleton = java_lazy('org.allbinary.graphics.displayable.DisplayInfoSingleton')
MyFontProcessor = java_lazy('org.allbinary.graphics.font.MyFontProcessor')
UpdateMyFontInterface = java_lazy('org.allbinary.graphics.font.UpdateMyFontInterface')
UpdateMyFontProcessor = java_lazy('org.allbinary.graphics.font.UpdateMyFontProcessor')
InitUpdatePaintable = require('org.allbinary.graphics.paint.InitUpdatePaintable')
CommonButtons = java_lazy('org.allbinary.input.motion.button.CommonButtons')
TouchButtonLocationHelper = java_lazy('org.allbinary.input.motion.button.TouchButtonLocationHelper')
PrimitiveLongUtil = java_lazy('org.allbinary.logic.math.PrimitiveLongUtil')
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
SelectionHudPaintable.__index = SelectionHudPaintable
SelectionHudPaintable.className = 'SelectionHudPaintable'
SelectionHudPaintable.javaClassName = 'org.allbinary.game.layer.SelectionHudPaintable'
setmetatable(SelectionHudPaintable, {__index: InitUpdatePaintable})
SelectionHudPaintable.java_implements = ' UpdateMyFontInterface '
SelectionHudPaintable.java_interfaces = ->
  return {UpdateMyFontInterface}
SelectionHudPaintable._init_fields = =>
  self.y = (((CommonButtons.getInstance().STANDARD_BUTTON_SIZE + 17) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  if self.primitiveLongUtil_pSelectionHudPaintable == nil
    self.primitiveLongUtil_pSelectionHudPaintable = nil
  self.updateMyFontProcessor = UpdateMyFontProcessor.new(self)
  self.myFontProcessor = self.updateMyFontProcessor
  if self.x_pSelectionHudPaintable == nil
    self.x_pSelectionHudPaintable = 0
  if self.textX == nil
    self.textX = 0
  if self.imageX == nil
    self.imageX = 0
  self.basicColor_pSelectionHudPaintable = BasicColorFactory.getInstance().BLACK
  if self.color_pSelectionHudPaintable == nil
    self.color_pSelectionHudPaintable = 0
  if self.width_pSelectionHudPaintable == nil
    self.width_pSelectionHudPaintable = 0
  if self.height_pSelectionHudPaintable == nil
    self.height_pSelectionHudPaintable = 0
  self.name_f_pSelectionHudPaintable = StringUtil.getInstance().EMPTY_STRING
  self.animationInterface_pSelectionHudPaintable = NullAnimationFactory.getFactoryInstance()\getInstance(0)
  self.backgroundColor_pSelectionHudPaintable = require('allbinary_java').number_value(BasicColorFactory.getInstance().GREY, 'intValue')
  return
SelectionHudPaintable._jinit = (self) ->
  java_super_init(InitUpdatePaintable, self)
  SelectionHudPaintable._init_fields(self)
  self\update()
  self.primitiveLongUtil_pSelectionHudPaintable = PrimitiveLongUtil.createPowerOfTen(10000)
  return self
SelectionHudPaintable.new = (...) ->
  self = setmetatable({}, SelectionHudPaintable)
  SelectionHudPaintable._jinit(self, ...)
  return self
SelectionHudPaintable.updateMeasurement = (graphics) =>
  commonButtons = CommonButtons.getInstance()
  font = graphics\getFont()
  self\setHeight((((commonButtons.STANDARD_BUTTON_SIZE + font\getHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  self.myFontProcessor = MyFontProcessor.getInstance()
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(SelectionHudPaintable, 'updateMeasurement', 1, jm_fn_3, 'ClassOrInterfaceType:Graphics')
SelectionHudPaintable.update = =>
  commonButtons = CommonButtons.getInstance()
  touchButtonLocationHelper = TouchButtonLocationHelper.new()
  displayInfoSingleton = DisplayInfoSingleton.getInstance()
  self.x_pSelectionHudPaintable = (((commonButtons.STANDARD_BUTTON_SIZE + touchButtonLocationHelper\getColumnsRemainderHalf()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.textX = (((self\getX() + 4) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.width_pSelectionHudPaintable = (((displayInfoSingleton\getLastWidth() - self\getX() * 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.imageX = (((self\getWidth() + touchButtonLocationHelper\getColumnsRemainderHalf() - 10) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.myFontProcessor = self.updateMyFontProcessor
  return
java_overload(SelectionHudPaintable, 'update', 0, nil, '')
SelectionHudPaintable.updateSelectionInfo = =>
  return
java_overload(SelectionHudPaintable, 'updateSelectionInfo', 0, nil, '')
SelectionHudPaintable.updateInfo = =>
  return
java_overload(SelectionHudPaintable, 'updateInfo', 0, nil, '')
SelectionHudPaintable.getPrimitiveLongUtil = =>
  return self.primitiveLongUtil_pSelectionHudPaintable
java_overload(SelectionHudPaintable, 'getPrimitiveLongUtil', 0, nil, '')
SelectionHudPaintable.setAnimationInterface = (animationInterface) =>
  self.animationInterface_pSelectionHudPaintable = animationInterface
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Animation'))
  java_overload(SelectionHudPaintable, 'setAnimationInterface', 1, jm_fn_4, 'ClassOrInterfaceType:Animation')
SelectionHudPaintable.getAnimationInterface = =>
  return self.animationInterface_pSelectionHudPaintable
java_overload(SelectionHudPaintable, 'getAnimationInterface', 0, nil, '')
SelectionHudPaintable.setName = (name) =>
  self.name_f_pSelectionHudPaintable = name
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(SelectionHudPaintable, 'setName', 1, jm_fn_5, 'ClassOrInterfaceType:String')
SelectionHudPaintable.getName = =>
  return self.name_f_pSelectionHudPaintable
java_overload(SelectionHudPaintable, 'getName', 0, nil, '')
SelectionHudPaintable.setBasicColorP = (basicColor) =>
  self.basicColor_pSelectionHudPaintable = basicColor
  self\setColor(require('allbinary_java').number_value(basicColor, 'intValue'))
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicColor'))
  java_overload(SelectionHudPaintable, 'setBasicColorP', 1, jm_fn_6, 'ClassOrInterfaceType:BasicColor')
SelectionHudPaintable.getBasicColorP = =>
  return self.basicColor_pSelectionHudPaintable
java_overload(SelectionHudPaintable, 'getBasicColorP', 0, nil, '')
SelectionHudPaintable.setColor = (color) =>
  self.color_pSelectionHudPaintable = color
  return
do
  jm_fn_7 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(SelectionHudPaintable, 'setColor', 1, jm_fn_7, 'INT:')
SelectionHudPaintable.getColor = =>
  return self.color_pSelectionHudPaintable
java_overload(SelectionHudPaintable, 'getColor', 0, nil, '')
SelectionHudPaintable.getWidth = =>
  return self.width_pSelectionHudPaintable
java_overload(SelectionHudPaintable, 'getWidth', 0, nil, '')
SelectionHudPaintable.setHeight = (height) =>
  self.height_pSelectionHudPaintable = height
  return
do
  jm_fn_8 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(SelectionHudPaintable, 'setHeight', 1, jm_fn_8, 'INT:')
SelectionHudPaintable.getHeight = =>
  return self.height_pSelectionHudPaintable
java_overload(SelectionHudPaintable, 'getHeight', 0, nil, '')
SelectionHudPaintable.getX = =>
  return self.x_pSelectionHudPaintable
java_overload(SelectionHudPaintable, 'getX', 0, nil, '')
SelectionHudPaintable.paint = (graphics) =>
  self.myFontProcessor\process(graphics)
  graphics\setColor(self.backgroundColor_pSelectionHudPaintable)
  graphics\drawRect(self\getX(), self.y, self\getWidth(), self\getHeight())
  graphics\setColor(self\getColor())
  graphics\drawString(self\getName(), self.textX, self.y, 0)
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(SelectionHudPaintable, 'paint', 1, jm_fn_9, 'ClassOrInterfaceType:Graphics')
return SelectionHudPaintable

