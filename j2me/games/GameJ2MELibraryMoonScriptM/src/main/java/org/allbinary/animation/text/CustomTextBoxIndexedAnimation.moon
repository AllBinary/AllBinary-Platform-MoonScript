-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2022 AllBinary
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
-- package org.allbinary.animation.text
CustomTextBoxIndexedAnimation = {}
package.loaded['org.allbinary.animation.text.CustomTextBoxIndexedAnimation'] = CustomTextBoxIndexedAnimation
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
AnimationBehavior = java_lazy('org.allbinary.animation.AnimationBehavior')
IndexedAnimation = require('org.allbinary.animation.IndexedAnimation')
RawKeyEventListener = java_lazy('org.allbinary.game.input.event.RawKeyEventListener')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
UpdateMyFontInterface = java_lazy('org.allbinary.graphics.font.UpdateMyFontInterface')
CustomTextBox = java_lazy('org.allbinary.graphics.form.item.CustomTextBox')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
TextInterface = require('org.allbinary.animation.text.TextInterface')
TextChangeListener = java_lazy('org.allbinary.animation.text.TextChangeListener')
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
CustomTextBoxIndexedAnimation.__index = CustomTextBoxIndexedAnimation
CustomTextBoxIndexedAnimation.className = 'CustomTextBoxIndexedAnimation'
CustomTextBoxIndexedAnimation.javaClassName = 'org.allbinary.animation.text.CustomTextBoxIndexedAnimation'
setmetatable(CustomTextBoxIndexedAnimation, {__index: IndexedAnimation})
CustomTextBoxIndexedAnimation.java_implements = ' RawKeyEventListener UpdateMyFontInterface TextInterface '
CustomTextBoxIndexedAnimation.java_interfaces = ->
  return {RawKeyEventListener, UpdateMyFontInterface, TextInterface}
CustomTextBoxIndexedAnimation._init_fields = =>
  if self.customTextBox_pCustomTextBoxIndexedAnimation == nil
    self.customTextBox_pCustomTextBoxIndexedAnimation = nil
  self.lastText_pCustomTextBoxIndexedAnimation = StringUtil.getInstance().INIT_STRING
  self.hasChanged = true
  self.textChangeListener_pCustomTextBoxIndexedAnimation = TextChangeListener.getInstance()
  return
CustomTextBoxIndexedAnimation._jinit = (self, customTextBox) ->
  java_super_init(IndexedAnimation, self, AnimationBehavior.getInstance())
  CustomTextBoxIndexedAnimation._init_fields(self)
  self.customTextBox_pCustomTextBoxIndexedAnimation = customTextBox
  return self
CustomTextBoxIndexedAnimation.new = (...) ->
  self = setmetatable({}, CustomTextBoxIndexedAnimation)
  CustomTextBoxIndexedAnimation._jinit(self, ...)
  return self
CustomTextBoxIndexedAnimation.setBasicColorP = (basicColor) =>
  self.customTextBox_pCustomTextBoxIndexedAnimation\getTextFieldItem()\setForegroundBasicColorP(basicColor)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicColor'))
  java_overload(CustomTextBoxIndexedAnimation, 'setBasicColorP', 1, jm_fn_3, 'ClassOrInterfaceType:BasicColor')
CustomTextBoxIndexedAnimation.setBackgroundBasicColorP = (basicColor) =>
  self.customTextBox_pCustomTextBoxIndexedAnimation\getTextFieldItem()\setBackgroundBasicColorP(basicColor)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicColor'))
  java_overload(CustomTextBoxIndexedAnimation, 'setBackgroundBasicColorP', 1, jm_fn_4, 'ClassOrInterfaceType:BasicColor')
CustomTextBoxIndexedAnimation.setTextWithOnMeasure = (text, textChangeListener) =>
  self\setText(text)
  self.textChangeListener_pCustomTextBoxIndexedAnimation = textChangeListener
  return
do
  jm_fn_5 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or java_is(java_a2, 'TextChangeListener'))
  java_overload(CustomTextBoxIndexedAnimation, 'setTextWithOnMeasure', 2, jm_fn_5, 'ClassOrInterfaceType:String,ClassOrInterfaceType:TextChangeListener')
CustomTextBoxIndexedAnimation.updateMeasurement = (graphics) =>
  font = graphics\getFont()
  self.textChangeListener_pCustomTextBoxIndexedAnimation\onMeasure()
  self.textChangeListener_pCustomTextBoxIndexedAnimation = TextChangeListener.getInstance()
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(CustomTextBoxIndexedAnimation, 'updateMeasurement', 1, jm_fn_6, 'ClassOrInterfaceType:Graphics')
CustomTextBoxIndexedAnimation.setText = (text) =>
  if not rawequal(self.lastText_pCustomTextBoxIndexedAnimation, text)
    self.hasChanged = true
    self.lastText_pCustomTextBoxIndexedAnimation = text
    self.customTextBox_pCustomTextBoxIndexedAnimation\getTextFieldItem()\setString(text)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(CustomTextBoxIndexedAnimation, 'setText', 1, jm_fn_7, 'ClassOrInterfaceType:String')
CustomTextBoxIndexedAnimation.getText = =>
  return self.customTextBox_pCustomTextBoxIndexedAnimation\getTextFieldItem()\getString()
java_overload(CustomTextBoxIndexedAnimation, 'getText', 0, nil, '')
CustomTextBoxIndexedAnimation.onEventRaw = (keyCode, deviceId, repeated) =>
  self.customTextBox_pCustomTextBoxIndexedAnimation\onEventRaw(keyCode, deviceId, repeated)
  return
do
  jm_fn_8 = (java_a1, java_a2, java_a3) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number' and type(java_a3) == 'boolean'
  java_overload(CustomTextBoxIndexedAnimation, 'onEventRaw', 3, jm_fn_8, 'INT:,INT:,BOOLEAN:')
CustomTextBoxIndexedAnimation.getFontHeight = =>
  return self.customTextBox_pCustomTextBoxIndexedAnimation\getTextFieldItem()\getFontHeight()
java_overload(CustomTextBoxIndexedAnimation, 'getFontHeight', 0, nil, '')
CustomTextBoxIndexedAnimation.paintXY = (graphics, x, y) =>
  self.customTextBox_pCustomTextBoxIndexedAnimation\paintXY(graphics, x, y)
  return
do
  jm_fn_9 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(CustomTextBoxIndexedAnimation, 'paintXY', 3, jm_fn_9, 'ClassOrInterfaceType:Graphics,INT:,INT:')
CustomTextBoxIndexedAnimation.paintThreedXYZ = (graphics, x, y, z) =>
  return
do
  jm_fn_10 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(CustomTextBoxIndexedAnimation, 'paintThreedXYZ', 4, jm_fn_10, 'ClassOrInterfaceType:Graphics,INT:,INT:,INT:')
CustomTextBoxIndexedAnimation.getWidth = =>
  return java_super(IndexedAnimation, 'getWidth', 0)(self)
java_overload(CustomTextBoxIndexedAnimation, 'getWidth', 0, nil, '')
return CustomTextBoxIndexedAnimation

