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
CustomTextBoxIndexedAnimation.__index = CustomTextBoxIndexedAnimation
CustomTextBoxIndexedAnimation.className = 'CustomTextBoxIndexedAnimation'
CustomTextBoxIndexedAnimation.javaClassName = 'org.allbinary.animation.text.CustomTextBoxIndexedAnimation'
setmetatable(CustomTextBoxIndexedAnimation, {__index: IndexedAnimation})
CustomTextBoxIndexedAnimation.java_implements = ' RawKeyEventListener UpdateMyFontInterface TextInterface '
CustomTextBoxIndexedAnimation.java_interfaces = ->
  return {RawKeyEventListener, UpdateMyFontInterface, TextInterface}
CustomTextBoxIndexedAnimation._init_fields = =>
  if self.customTextBox == nil
    self.customTextBox = nil
  self.lastText = StringUtil.getInstance().INIT_STRING
  self.hasChanged = true
  self.textChangeListener = TextChangeListener.getInstance()
  return
CustomTextBoxIndexedAnimation._jinit = (self, customTextBox) ->
  java_super_init(IndexedAnimation, self, AnimationBehavior.getInstance())
  CustomTextBoxIndexedAnimation._init_fields(self)
  self.customTextBox = customTextBox
  return self
CustomTextBoxIndexedAnimation.new = (...) ->
  self = setmetatable({}, CustomTextBoxIndexedAnimation)
  CustomTextBoxIndexedAnimation._jinit(self, ...)
  return self
CustomTextBoxIndexedAnimation.setBasicColorP = (basicColor) =>
  self.customTextBox\getTextFieldItem()\setForegroundBasicColorP(basicColor)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicColor'))
  java_overload(CustomTextBoxIndexedAnimation, 'setBasicColorP', 1, jm_fn_3)
CustomTextBoxIndexedAnimation.setBackgroundBasicColorP = (basicColor) =>
  self.customTextBox\getTextFieldItem()\setBackgroundBasicColorP(basicColor)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicColor'))
  java_overload(CustomTextBoxIndexedAnimation, 'setBackgroundBasicColorP', 1, jm_fn_4)
CustomTextBoxIndexedAnimation.setTextWithOnMeasure = (text, textChangeListener) =>
  self\setText(text)
  self.textChangeListener = textChangeListener
  return
do
  jm_fn_5 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or java_is(java_a2, 'TextChangeListener'))
  java_overload(CustomTextBoxIndexedAnimation, 'setTextWithOnMeasure', 2, jm_fn_5)
CustomTextBoxIndexedAnimation.updateMeasurement = (graphics) =>
  font = graphics\getFont()
  self.textChangeListener\onMeasure()
  self.textChangeListener = TextChangeListener.getInstance()
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(CustomTextBoxIndexedAnimation, 'updateMeasurement', 1, jm_fn_6)
CustomTextBoxIndexedAnimation.setText = (text) =>
  if not rawequal(self.lastText, text)
    self.hasChanged = true
    self.lastText = text
    self.customTextBox\getTextFieldItem()\setString(text)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(CustomTextBoxIndexedAnimation, 'setText', 1, jm_fn_7)
CustomTextBoxIndexedAnimation.getText = =>
  return self.customTextBox\getTextFieldItem()\getString()
java_overload(CustomTextBoxIndexedAnimation, 'getText', 0)
CustomTextBoxIndexedAnimation.onEventRaw = (keyCode, deviceId, repeated) =>
  self.customTextBox\onEventRaw(keyCode, deviceId, repeated)
  return
do
  jm_fn_8 = (java_a1, java_a2, java_a3) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number' and type(java_a3) == 'boolean'
  java_overload(CustomTextBoxIndexedAnimation, 'onEventRaw', 3, jm_fn_8)
CustomTextBoxIndexedAnimation.getFontHeight = =>
  return self.customTextBox\getTextFieldItem()\getFontHeight()
java_overload(CustomTextBoxIndexedAnimation, 'getFontHeight', 0)
CustomTextBoxIndexedAnimation.paintXY = (graphics, x, y) =>
  self.customTextBox\paintXY(graphics, x, y)
  return
do
  jm_fn_9 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(CustomTextBoxIndexedAnimation, 'paintXY', 3, jm_fn_9)
CustomTextBoxIndexedAnimation.paintThreedXYZ = (graphics, x, y, z) =>
  return
do
  jm_fn_10 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(CustomTextBoxIndexedAnimation, 'paintThreedXYZ', 4, jm_fn_10)
CustomTextBoxIndexedAnimation.getWidth = =>
  return java_super(IndexedAnimation, 'getWidth', 0)(self)
java_overload(CustomTextBoxIndexedAnimation, 'getWidth', 0)
return CustomTextBoxIndexedAnimation

