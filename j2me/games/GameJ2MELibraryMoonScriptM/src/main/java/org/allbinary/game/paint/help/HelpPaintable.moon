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
-- package org.allbinary.game.paint.help
HelpPaintable = {}
package.loaded['org.allbinary.game.paint.help.HelpPaintable'] = HelpPaintable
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
Anchor = java_lazy('org.allbinary.graphics.Anchor')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
DisplayInfoSingleton = java_lazy('org.allbinary.graphics.displayable.DisplayInfoSingleton')
MyFontProcessor = java_lazy('org.allbinary.graphics.font.MyFontProcessor')
UpdateMyFontInterface = java_lazy('org.allbinary.graphics.font.UpdateMyFontInterface')
UpdateMyFontProcessor = java_lazy('org.allbinary.graphics.font.UpdateMyFontProcessor')
Paintable = require('org.allbinary.graphics.paint.Paintable')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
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
HelpPaintable.__index = HelpPaintable
HelpPaintable.className = 'HelpPaintable'
HelpPaintable.javaClassName = 'org.allbinary.game.paint.help.HelpPaintable'
setmetatable(HelpPaintable, {__index: Paintable})
HelpPaintable.java_implements = ' UpdateMyFontInterface '
HelpPaintable.java_interfaces = ->
  return {UpdateMyFontInterface}
HelpPaintable._init_fields = =>
  self.displayInfo = DisplayInfoSingleton.getInstance()
  self.updateMyFontProcessor = UpdateMyFontProcessor.new(self)
  self.myFontProcessor = self.updateMyFontProcessor
  self.anchor = Anchor.TOP_LEFT
  if self.title == nil
    self.title = nil
  self.inputInfo = StringUtil.getInstance()\getArrayInstance()
  if self.basicColor == nil
    self.basicColor = nil
  if self.titleBeginWidth == nil
    self.titleBeginWidth = 0
  self.beginWidthArray = NullUtil.getInstance().NULL_INT_ARRAY
  if self.charHeight == nil
    self.charHeight = 0
  return
HelpPaintable._jinit = (self, title, backgroundBasicColor, basicColor) ->
  java_super_init(Paintable, self)
  HelpPaintable._init_fields(self)
  self.title = title
  self.basicColor = basicColor
  return self
HelpPaintable.new = (...) ->
  self = setmetatable({}, HelpPaintable)
  HelpPaintable._jinit(self, ...)
  return self
HelpPaintable.updateMeasurement = (graphics) =>
  font = graphics\getFont()
  self.titleBeginWidth = (((font\stringWidth(self.title)) // (1 << (1))))
  self.charHeight = font\getHeight()
  size = (self.inputInfo.n or (#self.inputInfo))
  for index = 0, size - 1
    self.beginWidthArray[index + 1] = (((font\stringWidth(self.inputInfo[index + 1])) // (1 << (1))))
  self.myFontProcessor = MyFontProcessor.getInstance()
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(HelpPaintable, 'updateMeasurement', 1, jm_fn_3)
HelpPaintable.setInputInfoP = (inputInfo) =>
  self.inputInfo = inputInfo
  self.beginWidthArray = java_typed_array('I', java_new_array(0, (self.inputInfo.n or (#self.inputInfo))))
  self.myFontProcessor = self.updateMyFontProcessor
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == 'string')))
  java_overload(HelpPaintable, 'setInputInfoP', 1, jm_fn_4)
HelpPaintable.paint = (graphics) =>
  self.myFontProcessor\process(graphics)
  halfWidth = self.displayInfo\getLastHalfWidth()
  graphics\setColor(require('allbinary_java').number_value(self.basicColor, 'intValue'))
  graphics\drawString(self.title, halfWidth - self.titleBeginWidth, self.charHeight, self.anchor)
  size = (self.inputInfo.n or (#self.inputInfo))
  for index = 0, size - 1
    graphics\drawString(self.inputInfo[index + 1], halfWidth - self.beginWidthArray[index + 1], (index + 3) * self.charHeight, self.anchor)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(HelpPaintable, 'paint', 1, jm_fn_5)
return HelpPaintable

