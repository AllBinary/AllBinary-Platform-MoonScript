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
-- package org.allbinary.game.paint
PressStartMenuPaintable = {}
package.loaded['org.allbinary.game.paint.PressStartMenuPaintable'] = PressStartMenuPaintable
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
AppletUtil = java_lazy('org.allbinary.AppletUtil')
Anchor = java_lazy('org.allbinary.graphics.Anchor')
DisplayInfoSingleton = java_lazy('org.allbinary.graphics.displayable.DisplayInfoSingleton')
MyFontProcessor = java_lazy('org.allbinary.graphics.font.MyFontProcessor')
UpdateMyFontInterface = java_lazy('org.allbinary.graphics.font.UpdateMyFontInterface')
UpdateMyFontProcessor = java_lazy('org.allbinary.graphics.font.UpdateMyFontProcessor')
Paintable = require('org.allbinary.graphics.paint.Paintable')
TouchScreenFactory = java_lazy('org.allbinary.input.motion.button.TouchScreenFactory')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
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
PressStartMenuPaintable.__index = PressStartMenuPaintable
PressStartMenuPaintable.className = 'PressStartMenuPaintable'
PressStartMenuPaintable.javaClassName = 'org.allbinary.game.paint.PressStartMenuPaintable'
setmetatable(PressStartMenuPaintable, {__index: Paintable})
PressStartMenuPaintable.java_implements = ' UpdateMyFontInterface '
PressStartMenuPaintable.java_interfaces = ->
  return {UpdateMyFontInterface}
PressStartMenuPaintable._init_fields = =>
  self.displayInfo_pPressStartMenuPaintable = DisplayInfoSingleton.getInstance()
  self.PRESS_START_pPressStartMenuPaintable = 'Press Screen To Start'
  self.KEY_START_pPressStartMenuPaintable = 'Press or Click F2 To Begin'
  self.MENU_START_pPressStartMenuPaintable = 'Press Start From The Menu To Begin'
  self.myFontProcessor_pPressStartMenuPaintable = UpdateMyFontProcessor.new(self)
  self.startString_pPressStartMenuPaintable = StringUtil.getInstance().EMPTY_STRING
  self.timeDelayHelper_pPressStartMenuPaintable = TimeDelayHelper.new(1100)
  if self.flash_pPressStartMenuPaintable == nil
    self.flash_pPressStartMenuPaintable = false
  self.anchor_pPressStartMenuPaintable = Anchor.TOP_LEFT
  if self.beginWidth_pPressStartMenuPaintable == nil
    self.beginWidth_pPressStartMenuPaintable = 0
  if self.line_pPressStartMenuPaintable == nil
    self.line_pPressStartMenuPaintable = 0
  return
PressStartMenuPaintable._jinit = (self) ->
  java_super_init(Paintable, self)
  PressStartMenuPaintable._init_fields(self)
  if TouchScreenFactory.getInstance()\isTouch()
    self.startString_pPressStartMenuPaintable = self.PRESS_START_pPressStartMenuPaintable
  elseif AppletUtil.isAppletLoader(self)
    self.startString_pPressStartMenuPaintable = self.KEY_START_pPressStartMenuPaintable
  else
    self.startString_pPressStartMenuPaintable = self.MENU_START_pPressStartMenuPaintable
  return self
PressStartMenuPaintable.new = (...) ->
  self = setmetatable({}, PressStartMenuPaintable)
  PressStartMenuPaintable._jinit(self, ...)
  return self
PressStartMenuPaintable.updateMeasurement = (graphics) =>
  font = graphics\getFont()
  self.beginWidth_pPressStartMenuPaintable = (((graphics\getFont()\stringWidth(self.startString_pPressStartMenuPaintable)) // (1 << ((1) & 31))))
  self.line_pPressStartMenuPaintable = ((((4 * MyFontProcessor.defaultCharWidth(font)) + (((font\getHeight()) // (1 << ((1) & 31))))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.myFontProcessor_pPressStartMenuPaintable = MyFontProcessor.getInstance()
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(PressStartMenuPaintable, 'updateMeasurement', 1, jm_fn_3, 'ClassOrInterfaceType:Graphics')
PressStartMenuPaintable.paint = (graphics) =>
  if self.timeDelayHelper_pPressStartMenuPaintable\isTimeTNT()
    if self\isFlash()
      self\setFlash(false)
    else
      self\setFlash(true)
  if self\isFlash()
    self.myFontProcessor_pPressStartMenuPaintable\process(graphics)
    graphics\drawString(self.startString_pPressStartMenuPaintable, (((self.displayInfo_pPressStartMenuPaintable\getLastHalfWidth() - self.beginWidth_pPressStartMenuPaintable) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((self.displayInfo_pPressStartMenuPaintable\getLastHeight() - self.line_pPressStartMenuPaintable) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.anchor_pPressStartMenuPaintable)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(PressStartMenuPaintable, 'paint', 1, jm_fn_4, 'ClassOrInterfaceType:Graphics')
PressStartMenuPaintable.setFlash = (flash) =>
  self.flash_pPressStartMenuPaintable = flash
  return
do
  jm_fn_5 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(PressStartMenuPaintable, 'setFlash', 1, jm_fn_5, 'BOOLEAN:')
PressStartMenuPaintable.isFlash = =>
  return self.flash_pPressStartMenuPaintable
java_overload(PressStartMenuPaintable, 'isFlash', 0, nil, '')
return PressStartMenuPaintable

